import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/date_period.dart';
import '../../domain/enums.dart';
import '../../domain/intake_rules.dart';
import '../../domain/profit.dart';
import '../../domain/scan_code.dart';
import '../dao/attachment_dao.dart';
import '../dao/inspection_dao.dart';
import '../dao/item_dao.dart';
import '../dao/staff_dao.dart';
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
    this.stockBucket,
    this.intakeStage,
    this.firstReviewer,
    this.secondReviewer,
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

  /// 库归属。null = 不指定：新建时按验机结论推导，编辑时沿用库里的值。
  final StockBucket? stockBucket;

  /// 以下三项只给「表格导入 / 恢复」用：界面永远不传，
  /// 入库阶段与签名只能由验机流程写，不能让人在表单里手改。
  final IntakeStage? intakeStage;
  final String? firstReviewer;
  final String? secondReviewer;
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

/// 入库流程的业务错误（信息直接给用户看）。
class IntakeException implements Exception {
  const IntakeException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// 两轮结论不一致。携带差异清单，界面据此列出「项名 / 一审 / 二审」。
class ReviewMismatchException extends IntakeException {
  ReviewMismatchException(this.diffs)
      : super(
          '两轮结论不一致：${diffs.map((d) => d.toString()).join('；')}',
        );

  final List<InspectionDiff> diffs;
}

/// 一次签名：谁 + 本人 4 位密码。仓储层负责校验，界面只负责收集。
class SignatureDraft {
  const SignatureDraft({required this.name, required this.pin});

  final String name;
  final String pin;
}

/// 一轮验机的提交内容：15 项结论 + 新增附件 + 要删的附件。
class InspectionDraft {
  const InspectionDraft({
    required this.results,
    this.files = const [],
    this.removedAttachmentIds = const [],
  });

  final Map<String, InspectionResult> results;
  final List<InspectionFileDraft> files;
  final List<String> removedAttachmentIds;
}

/// 待写入的验机附件（图片已处理成缩略图，视频 / 文件是原始字节）。
class InspectionFileDraft {
  const InspectionFileDraft({
    required this.stepKey,
    required this.name,
    required this.mime,
    required this.bytes,
    this.thumb,
    this.width,
    this.height,
  });

