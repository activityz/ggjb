import 'package:drift/drift.dart';

import '../../domain/date_period.dart';
import '../../domain/enums.dart';
import '../../domain/profit.dart';
import '../db/app_database.dart';

/// 一件商品 + 它的全部未删除费用 / 售后。
class ItemWithExpenses {
  const ItemWithExpenses({
    required this.item,
    required this.expenses,
    this.afterSales = const [],
  });

  final Item item;
  final List<Expense> expenses;
  final List<AfterSale> afterSales;

  int get expenseCents => expenses.fold(0, (sum, e) => sum + e.amountCents);

  int get afterSaleCents =>
      afterSales.fold(0, (sum, a) => sum + a.amountCents);

  /// 手机成本 = 买入 + 所有费用（不再按轮次分摊）。
  int get costCents => item.buyPriceCents + expenseCents;

  ProfitLine toProfitLine() => _itemLine(
    item,
    expenseCents: expenseCents,
    afterSaleCents: afterSaleCents,
  );
}

/// 列表页用的轻量行。
class ItemListRow {
  const ItemListRow({
    required this.item,
    required this.expenseCents,
    this.afterSaleCents = 0,
    required this.thumb,
  });

  final Item item;
  final int expenseCents;
  final int afterSaleCents;
  final Uint8List? thumb;

  ProfitLine get profitLine => _itemLine(
    item,
    expenseCents: expenseCents,
    afterSaleCents: afterSaleCents,
  );

  int get lossCents {
    final p = profitLine.profitCents ?? 0;
    return p < 0 ? p : 0;
  }

  bool get hasLoss => lossCents < 0;

  /// 在途本金：在库/在架 = 买入 + 费用 + 售后；已退货 = 买入 + 费用。
  int get capitalCents {
    if (item.status == ItemStatus.inStock ||
        item.status == ItemStatus.listed) {
      return item.buyPriceCents + expenseCents + afterSaleCents;
    }
    if (item.status == ItemStatus.returned) {
      return item.buyPriceCents + expenseCents;
    }
    return 0;
  }
}

/// 商品当前状态 → 利润行。退货只算净退款；成本在资产行里。
ProfitLine _itemLine(
  Item item, {
  required int expenseCents,
  required int afterSaleCents,
}) {
  switch (item.status) {
    case ItemStatus.sold:
    case ItemStatus.completed:
      return ProfitLine(
        itemId: item.id,
        status: item.status,
        buyPriceCents: item.buyPriceCents,
        expenseCents: expenseCents,
        afterSaleCents: afterSaleCents,
        sellPriceCents: item.sellPriceCents,
        tradeInCents: item.tradeInCents ?? 0,
        kind: ProfitKind.sale,
        date: item.sellDate ?? item.updatedAt,
      );
    case ItemStatus.returned:
      return ProfitLine(
        itemId: item.id,
        status: ItemStatus.returned,
        buyPriceCents: 0,
        expenseCents: 0,
        afterSaleCents: afterSaleCents,
        sellPriceCents: item.sellPriceCents,
        refundCents: item.refundCents,
        refundReceived: item.refundReceived,
        kind: ProfitKind.returnCycle,
        date: item.returnedAt,
      );
    case ItemStatus.returnedToSeller:
      // 退卖家：从没卖出过，成本要算进来（退款 − 买入 − 费用 − 售后）。
      return ProfitLine(
        itemId: item.id,
        status: ItemStatus.returnedToSeller,
        buyPriceCents: item.buyPriceCents,
        expenseCents: expenseCents,
        afterSaleCents: afterSaleCents,
        refundCents: item.refundCents,
        refundReceived: item.refundReceived,
        kind: ProfitKind.purchaseReturn,
        date: item.returnedAt,
      );
    case ItemStatus.scrapped:
      return ProfitLine(
        itemId: item.id,
        status: ItemStatus.scrapped,
        buyPriceCents: item.buyPriceCents,
        expenseCents: expenseCents,
        afterSaleCents: afterSaleCents,
        tradeInCents: item.tradeInCents ?? 0,
        kind: ProfitKind.sale,
        date: item.updatedAt,
      );
    case ItemStatus.inStock:
    case ItemStatus.listed:
      return ProfitLine(
        itemId: item.id,
        status: item.status,
        buyPriceCents: item.buyPriceCents,
        expenseCents: expenseCents,
        afterSaleCents: afterSaleCents,
        tradeInCents: item.tradeInCents ?? 0,
        kind: ProfitKind.asset,
      );
  }
}

class ItemDao {
  ItemDao(this._db);

  final AppDatabase _db;

