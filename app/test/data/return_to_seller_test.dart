import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/dao/staff_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';
import 'package:ggjb/domain/profit.dart';

/// seam: 风险库 = 要退掉的机器 —— 退货给卖家、亏损进了结亏损。
void main() {
  late AppDatabase db;
  late ItemRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = ItemRepository(
      db: db,
      itemDao: ItemDao(db),
      attachmentDao: AttachmentDao(db),
      deviceId: 'dev-test',
    );
    final staff = StaffDao(db);
    for (final name in const ['明', '慈', '浩']) {
      final row = (await staff.all()).firstWhere((s) => s.name == name);
      await staff.setPin(row.id, '0427');
    }
  });

  tearDown(() async {
    await db.close();
  });

  Map<String, InspectionResult> allPass() => {
    for (final step in inspectionSteps) step.key: InspectionResult.pass,
  };

  Future<Item> row(String id) async =>
      (await (db.select(db.items)..where((t) => t.id.equals(id))).getSingle());

  Future<String> riskItem({int expenseCents = 5000}) async {
    return repo.save(
      ItemDraft(
        title: '风险机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
        stockBucket: StockBucket.risk,
      ),
      [
        ExpenseDraft(
          kind: ExpenseKind.shipping,
          side: ExpenseSide.buy,
          amountCents: expenseCents,
        ),
      ],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
  }

  test('风险库商品退货给卖家：状态已退货、退款落库', () async {
    final id = await riskItem();
    await repo.markReturnedToSeller(
      id,
      refundCents: 90000,
      note: '卖家同意退',
    );

    final item = await row(id);
    expect(item.status, ItemStatus.returnedToSeller);
    expect(item.refundCents, 90000);
    expect(item.refundReceived, isTrue, reason: '退款默认已到账，不再问用户');
    expect(item.returnNote, '卖家同意退');
    expect(item.sellPriceCents, isNull, reason: '从没卖出过');
    expect(item.returnedAt, isNotNull);
  });

  test('亏损 = (买入 − 退款) + 费用，并计入了结亏损', () async {
    final id = await riskItem(expenseCents: 5000);
    await repo.markReturnedToSeller(id, refundCents: 90000);

    final detail = await repo.load(id);
    final line = detail!.toProfitLine();
    // (100000 - 90000) + 5000 = -15000
    expect(line.profitCents, -15000);

    final aggregate = ProfitCalculator.aggregate([line]);
    expect(aggregate.summary.closedLossCents, -15000);
    expect(aggregate.summary.lossCount, 1);
    expect(aggregate.summary.totalProfitCents, -15000);
  });

  test('退款等于买入价：只亏运费，不把退款算成亏损', () async {
    final id = await riskItem(expenseCents: 5000);
    await repo.markReturnedToSeller(id, refundCents: 100000);

    final detail = await repo.load(id);
    final line = detail!.toProfitLine();
    expect(line.profitCents, -5000, reason: '1000 − 1000 只剩 50 运费');

    final aggregate = ProfitCalculator.aggregate([line]);
    expect(aggregate.summary.closedLossCents, -5000);
    expect(aggregate.summary.lossCount, 1);
  });

  test('退款等于买入价且没有费用：损益 0，不算亏损单', () async {
    final id = await riskItem(expenseCents: 0);
    await repo.markReturnedToSeller(id, refundCents: 100000);

    final detail = await repo.load(id);
    final line = detail!.toProfitLine();
    expect(line.profitCents, 0);

    final aggregate = ProfitCalculator.aggregate([line]);
    expect(aggregate.summary.closedLossCents, 0);
    expect(aggregate.summary.lossCount, 0);
    expect(aggregate.summary.purchaseReturnCount, 1);
  });

  test('正常库商品不能退货给卖家', () async {
    final id = await repo.save(
      ItemDraft(
        title: '正常机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    await expectLater(
      repo.markReturnedToSeller(id, refundCents: 90000),
      throwsA(isA<IntakeException>()),
    );
  });

  test('退款金额不能超过买入价', () async {
    final id = await riskItem();
    await expectLater(
      repo.markReturnedToSeller(id, refundCents: 120000),
      throwsA(isA<IntakeException>()),
    );
    expect((await row(id)).status, ItemStatus.inStock);
  });

  test('风险库商品不能上架或卖出，只能退货', () async {
    final id = await riskItem();
    await expectLater(
      repo.markListed(id),
      throwsA(isA<IntakeException>()),
    );
    await expectLater(
      repo.markSold(id, sellPriceCents: 120000),
      throwsA(isA<IntakeException>()),
    );
    await repo.markReturnedToSeller(id, refundCents: 90000);
    expect((await row(id)).status, ItemStatus.returnedToSeller);
  });

  test('已退卖家商品补录一审：状态不倒退', () async {
    final id = await riskItem();
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
      stockBucket: StockBucket.risk,
    );
    await repo.markReturnedToSeller(
      id,
      refundCents: 90000,
    );
    expect((await row(id)).status, ItemStatus.returnedToSeller);

    await repo.submitFirstReview(
      id,
      inspection: InspectionDraft(
        results: allPass()..['touch'] = InspectionResult.fail,
      ),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await row(id);
    expect(item.status, ItemStatus.returnedToSeller, reason: '历史交易不倒退');
    expect(item.intakeStage, IntakeStage.stocked);
  });
}