  final String stepKey;
  final String name;
  final String mime;
  final Uint8List bytes;
  final Uint8List? thumb;
  final int? width;
  final int? height;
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
    InspectionDao? inspectionDao,
    StaffDao? staffDao,
  }) : _db = db,
       _items = itemDao,
       _attachments = attachmentDao,
       _inspections = inspectionDao ?? InspectionDao(db),
       _staff = staffDao ?? StaffDao(db),
       _deviceId = deviceId,
       _uuid = uuid;

  final AppDatabase _db;
  final ItemDao _items;
  final AttachmentDao _attachments;
  final InspectionDao _inspections;
  final StaffDao _staff;
  final String _deviceId;
  final Uuid _uuid;

  Stream<List<ItemListRow>> watchList({
    ItemStatus? status,
    Set<ItemStatus>? statuses,
    IntakeStage? stage,
    String? keyword,
    DateField? dateField,
    DateRange? range,
  }) => _items.watchList(
    status: status,
    statuses: statuses,
    stage: stage,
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

  /// 保存商品 + 其费用 + 一审验机。整套操作在一个事务里，失败则全部回滚。
  ///
  /// [inspection] 与 [signature] 通常成对出现：首次提交或改动验机结论 / 附件时，
  /// 必须由本人签名；只改价格、备注这类资料时不传即可，不会要求签名。
  Future<String> save(
    ItemDraft draft,
    List<ExpenseDraft> expenses, {
    InspectionDraft? inspection,
    SignatureDraft? signature,
    bool enforceIntake = true,
  }) async {
    final now = DateTime.now();
    final id = draft.id ?? _uuid.v4();
    final existing = draft.id == null ? null : await _items.findById(id);
    final plan = await _planIntake(
      id: id,
      draft: draft,
      existing: existing,
      inspection: inspection,
      signature: signature,
      now: now,
      enforceIntake: enforceIntake,
    );

    await _db.transaction(() async {
      await _writeItem(
        id,
        draft,
        now,
        status: plan.status,
        intakeStage: plan.stage,
        stockBucket: plan.bucket,
        firstReviewer: plan.firstReviewer,
        firstReviewedAt: plan.firstReviewedAt,
        clearSecondSignature: plan.clearSecondSignature,
      );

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

      if (inspection != null) {
        await _inspections.replaceStage(
          id,
          InspectionStage.first,
          inspection.results,
          deviceId: _deviceId,
          now: now,
        );
        await _applyFiles(id, InspectionStage.first, inspection, now);
      }
    });

    return id;
  }

  /// 二审提交：写入二审的一轮结论与附件，再比对两轮。
  ///
  /// **不一致时也先落二审草稿，再抛 [ReviewMismatchException]** —— 用户明确要求
  /// 退回/重核不能白填一遍；签名只有在两轮一致时才写入。
  ///
  /// 已入库的商品也允许再走一次（单独改二审）：一致就保持已入库并刷新二审签名，
  /// 不一致就退回待二审（二审签名作废、内容保留）。
  Future<void> submitSecondReview(
    String itemId, {
    required InspectionDraft inspection,
    required SignatureDraft signature,
    StockBucket? stockBucket,
  }) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw const IntakeException('商品不存在');
    if (item.intakeStage == IntakeStage.pendingFirst) {
      throw const IntakeException('该商品正在等一审重新验机，还不能提交二审');
    }
    if (!isPhoneCategory(item.category)) {
      throw const IntakeException('只有手机需要验机');
    }
    final reReview = item.intakeStage == IntakeStage.stocked;
    final history =
        item.status == ItemStatus.sold ||
        item.status == ItemStatus.completed ||
        item.status == ItemStatus.returned ||
        item.status == ItemStatus.returnedToSeller ||
        item.status == ItemStatus.scrapped;

    final incomplete = inspectionError(
      category: item.category,
      isNew: false,
      hasStored: true,
      results: inspection.results,
    );
    if (incomplete != null) throw IntakeException(incomplete);

    await _verifySignature(signature);
    final reviewer = reviewerError(item.firstReviewer, signature.name);
    if (reviewer != null) throw IntakeException(reviewer);

    final first = await _inspections.resultsOf(
      itemId,
      InspectionStage.first,
    );
    if (first.isEmpty) {
      throw const IntakeException('还没有一审记录，不能提交二审');
    }

    await _db.transaction(() async {
      await _inspections.replaceStage(
        itemId,
        InspectionStage.second,
        inspection.results,
        deviceId: _deviceId,
        now: now,
      );
      await _applyFiles(itemId, InspectionStage.second, inspection, now);
    });

    final diffs = inspectionDiffs(first, inspection.results);
    if (diffs.isNotEmpty) {
      if (reReview && !history) {
        // 单独改二审改成和一审不一致：不能保持已入库，退回待二审等两边对齐。
        await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
          ItemsCompanion(
            intakeStage: const Value(IntakeStage.pendingSecond),
            secondReviewer: const Value(null),
            secondReviewedAt: const Value(null),
            status: item.status == ItemStatus.listed
                ? const Value(ItemStatus.inStock)
                : const Value.absent(),
            updatedAt: Value(now),
          ),
        );
      }
      throw ReviewMismatchException(diffs);
    }

    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        intakeStage: const Value(IntakeStage.stocked),
        secondReviewer: Value(signature.name),
        secondReviewedAt: Value(now),
        // 二审把库定稿：不指定就按两轮一致的结论推导。
        stockBucket: Value(stockBucket ?? defaultBucket(inspection.results)),
        updatedAt: Value(now),
      ),
    );
  }

  /// 单独修改一审：重新写一审的结论与附件，并由一审人签名。
  ///
  /// 保存后商品一律退回「待二审」—— 一审的结论变了，上一轮二审背书的是旧结论。
  /// 二审已填的内容保留，只把二审签名作废。
  Future<void> submitFirstReview(
    String itemId, {
    required InspectionDraft inspection,
    required SignatureDraft signature,
  }) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw const IntakeException('商品不存在');
    if (!isPhoneCategory(item.category)) {
      throw const IntakeException('只有手机需要验机');
    }
    final incomplete = inspectionError(
      category: item.category,
      isNew: false,
      hasStored: true,
      results: inspection.results,
    );
    if (incomplete != null) throw IntakeException(incomplete);
    await _verifySignature(signature);

    await _db.transaction(() async {
      await _inspections.replaceStage(
        itemId,
        InspectionStage.first,
        inspection.results,
        deviceId: _deviceId,
        now: now,
      );
      await _applyFiles(itemId, InspectionStage.first, inspection, now);
    });

    // 已卖出 / 退货 / 报废属于历史交易：补录一审只留签名，不倒退入库状态。
    final history =
        item.status == ItemStatus.sold ||
        item.status == ItemStatus.completed ||
        item.status == ItemStatus.returned ||
        item.status == ItemStatus.returnedToSeller ||
        item.status == ItemStatus.scrapped;
    var stage = intakeStageAfter(
      stage: item.intakeStage,
      inspectionChanged: true,
      status: item.status,
    );
    if (item.intakeStage == IntakeStage.pendingFirst) {
      stage = IntakeStage.pendingSecond;
    }
    final status = !history && item.status == ItemStatus.listed
        ? ItemStatus.inStock
        : item.status;
    final clearSecond = !history && stage == IntakeStage.pendingSecond;
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        intakeStage: Value(stage),
        firstReviewer: Value(signature.name),
        firstReviewedAt: Value(now),
        secondReviewer: clearSecond ? const Value(null) : const Value.absent(),
        secondReviewedAt: clearSecond
            ? const Value(null)
            : const Value.absent(),
        status: Value(status),
        updatedAt: Value(now),
      ),
    );
  }

  /// 退回一审重验：只清二审签名，**不清**二审已填的结论与附件。
  Future<void> backToFirstReview(String itemId) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw const IntakeException('商品不存在');
    if (item.intakeStage != IntakeStage.pendingSecond) {
      throw const IntakeException('只有待二审的商品才能退回一审');
    }
    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        intakeStage: const Value(IntakeStage.pendingFirst),
        secondReviewer: const Value(null),
        secondReviewedAt: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  /// 一次保存的入库计划：状态、库、签名、是否作废二审签名。
  Future<_IntakePlan> _planIntake({
    required String id,
    required ItemDraft draft,
    required Item? existing,
    required InspectionDraft? inspection,
    required SignatureDraft? signature,
    required DateTime now,
    bool enforceIntake = true,
  }) async {
    final old = existing;
    final isNew = old == null;
    final phone = isPhoneCategory(draft.category);

    // 表格导入 / 恢复走的路径：不校验签名与 15 项，阶段与库按表里给的来。
    if (!enforceIntake) {
      return _IntakePlan(
        stage: draft.intakeStage ?? old?.intakeStage ?? IntakeStage.stocked,
        status: draft.status,
        bucket: draft.stockBucket,
        firstReviewer: null,
        firstReviewedAt: null,
        clearSecondSignature: false,
      );
    }
    final stored = old == null
        ? const <String, InspectionResult>{}
        : await _inspections.resultsOf(id, InspectionStage.first);
    final hasStored = old != null && await _inspections.hasAny(id);

    final error = inspectionError(
      category: draft.category,
      isNew: isNew,
      hasStored: hasStored,
      results: inspection?.results ?? stored,
    );
    if (error != null) throw IntakeException(error);

    final changed =
        inspection != null &&
        (isNew ||
            !_sameResults(stored, inspection.results) ||
            inspection.files.isNotEmpty ||
            inspection.removedAttachmentIds.isNotEmpty);

    // 退回一审后，哪怕内容一个字没改，重填一遍也必须重新签名才会回到待二审。
    final reSign =
        old != null &&
        old.intakeStage == IntakeStage.pendingFirst &&
        inspection != null;

    if (phone && (changed || reSign)) {
      if (signature == null) {
        throw const IntakeException('改动验机需要本人签名');
      }
      await _verifySignature(signature);
    }

    var stage = old == null
        ? (phone ? IntakeStage.pendingSecond : IntakeStage.stocked)
        : intakeStageAfter(
            stage: old.intakeStage,
            inspectionChanged: changed,
            status: draft.status,
          );
    if (reSign && signature != null) {
      // 一审重签：回到待二审。
      stage = IntakeStage.pendingSecond;
    }

    var status = draft.status;
    var clearSecond = false;
    if (old != null && changed) {
      if (old.intakeStage == IntakeStage.stocked &&
          stage == IntakeStage.pendingSecond) {
        clearSecond = true;
        if (old.status == ItemStatus.listed) {
          // 待二审商品不允许停在「已上架」。
          status = ItemStatus.inStock;
        }
      } else if (old.intakeStage == IntakeStage.pendingSecond) {
        // 二审还没签成，改基准一样要让「已签」失效（本来就没有）。
        clearSecond = true;
      }
    }

    final bucket =
        draft.stockBucket ??
        (isNew && phone ? defaultBucket(inspection?.results ?? stored) : null);

    final signed = phone && inspection != null && signature != null;
    return _IntakePlan(
      stage: stage,
      status: status,
      bucket: bucket,
      firstReviewer: signed ? signature.name : null,
      firstReviewedAt: signed ? now : null,
      clearSecondSignature: clearSecond,
    );
  }

  Future<void> _verifySignature(SignatureDraft signature) async {
    final staff = await _staff.all();
    final matches = staff.where((s) => s.name == signature.name).toList();
    if (matches.isEmpty) {
      throw IntakeException('签名「${signature.name}」不在人员名单里');
    }
    final record = matches.first;
    if (record.pinHash == null) {
      throw IntakeException('${record.name} 还没设置密码');
    }
    if (!await _staff.verify(record, signature.pin)) {
      throw const IntakeException('密码不对');
    }
  }

  bool _sameResults(
    Map<String, InspectionResult> a,
    Map<String, InspectionResult> b,
  ) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (b[entry.key] != entry.value) return false;
    }
    return true;
  }

  /// 写入某一轮的新增附件，并软删用户删掉的附件。
  Future<void> _applyFiles(
    String itemId,
    InspectionStage stage,
    InspectionDraft inspection,
    DateTime now,
  ) async {
    for (final id in inspection.removedAttachmentIds) {
      await _attachments.softDelete(id, now: now);
    }
    for (final file in inspection.files) {
      await _attachments.insert(
        AttachmentsCompanion(
          id: Value(_uuid.v4()),
          itemId: Value(itemId),
          role: const Value(AttachmentRole.inspection),
          mime: Value(file.mime),
          bytes: Value(file.bytes),
          thumb: file.thumb == null
              ? const Value(null)
              : Value(file.thumb),
          width: Value(file.width),
          height: Value(file.height),
          sizeBytes: Value(file.bytes.length),
          stepKey: Value(file.stepKey),
          stage: Value(stage),
          createdAt: Value(now),
          updatedAt: Value(now),
          deviceId: Value(_deviceId),
        ),
      );
    }
  }

  /// 只有「已入库 + 正常库」才允许上架 / 卖出。
  void _ensureSellable(Item item) {
    if (item.intakeStage != IntakeStage.stocked) {
      throw const IntakeException('该商品还没完成二审，不能上架或卖出');
    }
    if (item.stockBucket != StockBucket.normal) {
      throw const IntakeException('风险库的商品不能上架或卖出，需重新验机并完成二审转为正常库');
    }
  }

  /// 商品行的 upsert。save / restoreItem 共用，避免两条写入路径慢慢漂移。
  ///
  /// id 非空不等于「编辑」：导表时 parse 会给新行分配 uuid，编辑页也可能
  /// 带着一个已被清空的 id 进来。只认 draft.id 会把它们全当成编辑，
  /// update 0 行后仍然报成功，用户看到「已写入 1 件」但列表里空空如也。
  Future<void> _writeItem(
    String id,
    ItemDraft draft,
    DateTime now, {
    ItemStatus? status,
    IntakeStage? intakeStage,
    StockBucket? stockBucket,
    String? firstReviewer,
    DateTime? firstReviewedAt,
    bool clearSecondSignature = false,
  }) async {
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
      status: Value(status ?? draft.status),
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
      // 入库：null 一律「不指定」，插入走列默认值、更新保留原值。
      stockBucket: (stockBucket ?? draft.stockBucket) == null
          ? const Value.absent()
          : Value(stockBucket ?? draft.stockBucket!),
      intakeStage: (intakeStage ?? draft.intakeStage) == null
          ? const Value.absent()
          : Value(intakeStage ?? draft.intakeStage!),
      firstReviewer: (firstReviewer ?? draft.firstReviewer) == null
          ? const Value.absent()
          : Value(firstReviewer ?? draft.firstReviewer),
      firstReviewedAt: firstReviewedAt == null
          ? const Value.absent()
          : Value(firstReviewedAt),
      // 改动验机基准时二审签名作废；内容（结论与附件）保留。
      secondReviewer: clearSecondSignature
          ? const Value(null)
          : (draft.secondReviewer == null
                ? const Value.absent()
                : Value(draft.secondReviewer)),
      secondReviewedAt: clearSecondSignature
          ? const Value(null)
          : const Value.absent(),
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
    _ensureSellable(item);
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

  /// 风险库机器**退货给卖家**。
  ///
  /// 风险库 = 要退掉的机器：不卖，原路退回。这里的退款是**卖家退给我们**的钱，
  /// 亏损口径 = (买入 − 退款) + 费用 + 售后；退款默认已到账，不向用户问到账状态。
  /// 买进后花的运费、维修费照样进了结亏损。
  Future<void> markReturnedToSeller(
    String itemId, {
    required int refundCents,
    String? note,
  }) async {
    final now = DateTime.now();
    final item = await _items.findById(itemId);
    if (item == null) throw const IntakeException('商品不存在');
    if (item.stockBucket != StockBucket.risk) {
      throw const IntakeException('只有风险库的商品需要退货给卖家');
    }
    if (item.status != ItemStatus.inStock && item.status != ItemStatus.listed) {
      throw const IntakeException('只有在库 / 已上架的商品能退货给卖家');
    }
    if (refundCents < 0 || refundCents > item.buyPriceCents) {
      throw const IntakeException('退款金额必须在 0 与买入价之间');
    }

    await (_db.update(_db.items)..where((t) => t.id.equals(itemId))).write(
      ItemsCompanion(
        status: const Value(ItemStatus.returnedToSeller),
        // 从没卖出过：卖价与卖出日期保持为空，利润按「退货款 − 成本」算。
        sellPriceCents: const Value(null),
        sellDate: const Value(null),
        refundCents: Value(refundCents),
        // 退款默认已到账：口径里恒按录入金额冲减，不再有「未到账 = 全额计亏」。
        refundReceived: const Value(true),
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
    final item = await _items.findById(itemId);
    if (item == null) throw StateError('商品不存在：$itemId');
    _ensureSellable(item);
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
/// 一次保存算出来的入库计划（内部用）。
class _IntakePlan {
  const _IntakePlan({
    required this.stage,
    required this.status,
    required this.bucket,
    required this.firstReviewer,
    required this.firstReviewedAt,
    required this.clearSecondSignature,
  });

  final IntakeStage stage;
  final ItemStatus status;
  final StockBucket? bucket;
  final String? firstReviewer;
  final DateTime? firstReviewedAt;
  final bool clearSecondSignature;
}
