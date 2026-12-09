import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/profit.dart';

/// 账本里「手机类」的四个金额必须能互相核对：
/// 总利润 = 净回款 − 买入 − 费用 − 售后。
void main() {
  _refundTests();

  test('毛利等于已收货款减成本减杂费', () {
    final agg = ProfitCalculator.aggregate(const [
      // 已到账：1000 买、50 运费、1200 卖 → 赚 150
      ProfitLine(
        itemId: 'a',
        status: ItemStatus.completed,
        buyPriceCents: 100000,
        expenseCents: 5000,
        sellPriceCents: 120000,
      ),
      // 已卖出：800 买、20 杂费、900 卖 → 赚 80
      ProfitLine(
        itemId: 'b',
        status: ItemStatus.sold,
        buyPriceCents: 80000,
        expenseCents: 2000,
        sellPriceCents: 90000,
      ),
      // 在库：600 买、10 杂费 → 只算占用
      ProfitLine(
        itemId: 'c',
        status: ItemStatus.inStock,
        buyPriceCents: 60000,
        expenseCents: 1000,
      ),
    ]);

    expect(agg.sellProceedsCents, 210000);
    expect(agg.closedBuyCostCents, 180000);
    expect(agg.closedExpenseCents, 7000);
    expect(agg.summary.totalProfitCents, 23000);
    expect(
      agg.summary.totalProfitCents,
      agg.sellProceedsCents - agg.closedBuyCostCents - agg.closedExpenseCents,
    );
  });

  test('在库商品的成本与杂费不进已售口径', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'stock',
        status: ItemStatus.listed,
        buyPriceCents: 300000,
        expenseCents: 4000,
      ),
    ]);

    expect(agg.sellProceedsCents, 0);
    expect(agg.closedBuyCostCents, 0);
    expect(agg.closedExpenseCents, 0);
    expect(agg.summary.capitalOccupiedCents, 304000);
  });

  test('待收栏：已卖出未到账的货款、成本、杂费、毛利各自可核对', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'sold',
        status: ItemStatus.sold,
        buyPriceCents: 400000,
        expenseCents: 5000,
        sellPriceCents: 450000,
      ),
      ProfitLine(
        itemId: 'done',
        status: ItemStatus.completed,
        buyPriceCents: 100000,
        expenseCents: 0,
        sellPriceCents: 120000,
      ),
    ]);

    expect(agg.pendingProceedsCents, 450000);
    expect(agg.pendingBuyCostCents, 400000);
    expect(agg.pendingExpenseCents, 5000);
    expect(agg.pendingProfitCents, 45000);
    expect(agg.receivedProceedsCents, 120000);
    expect(agg.receivedBuyCostCents, 100000);
    expect(agg.receivedExpenseCents, 0);
    expect(agg.receivedProfitCents, 20000);
  });

  test('退货轮不扣费用，手机成本在在途；账本仍平', () {
    final agg = ProfitCalculator.aggregate(const [
      // 退货轮：卖 4500、退 4000 → +500；费用 30 已进手机成本
      ProfitLine(
        itemId: 'ret',
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sellPriceCents: 450000,
        refundCents: 400000,
        refundReceived: true,
        displayExpenseCents: 3000,
      ),
      // 同一件机器的手机成本：买入 5000 + 退货轮费用 30 + 底价费用 10
      ProfitLine(
        itemId: 'ret',
        status: ItemStatus.returned,
        kind: ProfitKind.asset,
        buyPriceCents: 500000,
        expenseCents: 4000,
      ),
      ProfitLine(
        itemId: 'scr',
        status: ItemStatus.scrapped,
        buyPriceCents: 20000,
      ),
      ProfitLine(
        itemId: 'ok',
        status: ItemStatus.completed,
        buyPriceCents: 10000,
        expenseCents: 1000,
        sellPriceCents: 15000,
      ),
    ]);

    expect(agg.summary.returnProfitCents, 50000);
    expect(agg.summary.scrappedProfitCents, -20000);
    expect(agg.summary.capitalOccupiedCents, 504000);
    expect(agg.summary.totalProfitCents, 34000);
    expect(agg.reconciles, isTrue);
  });

  test('售后从毛利里扣，账本仍平', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'ok',
        status: ItemStatus.completed,
        buyPriceCents: 400000,
        expenseCents: 5000,
        sellPriceCents: 450000,
        afterSaleCents: 20000,
      ),
    ]);

    expect(agg.summary.totalProfitCents, 25000);
    expect(agg.receivedProfitCents, 25000);
    expect(agg.afterSaleTotalCents, 20000);
    expect(agg.afterSaleCount, 1);
    expect(agg.afterSaleInPnlCents, 20000);
    expect(agg.reconciles, isTrue);
  });
}

