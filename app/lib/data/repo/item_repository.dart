import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/date_period.dart';
import '../../domain/enums.dart';
import '../../domain/profit.dart';
import '../../domain/scan_code.dart';
import '../dao/attachment_dao.dart';
import '../dao/item_dao.dart';
import '../db/app_database.dart';

/// 编辑页提交上来的商品草稿。
///
/// [id] 为 null 表示新建；不为 null 表示编辑已有记录。
class ItemDraft {
  const ItemDraft({
    this.id,
    required this.title,
    this.category,
    this.brand,
    this.model,
    this.storage,
    this.color,
    this.conditionBought,
    this.conditionSold,
    required this.status,
    this.sourcePlatform,
    this.buyDate,
    required this.buyPriceCents,
    this.sellDate,
    this.sellPriceCents,
    this.sellPlatform,
    this.lotId,
    this.note,
    this.batteryHealth,
    this.listPriceCents,
    this.tradeInCents,
    this.warrantyStatus = WarrantyStatus.none,
    this.warrantyStart,
    this.warrantyEnd,
    this.serial,
    this.merchantWarrantyStart,
    this.merchantWarrantyEnd,
    this.refundCents = 0,
    this.refundReceived = false,
    this.returnedAt,
    this.returnNote,
  });

  final String? id;
  final String title;
  final String? category;
  final String? brand;
  final String? model;

  /// 内存规格（如 `12+256`），来自字典 `storage`。
  final String? storage;

  /// 颜色，来自字典 `color`。
  final String? color;
  final String? conditionBought;
  final String? conditionSold;
  final ItemStatus status;
  final String? sourcePlatform;
  final DateTime? buyDate;
  final int buyPriceCents;
  final DateTime? sellDate;
  final int? sellPriceCents;
  final String? sellPlatform;
  final String? lotId;
  final String? note;

  /// 电池健康百分比（0–100）。null = 没填。
  final int? batteryHealth;

  /// 置换挂牌价（分）。普通交易为 null。
  final int? listPriceCents;

  /// 置换时旧机抵扣额（分）。只记录，不参与利润。
  final int? tradeInCents;

  /// 保修状态。默认「无保修」= 用户没选。
  final WarrantyStatus warrantyStatus;

  /// 保修开始日 / 到期日，**只有 [WarrantyStatus.active] 时有意义**。
  ///
  /// 清空的责任在写入端（编辑页）：非在保时传 null 进来。
  final DateTime? warrantyStart;
  final DateTime? warrantyEnd;

  /// 序列号文本。null = 没填。不唯一，也不参与任何校验。
  final String? serial;

  /// 商家保修（本店对买家承诺）起止。
  ///
  /// 与上面三个 `warranty*` 字段是两套信息：那是厂家保修，这是商家保修。
  /// 是否必填由状态决定（见 `domain/merchant_warranty.dart` 的
  /// `merchantWarrantyError`），仓储层不替调用方收敛。
  final DateTime? merchantWarrantyStart;
  final DateTime? merchantWarrantyEnd;

  /// 当前这一次退货的退款（v10 商品级；再卖/回库/报废清零）。
  final int refundCents;
  final bool refundReceived;
  final DateTime? returnedAt;
  final String? returnNote;
}

/// 草稿里的一条费用。
class ExpenseDraft {
  const ExpenseDraft({
    this.id,
    required this.kind,
    required this.side,
    required this.amountCents,
    this.incurredAt,
    this.note,
  });

  final String? id;
  final ExpenseKind kind;
  final ExpenseSide side;
  final int amountCents;
  final DateTime? incurredAt;
  final String? note;
}

/// 一条成交轮次的草稿（Excel 导入 / 恢复用）。
class CycleDraft {
  const CycleDraft({
    required this.id,
    required this.seq,
    required this.status,
    this.sellPriceCents,
    this.sellDate,
    this.refundCents = 0,
    this.wasReceived = false,
    this.closedAt,
    this.note,
  });

  final String id;

  /// 同一件商品内的序号，从 1 开始。
  final int seq;
  final CycleStatus status;
  final int? sellPriceCents;
  final DateTime? sellDate;
  final int refundCents;
  final bool wasReceived;
  final DateTime? closedAt;
  final String? note;
}

