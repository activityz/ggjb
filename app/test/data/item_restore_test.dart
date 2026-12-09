import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/enums.dart';

/// seam: ItemRepository.restoreItem —— Excel 导入的写入口。
///
/// 与 save 的差别是这一层的契约：轮次以表为准（不按商品状态反推），
/// 费用 / 售后全量替换，旧行走墓碑而不是物理删除。
void main() {
  late AppDatabase db;
  late ItemRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = ItemRepository(
      db: db,
      itemDao: ItemDao(db),
      attachmentDao: AttachmentDao(db),
      deviceId: 'dev-test',
    );
  });

  tearDown(() async => db.close());

  test('restoreItem 只恢复商品 / 费用 / 售后，不写轮次', () async {
    final id = await repo.save(
      const ItemDraft(
        title: '17pro',
        status: ItemStatus.inStock,
        buyPriceCents: 677600,
      ),
      const [],
    );

    await repo.restoreItem(
      ItemDraft(
        id: id,
        title: '17pro',
        status: ItemStatus.completed,
        buyPriceCents: 677600,
        sellPriceCents: 500000,
        sellDate: DateTime(2026, 12, 10),
      ),
      cycles: [
        CycleDraft(
          id: 'c1',
          seq: 1,
          status: CycleStatus.completed,
          sellPriceCents: 450000,
          sellDate: DateTime(2026, 11, 1),
          closedAt: DateTime(2026, 11, 1),
        ),
        // 最新一轮是退货：_ensureCycleId 遇到「商品已到账 + 最新轮退货」
        // 会补出第 3 轮，restoreItem 不能这么干。
        CycleDraft(
          id: 'c2',
          seq: 2,
          status: CycleStatus.returned,
          sellPriceCents: 500000,
          sellDate: DateTime(2026, 12, 10),
          refundCents: 500000,
          wasReceived: true,
          closedAt: DateTime(2026, 12, 20),
          note: '全退',
        ),
      ],
      expenses: const [],
      afterSales: const [],
    );

    final cycles = await db.select(db.saleCycles).get();
    expect(cycles, isEmpty, reason: 'v10 不再写轮次');

    final item = await (db.select(
      db.items,
    )..where((t) => t.id.equals(id))).getSingle();
    expect(item.status, ItemStatus.completed);
  });

  test('restoreItem 给不在表里的旧费用 / 售后打墓碑', () async {
    final id = await repo.save(
      const ItemDraft(
        title: '旧机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
    );
    final at = DateTime(2026, 1, 1, 12);
    await db.into(db.expenses).insert(
      ExpensesCompanion.insert(
        id: 'e1',
        itemId: id,
        kind: ExpenseKind.sellFee,
        side: ExpenseSide.sell,
        amountCents: 1000,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev-test',
      ),
    );
    await db.into(db.expenses).insert(
      ExpensesCompanion.insert(
        id: 'e2',
        itemId: id,
        kind: ExpenseKind.shipping,
        side: ExpenseSide.buy,
        amountCents: 500,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev-test',
      ),
    );
    await db.into(db.afterSales).insert(
      AfterSalesCompanion.insert(
        id: 'a1',
        itemId: id,
        kind: '维修',
        amountCents: 2000,
        happenedAt: DateTime(2026, 1, 2),
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev-test',
      ),
    );
    await db.into(db.afterSales).insert(
      AfterSalesCompanion.insert(
        id: 'a2',
        itemId: id,
        kind: '赠送',
        amountCents: 300,
        happenedAt: DateTime(2026, 1, 3),
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev-test',
      ),
    );

    await repo.restoreItem(
      ItemDraft(
        id: id,
        title: '旧机',
        status: ItemStatus.completed,
        buyPriceCents: 100000,
        sellPriceCents: 120000,
        sellDate: DateTime(2026, 2, 1),
      ),
      cycles: [
        CycleDraft(
          id: 'c1',
          seq: 1,
          status: CycleStatus.completed,
          sellPriceCents: 120000,
          sellDate: DateTime(2026, 2, 1),
          closedAt: DateTime(2026, 2, 1),
        ),
      ],
      expenses: [
        const ExpenseDraft(
          id: 'e1',
          kind: ExpenseKind.sellFee,
          side: ExpenseSide.sell,
          amountCents: 1200,
        ),
      ],
      afterSales: [
        AfterSaleDraft(
          id: 'a1',
          kind: '维修',
          amountCents: 2500,
          happenedAt: DateTime(2026, 1, 2),
        ),
      ],
    );

    final expenses = await db.select(db.expenses).get();
    final e1 = expenses.firstWhere((e) => e.id == 'e1');
    expect(e1.deletedAt, isNull);
    expect(e1.amountCents, 1200);
    expect(e1.cycleId, isNull, reason: 'v10 费用不再挂轮次');
    expect(
      expenses.firstWhere((e) => e.id == 'e2').deletedAt,
      isNotNull,
      reason: '不在表里的旧费用要打墓碑，不能物理删除',
    );

    final afterSales = await db.select(db.afterSales).get();
    final a1 = afterSales.firstWhere((a) => a.id == 'a1');
    expect(a1.deletedAt, isNull);
    expect(a1.amountCents, 2500);
    expect(a1.cycleId, isNull, reason: 'v10 售后不再挂轮次');
    expect(afterSales.firstWhere((a) => a.id == 'a2').deletedAt, isNotNull);
  });
}