void _refundTests() {
  test('全额退款：退货轮 0，手机成本留在在途', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'r',
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sellPriceCents: 450000,
        refundCents: 450000,
        refundReceived: true,
        displayExpenseCents: 5000,
      ),
      ProfitLine(
        itemId: 'r',
        status: ItemStatus.returned,
        kind: ProfitKind.asset,
        buyPriceCents: 400000,
        expenseCents: 5000,
      ),
    ]);

    expect(agg.returnProfitCents, 0);
    expect(agg.summary.totalProfitCents, 0);
    expect(agg.returnExpenseCents, 5000);
    expect(agg.refundTotalCents, 450000);
    expect(agg.returnCount, 1);
    expect(agg.summary.capitalOccupiedCents, 405000);
  });

  test('部分退款：保留的差价就是退货轮利润', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'r',
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sellPriceCents: 450000,
        refundCents: 400000,
        refundReceived: true,
        displayExpenseCents: 5000,
      ),
    ]);

    // 450000 − 400000 = 50000；费用 5000 在手机成本里
    expect(agg.returnProfitCents, 50000);
    expect(agg.summary.totalProfitCents, 50000);
  });

  test('未到账退货：退款 0，退货轮 0', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'r',
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sellPriceCents: 450000,
        refundCents: 0,
        refundReceived: false,
        displayExpenseCents: 5000,
      ),
    ]);

    expect(agg.returnProfitCents, 0);
    expect(agg.refundTotalCents, 0);
  });

  test('两轮卖出：手机成本累计，最终一次结算', () {
    final agg = ProfitCalculator.aggregate(const [
      // 第 1 轮：卖 9000、全退、费用 146.44 → 退货轮 0
      ProfitLine(
        itemId: 'r',
        status: ItemStatus.returned,
        kind: ProfitKind.returnCycle,
        sellPriceCents: 900000,
        refundCents: 900000,
        refundReceived: true,
        displayExpenseCents: 14644,
      ),
      // 第 2 轮：卖 8000、费用 100、手机成本 6776+146.44+100 → 977.56
      ProfitLine(
        itemId: 'r',
        status: ItemStatus.completed,
        buyPriceCents: 677600,
        expenseCents: 24644,
        sellPriceCents: 800000,
      ),
    ]);

    expect(agg.returnProfitCents, 0);
    expect(agg.summary.settledProfitCents, 97756);
    expect(agg.summary.totalProfitCents, 97756);
    expect(agg.closedBuyCostCents, 677600, reason: '买入价只出现一次');
    expect(agg.closedExpenseCents, 24644, reason: '两轮费用都进手机成本');
    expect(agg.reconciles, isTrue);
  });

  test('取消成交：损益 0，费用进成本，底价回在途', () {
    final agg = ProfitCalculator.aggregate(const [
      ProfitLine(
        itemId: 'c',
        status: ItemStatus.inStock,
        kind: ProfitKind.cancelled,
        displayExpenseCents: 1200,
      ),
      ProfitLine(
        itemId: 'c',
        status: ItemStatus.inStock,
        kind: ProfitKind.asset,
        buyPriceCents: 500000,
        expenseCents: 1200,
      ),
    ]);

    expect(agg.summary.cancelledProfitCents, 0);
    expect(agg.summary.totalProfitCents, 0);
    expect(agg.summary.capitalOccupiedCents, 501200);
  });
}