  /// 列表流：商品 + 费用合计 + 首图缩略图。
  Stream<List<ItemListRow>> watchList({
    ItemStatus? status,
    Set<ItemStatus>? statuses,
    IntakeStage? stage,
    String? keyword,
    DateField? dateField,
    DateRange? range,
  }) {
    final query = _db.select(_db.items).join([
      leftOuterJoin(
        _db.expenses,
        _db.expenses.itemId.equalsExp(_db.items.id) &
            _db.expenses.deletedAt.isNull(),
      ),
    ]);

    query.where(_db.items.deletedAt.isNull());
    if (statuses != null && statuses.isNotEmpty) {
      query.where(_db.items.status.isInValues(statuses.toList()));
    } else if (status != null) {
      query.where(_db.items.status.equalsValue(status));
    }
    if (stage != null) {
      query.where(_db.items.intakeStage.equalsValue(stage));
    }
    final kw = keyword?.trim();
    if (kw != null && kw.isNotEmpty) {
      final like = '%$kw%';
      query.where(
        _db.items.title.like(like) |
            _db.items.brand.like(like) |
            _db.items.model.like(like) |
            _db.items.note.like(like),
      );
    }

    if (dateField != null) {
      final from = range?.startInclusive;
      final to = range?.endExclusive;
      if (from != null || to != null) {
        switch (dateField) {
          case DateField.buy:
            if (from != null) {
              query.where(_db.items.buyDate.isBiggerOrEqualValue(from));
            }
            if (to != null) {
              query.where(_db.items.buyDate.isSmallerThanValue(to));
            }
          case DateField.sell:
            if (from != null) {
              query.where(_db.items.sellDate.isBiggerOrEqualValue(from));
            }
            if (to != null) {
              query.where(_db.items.sellDate.isSmallerThanValue(to));
            }
          case DateField.both:
            Expression<bool> buy = const Constant(true);
            Expression<bool> sell = const Constant(true);
            if (from != null) {
              buy = buy & _db.items.buyDate.isBiggerOrEqualValue(from);
              sell = sell & _db.items.sellDate.isBiggerOrEqualValue(from);
            }
            if (to != null) {
              buy = buy & _db.items.buyDate.isSmallerThanValue(to);
              sell = sell & _db.items.sellDate.isSmallerThanValue(to);
            }
            query.where(buy | sell);
        }
      }
    }

    query.orderBy([
      OrderingTerm(expression: _db.items.updatedAt, mode: OrderingMode.desc),
    ]);

    return query.watch().asyncMap((rows) async {
      final expenses = <String, int>{};
      final items = <String, Item>{};
      final order = <String>[];
      for (final row in rows) {
        final item = row.readTable(_db.items);
        if (!items.containsKey(item.id)) {
          items[item.id] = item;
          order.add(item.id);
          expenses[item.id] = 0;
        }
        final expense = row.readTableOrNull(_db.expenses);
        if (expense != null) {
          expenses[item.id] = (expenses[item.id] ?? 0) + expense.amountCents;
        }
      }
      if (order.isEmpty) return const <ItemListRow>[];

      final thumbs = await _loadThumbs(order);
      final afterSales = await (_db.select(_db.afterSales)
            ..where((t) => t.itemId.isIn(order) & t.deletedAt.isNull()))
          .get();
      final afterByItem = <String, int>{};
      for (final a in afterSales) {
        afterByItem[a.itemId] = (afterByItem[a.itemId] ?? 0) + a.amountCents;
      }

      return order
          .map(
            (id) => ItemListRow(
              item: items[id]!,
              expenseCents: expenses[id] ?? 0,
              afterSaleCents: afterByItem[id] ?? 0,
              thumb: thumbs[id],
            ),
          )
          .toList(growable: false);
    });
  }

  Future<Map<String, Uint8List?>> _loadThumbs(List<String> itemIds) async {
    if (itemIds.isEmpty) return const {};
    final query = _db.selectOnly(_db.attachments)
      ..addColumns([_db.attachments.itemId, _db.attachments.thumb])
      ..where(
        _db.attachments.itemId.isIn(itemIds) &
            _db.attachments.deletedAt.isNull(),
      )
      ..orderBy([OrderingTerm(expression: _db.attachments.createdAt)]);

    final result = <String, Uint8List?>{};
    final rows = await query.get();
    for (final row in rows) {
      final id = row.read(_db.attachments.itemId);
      if (id == null || result.containsKey(id)) continue;
      final thumb = row.read(_db.attachments.thumb);
      if (thumb != null) result[id] = thumb;
    }
    return result;
  }