/// 一条售后的草稿（Excel 导入 / 恢复用）。
class AfterSaleDraft {
  const AfterSaleDraft({
    this.id,
    required this.kind,
    required this.amountCents,
    required this.happenedAt,
    this.note,
  });

  final String? id;

  /// 维修 / 赠送 / 其他，文本快照。
  final String kind;
  final int amountCents;
  final DateTime happenedAt;
  final String? note;
}

/// 业务写入口。所有写操作在这里统一补 `updatedAt` / `deviceId` 等同步字段，
/// UI 层不允许自己拼 Companion。
class ItemRepository {
  ItemRepository({
    required AppDatabase db,
    required ItemDao itemDao,
    required AttachmentDao attachmentDao,
    required String deviceId,
    Uuid uuid = const Uuid(),
  }) : _db = db,
       _items = itemDao,
       _attachments = attachmentDao,
       _deviceId = deviceId,
       _uuid = uuid;

  final AppDatabase _db;
  final ItemDao _items;
  final AttachmentDao _attachments;
  final String _deviceId;
  final Uuid _uuid;

  Stream<List<ItemListRow>> watchList({
    ItemStatus? status,
    Set<ItemStatus>? statuses,
    String? keyword,
    DateField? dateField,
    DateRange? range,
  }) => _items.watchList(
    status: status,
    statuses: statuses,
    keyword: keyword,
    dateField: dateField,
    range: range,
  );

  Future<ItemWithExpenses?> load(String id) => _items.load(id);

  /// 扫码定位：把扫到的原文变成一条可用记录。
  ///
  /// 格式不对直接判 malformed，不查库；格式对但库里没有（或已软删）
  /// 判 notFound。相机与业务之间只有这一条 `String`，所以整条判定可测。
  Future<ScanResolution> resolveScan(String raw) async {
    final parsed = resolveScanText(raw);
    if (parsed is ScanMiss) return parsed;
    final hit = parsed as ScanHit;
    final item = await _items.findActiveById(hit.itemId);
    if (item == null) return ScanMiss(ScanMissReason.notFound, hit.itemId);
    return ScanHit(item.id);
  }

  Future<List<AttachmentMeta>> attachmentsOf(String itemId) =>
      _attachments.listMeta(itemId);

  /// 利润汇总，供看板使用。
  ///
  /// 不给参数就是全库口径（默认为「全部时间」）；
  /// 给了 [dateField] / [range] 就只算筛选范围内的单子。
  Future<ProfitAggregate> aggregate({
    DateField? dateField,
    DateRange? range,
  }) async {
    final lines = await _items.allProfitLines(
      dateField: dateField,
      range: range,
    );
    return ProfitCalculator.aggregate(lines);
  }

  /// 保存商品 + 其费用。整套操作在一个事务里，失败则全部回滚。
  Future<String> save(ItemDraft draft, List<ExpenseDraft> expenses) async {
    final now = DateTime.now();
    final id = draft.id ?? _uuid.v4();

    await _db.transaction(() async {
      await _writeItem(id, draft, now);

      // 费用按「全量替换」处理。
      //
      // 这里踩过一个坑：原来是「先把该商品的费用全部打墓碑，再用原 id 插新行」，
      // 结果编辑一笔已有费用时直接炸
      // `UNIQUE constraint failed: expenses.id` —— 墓碑只是把 deleted_at 写上，
      // 行还在，主键自然被占着。
      //
      // 正确做法是分开两种情况：
      // - 这次不在列表里的旧行 → 打墓碑（保留墓碑给对端同步，否则对端会复活）
      // - 这次在列表里的行 → 有 id 就「复活 + 覆盖」，没 id 才插新行
      final keepIds = <String>{
        for (final e in expenses)
          if (e.id != null) e.id!,
      };

      final stale = _db.update(_db.expenses)..where((t) => t.itemId.equals(id));
      // 空集合不能直接塞进 `isNotIn`（会生成 `NOT IN ()` 这种非法 SQL），
      // 所以有保留项时才追加这个条件。
      if (keepIds.isNotEmpty) {
        stale.where((t) => t.id.isNotIn(keepIds));
      }
      await stale.write(
        ExpensesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );

      for (final e in expenses) {
        final expenseId = e.id ?? _uuid.v4();
        final exists = await (_db.select(
          _db.expenses,
        )..where((t) => t.id.equals(expenseId))).getSingleOrNull();

        if (exists == null) {
          await _items.insertExpense(
            ExpensesCompanion(
              id: Value(expenseId),
              itemId: Value(id),
              kind: Value(e.kind),
              side: Value(e.side),
              amountCents: Value(e.amountCents),
              incurredAt: Value(e.incurredAt),
              note: Value(e.note),
              createdAt: Value(now),
              updatedAt: Value(now),
              deviceId: Value(_deviceId),
            ),
          );
        } else {
          // 复活已存在的行：deleted_at 清空，其余按当前表单覆盖。
          // createdAt / deviceId 属于「谁在什么时候建的」，编辑不覆盖。
          await (_db.update(
            _db.expenses,
          )..where((t) => t.id.equals(expenseId))).write(
            ExpensesCompanion(
              itemId: Value(id),
              kind: Value(e.kind),
              side: Value(e.side),
              amountCents: Value(e.amountCents),
              incurredAt: Value(e.incurredAt),
              note: Value(e.note),
              deletedAt: const Value(null),
              updatedAt: Value(now),
            ),
          );
        }
      }
    });

    return id;
  }

