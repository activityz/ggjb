import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/date_period.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/profit.dart';

/// seam: 轮次口径的端到端行为 —— 每笔费用归到哪一轮、底价扣几次、跨月怎么归集。
void main() {
  late AppDatabase db;
  late ItemRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();
    repo = ItemRepository(
      db: db,
      itemDao: ItemDao(db),
      attachmentDao: AttachmentDao(db),
      deviceId: 'dev',
    );
  });

  tearDown(() async {
    await db.close();
  });

  ItemDraft draft({
    String? id,
    ItemStatus status = ItemStatus.inStock,
    int sell = 900000,
    DateTime? sellDate,
  }) => ItemDraft(
    id: id,
    title: '17pro',
    status: status,
    buyPriceCents: 677600,
    sellPriceCents: status.isRealized ? sell : null,
    sellDate: status.isRealized
        ? (sellDate ?? DateTime(2026, 11, 1))
        : null,
  );

  test('两轮卖出：手机成本累计，最终一次结算', () async {
    final id = await repo.save(draft(), const []);

    // 第 1 轮：卖 9000，卖出手续费 146.44
    await repo.markSold(
      id,
      sellPriceCents: 900000,
      sellDate: DateTime(2026, 11, 1),
    );
    await repo.save(draft(id: id, status: ItemStatus.sold), [
      const ExpenseDraft(
        kind: ExpenseKind.sellFee,
        side: ExpenseSide.sell,
        amountCents: 14644,
      ),
    ]);
    await repo.markCompleted(id);
    await repo.markReturned(id, refundCents: 900000, note: '全退');
    final firstExpense = (await db.select(db.expenses).get()).single;

    // 第 2 轮：卖 8000，手续费 100
    await repo.backToStock(id);
    await repo.markSold(
      id,
      sellPriceCents: 800000,
      sellDate: DateTime(2026, 12, 1),
    );
    await repo.save(
      draft(
        id: id,
        status: ItemStatus.sold,
        sell: 800000,
        sellDate: DateTime(2026, 12, 1),
      ),
      [
        // 编辑页会带上全部历史费用；save 是全量替换语义。
        ExpenseDraft(
          id: firstExpense.id,
          kind: firstExpense.kind,
          side: firstExpense.side,
          amountCents: firstExpense.amountCents,
        ),
        const ExpenseDraft(
          kind: ExpenseKind.sellFee,
          side: ExpenseSide.sell,
          amountCents: 10000,
        ),
      ],
    );
    await repo.markCompleted(id);

    final agg = await repo.aggregate();
    expect(agg.returnProfitCents, 0);
    expect(agg.summary.settledProfitCents, 97756);
    expect(agg.summary.totalProfitCents, 97756);
    expect(agg.reconciles, isTrue);

    // v10 费用只挂商品，不再按轮次归属
    final expenses = await db.select(db.expenses).get();
    expect(expenses, hasLength(2));
    expect(expenses.every((e) => e.cycleId == null), isTrue);
  });

  test('在库整备费进底价，不挂在历史轮上', () async {
    final id = await repo.save(draft(), const []);
    await repo.markSold(id, sellPriceCents: 900000);
    await repo.markCompleted(id);
    await repo.markReturned(id, refundCents: 900000);
    await repo.backToStock(id);

    await repo.save(draft(id: id), [
      ExpenseDraft(
        kind: ExpenseKind.repair,
        side: ExpenseSide.buy,
        amountCents: 8000,
      ),
    ]);

    final expenses = await db.select(db.expenses).get();
    expect(expenses.single.cycleId, isNull);
  });

  test('跨月退货按退货日期归集，在途不受区间影响', () async {
    final now = DateTime(2026, 1, 1);
    // 已退货商品：11 月卖出，12 月 5 日退货
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'r',
        title: '退货机',
        buyPriceCents: 400000,
        sellPriceCents: const Value(450000),
        sellDate: Value(DateTime(2026, 11, 1)),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
        status: const Value(ItemStatus.returned),
        refundCents: const Value(450000),
        refundReceived: const Value(true),
        returnedAt: Value(DateTime(2026, 12, 5)),
      ),
    );
    await db.into(db.saleCycles).insert(
      SaleCyclesCompanion.insert(
        id: 'c1',
        itemId: 'r',
        seq: 1,
        status: const Value(CycleStatus.returned),
        sellPriceCents: const Value(450000),
        sellDate: Value(DateTime(2026, 11, 1)),
        refundCents: const Value(450000),
        wasReceived: const Value(true),
        closedAt: Value(DateTime(2026, 12, 5)),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    // 已到账商品：11 月 15 日卖出
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'd',
        title: '到账机',
        buyPriceCents: 400000,
        sellPriceCents: const Value(450000),
        sellDate: Value(DateTime(2026, 11, 15)),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
        status: const Value(ItemStatus.completed),
      ),
    );
    await db.into(db.saleCycles).insert(
      SaleCyclesCompanion.insert(
        id: 'c2',
        itemId: 'd',
        seq: 1,
        status: const Value(CycleStatus.completed),
        sellPriceCents: const Value(450000),
        sellDate: Value(DateTime(2026, 11, 15)),
        closedAt: Value(DateTime(2026, 11, 15)),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );

    final dao = ItemDao(db);
    final nov = ProfitCalculator.aggregate(
      await dao.allProfitLines(
        dateField: DateField.sell,
        range: DateRange(
          from: DateTime(2026, 11, 1),
          to: DateTime(2026, 12, 1),
        ),
      ),
    );
    final dec = ProfitCalculator.aggregate(
      await dao.allProfitLines(
        dateField: DateField.sell,
        range: DateRange(
          from: DateTime(2026, 12, 1),
          to: DateTime(2027, 1, 1),
        ),
      ),
    );

    // 11 月：只算那笔到账成交；退货 12 月才发生
    expect(nov.summary.settledProfitCents, 50000);
    expect(nov.summary.returnCount, 0);
    expect(
      nov.summary.capitalOccupiedCents,
      400000,
      reason: '已退货待处理的底价必须在在途里，不受区间影响',
    );

    // 12 月：只算退货轮；11 月的成交不重复进
    expect(dec.summary.returnCount, 1);
    expect(dec.summary.returnProfitCents, 0);
    expect(dec.summary.settledProfitCents, 0);
  });

  test('商品级：退货出退货+资产行，成交出行', () async {
    final now = DateTime(2026, 5, 1);
    // A：已退货商品。退款只记商品，退货行算净退款，成本在资产行。
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'a',
        title: '退货机',
        buyPriceCents: 100000,
        sellPriceCents: const Value(120000),
        sellDate: Value(DateTime(2026, 4, 1)),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
        status: const Value(ItemStatus.returned),
        refundCents: const Value(120000),
        refundReceived: const Value(true),
        returnedAt: Value(DateTime(2026, 5, 1)),
      ),
    );
    await db.into(db.expenses).insert(
      ExpensesCompanion.insert(
        id: 'a-e1',
        itemId: 'a',
        kind: ExpenseKind.shipping,
        side: ExpenseSide.sell,
        amountCents: 100,
        cycleId: const Value('a1'),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );

    // B：已到账商品。
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'b',
        title: '成交机',
        buyPriceCents: 100000,
        sellPriceCents: const Value(120000),
        sellDate: Value(DateTime(2026, 4, 2)),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
        status: const Value(ItemStatus.completed),
      ),
    );

    final lines = await ItemDao(db).allProfitLines();
    final aLines = lines.where((l) => l.itemId == 'a').toList();
    final aReturns = aLines
        .where((l) => l.kind == ProfitKind.returnCycle)
        .toList();
    expect(aReturns, hasLength(1), reason: '一件已退货商品只出一条退货行');
    expect(aReturns.single.profitCents, 0);
    expect(aLines.where((l) => l.kind == ProfitKind.sale), isEmpty);
    final aAssets = aLines.where((l) => l.kind == ProfitKind.asset).toList();
    expect(aAssets, hasLength(1));
    expect(aAssets.single.capitalOccupiedCents, 100100);
    expect(aLines.fold<int>(0, (s, l) => s + (l.profitCents ?? 0)), 0);

    final bLines = lines.where((l) => l.itemId == 'b').toList();
    expect(bLines, hasLength(1), reason: '成交商品必须出成交行');
    expect(bLines.single.kind, ProfitKind.sale);
    expect(bLines.single.profitCents, 20000);
  });
}
