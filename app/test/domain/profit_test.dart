import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/profit.dart';

ProfitLine line({
  String id = 'i',
  ItemStatus status = ItemStatus.completed,
  ProfitKind? kind,
  int buy = 0,
  int expense = 0,
  int displayExpense = 0,
  int after = 0,
  int? sell,
  int refund = 0,
  bool received = false,
  int tradeIn = 0,
  int seq = 1,
  DateTime? date,
}) => ProfitLine(
  itemId: id,
  status: status,
  buyPriceCents: buy,
  expenseCents: expense,
  displayExpenseCents: displayExpense,
  afterSaleCents: after,
  sellPriceCents: sell,
  refundCents: refund,
  refundReceived: received,
  tradeInCents: tradeIn,
  kind: kind,
  seq: seq,
  date: date,
);

void main() {
  group('单行口径', () {
    test('卖出轮：卖价 − 买入 − 费用 − 售后', () {
      final l = line(buy: 100000, expense: 5000, sell: 150000, after: 2000);
      expect(l.profitCents, 43000);
      expect(l.totalCostCents, 107000);
    });

    test('卖出价为 null 按 0 计，全额亏损', () {
      final l = line(buy: 50000, expense: 1000);
      expect(l.profitCents, -51000);
    });

    test('退货轮：净现金 − 售后；费用进手机成本', () {
      final l = line(
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sell: 450000,
        refund: 400000,
        received: true,
        displayExpense: 5000,
      );
      // 净留存 50000；本轮费用 5000 已计入手机成本，不从退货轮再扣。
      expect(l.profitCents, 50000);
      expect(l.displayExpenseCents, 5000);
      expect(l.totalCostCents, 0);
      expect(l.capitalOccupiedCents, 0);
    });

    test('未到账退货退款为 0：退货轮 0，费用进成本', () {
      final l = line(
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sell: 450000,
        refund: 0,
        received: false,
        displayExpense: 14644,
      );
      expect(l.profitCents, 0);
      expect(l.displayExpenseCents, 14644);
    });

    test('报废轮：−底价 − 本轮费用', () {
      final l = line(status: ItemStatus.scrapped, buy: 20000, expense: 800);
      expect(l.profitCents, -20800);
    });

    test('取消成交：损益 0，费用进成本', () {
      final l = line(
        status: ItemStatus.inStock,
        kind: ProfitKind.cancelled,
        buy: 999999,
        displayExpense: 1500,
      );
      expect(l.profitCents, 0);
      expect(l.displayExpenseCents, 1500);
      expect(l.capitalOccupiedCents, 0);
    });

    test('资产行：没有利润，只有底价占用', () {
      for (final s in [
        ItemStatus.inStock,
        ItemStatus.listed,
        ItemStatus.returned,
      ]) {
        final l = line(
          status: s,
          kind: ProfitKind.asset,
          buy: 60000,
          expense: 1200,
        );
        expect(l.profitCents, isNull);
        expect(l.capitalOccupiedCents, 61200);
        expect(l.isClosed, isFalse);
      }
    });

    test('毛利率', () {
      final l = line(buy: 100000, sell: 150000);
      expect(l.marginRate, closeTo(0.5, 1e-9));
    });

    test('成本为 0 时毛利率为 null，不除零', () {
      final l = line(buy: 0, sell: 1000);
      expect(l.marginRate, isNull);
      expect(l.profitCents, 1000);
    });

    test('置换抵扣只留痕，不进利润', () {
      final l = line(buy: 100000, sell: 150000, tradeIn: 60000);
      expect(l.profitCents, 50000);
      expect(l.isTradeIn, isTrue);
    });
  });

  group('汇总', () {
    test('四栏相加等于总利润', () {
      final agg = ProfitCalculator.aggregate([
        line(id: '1', status: ItemStatus.completed, buy: 1000, sell: 1500),
        line(id: '2', status: ItemStatus.sold, buy: 2000, sell: 1800),
        // 买家退货：卖出过 100、退回 100，本轮费用进手机成本（不进退货轮）。
        line(
          id: '3',
          status: ItemStatus.returned,
          kind: ProfitKind.returnCycle,
          sell: 100,
          refund: 100,
          received: true,
          displayExpense: 100,
        ),
        line(id: '4', status: ItemStatus.scrapped, buy: 500),
        line(id: '5', status: ItemStatus.inStock, buy: 8000),
      ]);

      expect(agg.summary.settledProfitCents, 500);
      expect(agg.summary.unsettledProfitCents, -200);
      expect(agg.summary.returnProfitCents, 0);
      expect(agg.summary.scrappedProfitCents, -500);
      expect(agg.summary.totalProfitCents, -200);
      expect(agg.summary.capitalOccupiedCents, 8000);
      expect(agg.summary.activeCount, 1);
      expect(agg.summary.completedCount, 1);
      expect(agg.summary.receivableCount, 1);
      expect(agg.summary.returnCount, 1);
    });

    test('了结亏损只收负数，不吞正数', () {
      final agg = ProfitCalculator.aggregate([
        line(
          id: '1',
          status: ItemStatus.returned,
          kind: ProfitKind.returnCycle,
          sell: 4500,
          refund: 4000,
          received: true,
        ), // +500，不该进了结亏损
        line(id: '2', status: ItemStatus.sold, buy: 2000, sell: 1800), // -200
        line(id: '3', status: ItemStatus.scrapped, buy: 500), // -500
      ]);

      expect(agg.summary.closedLossCents, -700);
      expect(agg.summary.lossCount, 2);
      expect(agg.summary.returnProfitCents, 500);
      expect(agg.summary.totalProfitCents, -200);
    });

    test('总利润 = 净回款 − 买入 − 费用 − 售后', () {
      final agg = ProfitCalculator.aggregate([
        line(
          id: '1',
          status: ItemStatus.completed,
          buy: 1000,
          expense: 50,
          after: 20,
          sell: 1500,
        ),
        line(
          id: '2',
          status: ItemStatus.returned,
          kind: ProfitKind.returnCycle,
          sell: 4500,
          refund: 4000,
          received: true,
          expense: 30,
        ),
        line(id: '3', status: ItemStatus.scrapped, buy: 800, expense: 10),
      ]);

      expect(agg.reconciles, isTrue);
      expect(
        agg.summary.totalProfitCents,
        agg.sellProceedsCents -
            agg.closedBuyCostCents -
            agg.closedExpenseCents -
            agg.closedAfterSaleCents,
      );
      expect(agg.summary.totalProfitCents, 120);
    });

    test('已实现利润率带负数，不假设每笔都赚', () {
      final agg = ProfitCalculator.aggregate([
        line(id: '1', status: ItemStatus.completed, buy: 1000, sell: 1400),
        line(id: '2', status: ItemStatus.completed, buy: 1000, sell: 800),
      ]);

      expect(agg.summary.realizedProfitCents, 200);
      expect(agg.realizedCostCents, 2000);
      expect(
        agg.summary.realizedMarginRate(agg.realizedCostCents),
        closeTo(0.1, 1e-9),
      );
      expect(agg.summary.averageRealizedCents, 100);
    });

    test('merge 会累加退货轮与资产', () {
      final a = ProfitCalculator.aggregate([
        line(id: '1', status: ItemStatus.completed, buy: 1000, sell: 1500),
      ]);
      final b = ProfitCalculator.aggregate([
        line(
          id: '2',
          status: ItemStatus.returned,
          kind: ProfitKind.returnCycle,
          sell: 100,
          refund: 100,
          received: true,
          displayExpense: 100,
        ),
        line(id: '3', status: ItemStatus.inStock, buy: 5000),
      ]);
      final m = a.summary.merge(b.summary);

      expect(m.totalProfitCents, 500);
      expect(m.returnCount, 1);
      expect(m.returnProfitCents, 0);
      expect(m.capitalOccupiedCents, 5000);
    });

    test('空集合不崩，平均为 null', () {
      final agg = ProfitCalculator.aggregate(const []);
      expect(agg.summary.totalProfitCents, 0);
      expect(agg.summary.averageRealizedCents, isNull);
      expect(agg.summary.realizedMarginRate(0), isNull);
    });
  });
}