  /// 商品行的 upsert。save / restoreItem 共用，避免两条写入路径慢慢漂移。
  ///
  /// id 非空不等于「编辑」：导表时 parse 会给新行分配 uuid，编辑页也可能
  /// 带着一个已被清空的 id 进来。只认 draft.id 会把它们全当成编辑，
  /// update 0 行后仍然报成功，用户看到「已写入 1 件」但列表里空空如也。
  Future<void> _writeItem(String id, ItemDraft draft, DateTime now) async {
    final companion = ItemsCompanion(
      id: Value(id),
      title: Value(draft.title),
      category: Value(draft.category),
      brand: Value(draft.brand),
      model: Value(draft.model),
      storage: Value(draft.storage),
      color: Value(draft.color),
      conditionBought: Value(draft.conditionBought),
      conditionSold: Value(draft.conditionSold),
      status: Value(draft.status),
      sourcePlatform: Value(draft.sourcePlatform),
      buyDate: Value(draft.buyDate),
      buyPriceCents: Value(draft.buyPriceCents),
      sellDate: Value(draft.sellDate),
      sellPriceCents: Value(draft.sellPriceCents),
      sellPlatform: Value(draft.sellPlatform),
      lotId: Value(draft.lotId),
      note: Value(draft.note),
      batteryHealth: Value(draft.batteryHealth),
      listPriceCents: Value(draft.listPriceCents),
      tradeInCents: Value(draft.tradeInCents),
      warrantyStatus: Value(draft.warrantyStatus),
      warrantyStart: Value(draft.warrantyStart),
      warrantyEnd: Value(draft.warrantyEnd),
      serial: Value(draft.serial),
      merchantWarrantyStart: Value(draft.merchantWarrantyStart),
      merchantWarrantyEnd: Value(draft.merchantWarrantyEnd),
      refundCents: Value(draft.refundCents),
      refundReceived: Value(draft.refundReceived),
      returnedAt: Value(draft.returnedAt),
      returnNote: Value(draft.returnNote),
      createdAt: Value(now),
      updatedAt: Value(now),
      deviceId: Value(_deviceId),
    );

    final existing = draft.id == null ? null : await _items.findById(id);
    if (existing == null) {
      await _items.insertItem(companion);
    } else {
      // 编辑不覆盖 createdAt / deviceId（deviceId 记录最初创建者）。
      //
      // deletedAt 必须显式清空：导入一份「自己导出过的表」时，id 往往
      // 正好命中本地已软删的行。只 update 不清墓碑，数据确实写进了库，
      // 但列表按 deleted_at 过滤，用户看到「已写入 N 件」却什么都没有——
      // 这就是「导入提示成功、实际没导入」的来源。
      await (_db.update(_db.items)..where((t) => t.id.equals(id))).write(
        companion.copyWith(
          createdAt: const Value.absent(),
          deviceId: const Value.absent(),
          deletedAt: const Value(null),
        ),
      );
    }
  }