  Future<ItemWithExpenses?> load(String id) async {
    final item = await (_db.select(
      _db.items,
    )..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();
    if (item == null) return null;
    final expenses =
        await (_db.select(_db.expenses)
              ..where((t) => t.itemId.equals(id) & t.deletedAt.isNull())
              ..orderBy([(t) => OrderingTerm(expression: t.createdAt)]))
            .get();
    final afterSales =
        await (_db.select(_db.afterSales)
              ..where((t) => t.itemId.equals(id) & t.deletedAt.isNull())
              ..orderBy([(t) => OrderingTerm.desc(t.happenedAt)]))
            .get();
    return ItemWithExpenses(
      item: item,
      expenses: expenses,
      afterSales: afterSales,
    );
  }

  Future<List<Item>> allItems() =>
      (_db.select(_db.items)..where((t) => t.deletedAt.isNull())).get();

  Future<List<Expense>> allExpenses() =>
      (_db.select(_db.expenses)..where((t) => t.deletedAt.isNull())).get();

  /// 全量利润行（看板与导出用）：一件商品一行；退货额外一条资产行。
  Future<List<ProfitLine>> allProfitLines({
    DateField? dateField,
    DateRange? range,
  }) async {
    final items = await (_db.select(
      _db.items,
    )..where((t) => t.deletedAt.isNull())).get();
    final expenses = await allExpenses();
    final afterSales = await (_db.select(
      _db.afterSales,
    )..where((t) => t.deletedAt.isNull())).get();

    final expenseByItem = <String, int>{};
    for (final e in expenses) {
      expenseByItem[e.itemId] =
          (expenseByItem[e.itemId] ?? 0) + e.amountCents;
    }
    final afterByItem = <String, int>{};
    for (final a in afterSales) {
      afterByItem[a.itemId] = (afterByItem[a.itemId] ?? 0) + a.amountCents;
    }

    final lines = <ProfitLine>[];
    final buyDateByItem = <String, DateTime?>{};
    for (final item in items) {
      buyDateByItem[item.id] = item.buyDate;
      final expense = expenseByItem[item.id] ?? 0;
      final after = afterByItem[item.id] ?? 0;

      switch (item.status) {
        case ItemStatus.sold:
        case ItemStatus.completed:
          lines.add(
            _itemLine(item, expenseCents: expense, afterSaleCents: after),
          );
        case ItemStatus.returned:
          // 退货只算净退款；手机成本另出资产行，进在途。
          lines.add(
            _itemLine(item, expenseCents: expense, afterSaleCents: after),
          );
          lines.add(
            ProfitLine(
              itemId: item.id,
              status: ItemStatus.returned,
              buyPriceCents: item.buyPriceCents,
              expenseCents: expense,
              kind: ProfitKind.asset,
            ),
          );
        case ItemStatus.scrapped:
          lines.add(
            _itemLine(item, expenseCents: expense, afterSaleCents: after),
          );
        case ItemStatus.returnedToSeller:
          // 退卖家已经结清：只出这一条损益，不再留资产占用。
          lines.add(
            _itemLine(item, expenseCents: expense, afterSaleCents: after),
          );
        case ItemStatus.inStock:
        case ItemStatus.listed:
          lines.add(
            _itemLine(item, expenseCents: expense, afterSaleCents: after),
          );
      }
    }

    if (dateField == null || range == null || range.isEmpty) return lines;

    final from = range.startInclusive;
    final to = range.endExclusive;
    bool inRange(DateTime? d) {
      if (d == null) return false;
      if (from != null && d.isBefore(from)) return false;
      if (to != null && !d.isBefore(to)) return false;
      return true;
    }

    bool matches(ProfitLine line) {
      if (line.kind == ProfitKind.asset) return true;
      switch (dateField) {
        case DateField.buy:
          return inRange(buyDateByItem[line.itemId]);
        case DateField.sell:
          return inRange(line.date);
        case DateField.both:
          return inRange(buyDateByItem[line.itemId]) || inRange(line.date);
      }
    }

    return lines.where(matches).toList(growable: false);
  }

  Future<Item?> findById(String id) =>
      (_db.select(_db.items)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<Item?> findActiveById(String id) => (_db.select(_db.items)
    ..where((t) => t.id.equals(id) & t.deletedAt.isNull())).getSingleOrNull();

  Future<void> insertItem(ItemsCompanion companion) =>
      _db.into(_db.items).insert(companion);

  Future<void> updateItem(ItemsCompanion companion) => (_db.update(
    _db.items,
  )..where((t) => t.id.equals(companion.id.value))).write(companion);

  Future<void> softDeleteItem(String id, {required DateTime now}) async {
    await (_db.update(_db.items)..where((t) => t.id.equals(id))).write(
      ItemsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
    await (_db.update(_db.expenses)..where((t) => t.itemId.equals(id))).write(
      ExpensesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
    await (_db.update(
      _db.attachments,
    )..where((t) => t.itemId.equals(id))).write(
      AttachmentsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
    await (_db.update(
      _db.afterSales,
    )..where((t) => t.itemId.equals(id))).write(
      AfterSalesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
    await (_db.update(
      _db.inspections,
    )..where((t) => t.itemId.equals(id))).write(
      InspectionsCompanion(deletedAt: Value(now), updatedAt: Value(now)),
    );
  }

  Future<void> insertExpense(ExpensesCompanion companion) =>
      _db.into(_db.expenses).insert(companion);

  Future<void> softDeleteExpense(String id, {required DateTime now}) =>
      (_db.update(_db.expenses)..where((t) => t.id.equals(id))).write(
        ExpensesCompanion(deletedAt: Value(now), updatedAt: Value(now)),
      );

  Future<void> upsertExpense(ExpensesCompanion companion) =>
      _db.into(_db.expenses).insertOnConflictUpdate(companion);
}