  /// 恢复一件商品的全部账：商品 → 轮次 → 费用 / 售后，一个事务。
  ///
  /// 与 [save] 的差别：
  /// - **不调 `_ensureCycleId`**。轮次以表里的为准，状态不再反推轮次，
  ///   否则「已到账 + 一条退货轮 + 一条已到账轮」会被补出第三轮。
  /// - 费用 / 售后按**序号**找回轮次 id，写完给表里没有的旧行打墓碑
  ///   （全量替换语义，重复导入同一份表不会累积重复行）。
  /// - 轮次只 upsert，不墓碑表里没有的轮次：轮次是历史成交，
  ///   误删一条就是一笔账消失；多出来的旧轮次宁可留着。
  Future<String> restoreItem(
    ItemDraft draft, {
    required List<CycleDraft> cycles,
    required List<ExpenseDraft> expenses,
    required List<AfterSaleDraft> afterSales,
  }) async {
    final now = DateTime.now();
    final id = draft.id ?? _uuid.v4();

    await _db.transaction(() async {
      await _writeItem(id, draft, now);

      // v10：旧「成交轮次」文件没有商品退款列，用最新一条 returned 轮回填，
      // 否则导进来的退货商品会变成「退款 0」。
      final latestReturn = cycles
          .where((c) => c.status == CycleStatus.returned)
          .fold<CycleDraft?>(
            null,
            (a, b) => a == null || b.seq > a.seq ? b : a,
          );
      if (draft.status == ItemStatus.returned &&
          draft.refundCents == 0 &&
          latestReturn != null) {
        await (_db.update(_db.items)..where((t) => t.id.equals(id))).write(
          ItemsCompanion(
            refundCents: Value(latestReturn.refundCents),
            refundReceived: Value(latestReturn.wasReceived),
            returnedAt: Value(latestReturn.closedAt),
            returnNote: Value(latestReturn.note),
            updatedAt: Value(now),
          ),
        );
      }

      // 费用：全量替换。不在表里的旧行打墓碑（保留墓碑给同步），
      // 在表里的行有 id 就复活 + 覆盖，没 id 才插新行。
      final keepExpenseIds = <String>{
        for (final e in expenses)
          if (e.id != null) e.id!,
      };
      final staleExpenses = _db.update(_db.expenses)
        ..where((t) => t.itemId.equals(id));
      if (keepExpenseIds.isNotEmpty) {
        staleExpenses.where((t) => t.id.isNotIn(keepExpenseIds));
      }
      await staleExpenses.write(
        ExpensesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );

      for (final e in expenses) {
        final expenseId = e.id ?? _uuid.v4();
        final exists = await (_db.select(
          _db.expenses,
        )..where((t) => t.id.equals(expenseId))).getSingleOrNull();
        if (exists == null) {
          await _items.insertExpense(
            ExpensesCompanion(
              id: Value(expenseId),
              itemId: Value(id),
              kind: Value(e.kind),
              side: Value(e.side),
              amountCents: Value(e.amountCents),
              incurredAt: Value(e.incurredAt),
              note: Value(e.note),
              createdAt: Value(now),
              updatedAt: Value(now),
              deviceId: Value(_deviceId),
            ),
          );
        } else {
          await (_db.update(
            _db.expenses,
          )..where((t) => t.id.equals(expenseId))).write(
            ExpensesCompanion(
              itemId: Value(id),
              kind: Value(e.kind),
              side: Value(e.side),
              amountCents: Value(e.amountCents),
              incurredAt: Value(e.incurredAt),
              note: Value(e.note),
              deletedAt: const Value(null),
              updatedAt: Value(now),
            ),
          );
        }
      }

      // 售后：同上，全量替换。
      final keepAfterSaleIds = <String>{
        for (final a in afterSales)
          if (a.id != null) a.id!,
      };
      final staleAfterSales = _db.update(_db.afterSales)
        ..where((t) => t.itemId.equals(id));
      if (keepAfterSaleIds.isNotEmpty) {
        staleAfterSales.where((t) => t.id.isNotIn(keepAfterSaleIds));
      }
      await staleAfterSales.write(
        AfterSalesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );

      for (final a in afterSales) {
        final afterSaleId = a.id ?? _uuid.v4();
        final exists = await (_db.select(
          _db.afterSales,
        )..where((t) => t.id.equals(afterSaleId))).getSingleOrNull();
        if (exists == null) {
          await _db.into(_db.afterSales).insert(
            AfterSalesCompanion.insert(
              id: afterSaleId,
              itemId: id,
              kind: a.kind,
              amountCents: a.amountCents,
              happenedAt: a.happenedAt,
              note: Value(a.note),
              createdAt: now,
              updatedAt: now,
              deviceId: _deviceId,
            ),
          );
        } else {
          await (_db.update(
            _db.afterSales,
          )..where((t) => t.id.equals(afterSaleId))).write(
            AfterSalesCompanion(
              itemId: Value(id),
              kind: Value(a.kind),
              amountCents: Value(a.amountCents),
              happenedAt: Value(a.happenedAt),
              note: Value(a.note),
              deletedAt: const Value(null),
              updatedAt: Value(now),
            ),
          );
        }
      }
    });

    return id;
  }

  /// 标记为已售出。
  ///
  /// [listPriceCents] / [tradeInCents] 是置换留痕（挂牌价、旧机抵扣），
  /// **不参与利润**：旧机的价值要等它作为新商品再卖出去才结算，
  /// 现在就在这一单里扣，同一台机器会被算两次。
  Future<void> markSold(
    String itemId, {
    required int sellPriceCents,
    DateTime? sellDate,
    String? sellPlatform,
    String? conditionSold,
    int? listPriceCents,
    int? tradeInCents,
    DateTime? merchantWarrantyStart,
    DateTime? merchantWarrantyEnd,
  }) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    if (item.status != ItemStatus.inStock && item.status != ItemStatus.listed) {
      throw StateError('只有在库/已上架的商品能标记卖出');
    }
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.sold),
        sellPriceCents: Value(sellPriceCents),
        sellDate: Value(sellDate ?? now),
        sellPlatform: Value(sellPlatform),
        conditionSold: Value(conditionSold),
        listPriceCents: Value(listPriceCents),
        tradeInCents: Value(tradeInCents),
        merchantWarrantyStart: Value(merchantWarrantyStart),
        merchantWarrantyEnd: Value(merchantWarrantyEnd),
        refundCents: const Value(0),
        refundReceived: const Value(false),
        returnedAt: const Value(null),
        returnNote: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  /// 只补写商家保修两个日期（升级前已卖出的老记录用）。
  ///
  /// 不碰状态与卖出信息：这条路径存在的唯一目的是给老数据补一个承诺区间。
  Future<void> setMerchantWarranty(
    String itemId, {
    required DateTime start,
    required DateTime end,
  }) async {
    final now = DateTime.now();
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        merchantWarrantyStart: Value(start),
        merchantWarrantyEnd: Value(end),
        updatedAt: Value(now),
      ),
    );
  }

  /// 标记货款已到账。
  ///
  /// 与 [markSold] 的差别只在状态：卖出价、卖出日期、渠道都原样保留，
  /// 唯一的变化是这单不再计入「待收货款」。
  Future<void> markCompleted(String itemId) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    if (item.status != ItemStatus.sold) {
      throw StateError('只有「已卖出」的商品能标记到账');
    }
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.completed),
        updatedAt: Value(now),
      ),
    );
  }

  /// 从「已到账」退回「已卖出」：钱其实没到，或者点错了。
  Future<void> unmarkCompleted(String itemId) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    if (item.status != ItemStatus.completed) {
      throw StateError('只有「已到账」的商品能退回已卖出');
    }
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.sold),
        updatedAt: Value(now),
      ),
    );
  }

  /// 退货：写一条退款记录，状态置 returned。
  ///
  /// **不再清空卖价与卖出日期** —— 那笔成交发生过，退款是另一件事；
  /// 利润按 `(卖价 − 退款) − 成本` 算，退全款时退化为原来的「全额计亏」。
  Future<void> markReturned(
    String itemId, {
    required int refundCents,
    String? note,
    bool markReceived = false,
  }) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    if (item.status != ItemStatus.sold && item.status != ItemStatus.completed) {
      throw StateError('只有「已卖出」或「已到账」的商品能退货');
    }
    final received = item.status == ItemStatus.completed || markReceived;
    final sellPrice = item.sellPriceCents ?? 0;
    if (refundCents < 0 || refundCents > sellPrice) {
      throw ArgumentError('退款金额必须在 0 与原卖价之间');
    }

    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.returned),
        refundCents: Value(refundCents),
        refundReceived: Value(received),
        returnedAt: Value(now),
        returnNote: Value(note),
        updatedAt: Value(now),
      ),
    );
  }

  /// 记一笔售后（维修 / 赠送 / 其他）。
  ///
  /// v10 起售后只挂商品，不再挂轮次。
  Future<String> addAfterSale({
    required String itemId,
    required String kind,
    required int amountCents,
    required DateTime happenedAt,
    String? note,
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await _db.into(_db.afterSales).insert(
      AfterSalesCompanion.insert(
        id: id,
        itemId: itemId,
        kind: kind,
        amountCents: amountCents,
        happenedAt: happenedAt,
        note: Value(note),
        createdAt: now,
        updatedAt: now,
        deviceId: _deviceId,
      ),
    );
    return id;
  }

  Future<List<AfterSale>> afterSalesOf(String itemId) =>
      (_db.select(_db.afterSales)
            ..where((t) => t.itemId.equals(itemId) & t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.happenedAt)]))
          .get();

  /// 软删一条售后，保留墓碑给同步。
  Future<void> deleteAfterSale(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.afterSales)..where((t) => t.id.equals(id))).write(
      AfterSalesCompanion(
        deletedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  /// 标记为已上架（挂出去卖，但还没卖掉）。仍在途，算资金占用不算利润。
  Future<void> markListed(String itemId) async {
    final now = DateTime.now();
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.listed),
        updatedAt: Value(now),
      ),
    );
  }

  /// 报废：货没了，底价在本轮结算。
  ///
  /// - 已卖出：把当前轮置 scrapped（成交没收到钱，收入按 0）。
  /// - 已退货 / 在库 / 已上架：新开一条 scrapped 轮，底价记在它身上。
  Future<void> markScrapped(String itemId) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    if (item.status == ItemStatus.completed) {
      throw StateError('已到账商品不能报废');
    }
    if (item.status == ItemStatus.scrapped) return;

    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.scrapped),
        sellPriceCents: const Value(null),
        sellDate: const Value(null),
        refundCents: const Value(0),
        refundReceived: const Value(false),
        returnedAt: const Value(null),
        returnNote: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  /// 重新上架（退货后再卖、报废后悔了都走这里）。
  ///
  /// - 已卖出：本轮没成交，结为 `cancelled`，本轮费用仍算损失。
  /// - 已报废：软删报废轮，底价回到在途。
  /// - 已退货：退货轮保留，商品直接回在库。
  Future<void> backToStock(String itemId) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    if (item.status == ItemStatus.completed) {
      throw StateError('已到账商品不能直接回库，请先退货');
    }
    if (item.status == ItemStatus.inStock) return;

    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.inStock),
        sellPriceCents: const Value(null),
        sellDate: const Value(null),
        refundCents: const Value(0),
        refundReceived: const Value(false),
        returnedAt: const Value(null),
        returnNote: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> delete(String itemId) =>
      _items.softDeleteItem(itemId, now: DateTime.now());

  /// 保存一张已处理好的图片。
  Future<String> addImage({
    required String itemId,
    required AttachmentRole role,
    required List<int> bytes,
    required List<int> thumb,
    required int width,
    required int height,
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await _attachments.insert(
      AttachmentsCompanion(
        id: Value(id),
        itemId: Value(itemId),
        role: Value(role),
        mime: const Value('image/jpeg'),
        bytes: Value(Uint8List.fromList(bytes)),
        thumb: Value(Uint8List.fromList(thumb)),
        width: Value(width),
        height: Value(height),
        sizeBytes: Value(bytes.length),
        createdAt: Value(now),
        updatedAt: Value(now),
        deviceId: Value(_deviceId),
      ),
    );
    return id;
  }

  Future<void> deleteImage(String id) =>
      _attachments.softDelete(id, now: DateTime.now());

  Future<Uint8List?> fullImage(String attachmentId) =>
      _attachments.bytesOf(attachmentId);

  Future<Uint8List?> thumbImage(String attachmentId) =>
      _attachments.thumbOf(attachmentId);
}
