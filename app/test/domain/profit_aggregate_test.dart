import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/profit.dart';

/// seam: ProfitAggregate 的 `with*` 系列 —— 重建汇总对象时不许丢字段。
///
/// 看板走的是 `aggregate → withOperatingCost → withAfterSaleCash` 这条链，
/// 任何一步漏字段，卡片就会显示 0（「退卖家」卡就是这么变 0 的）。
void main() {
  const line = ProfitLine(
    itemId: 'r1',
    status: ItemStatus.returnedToSeller,
    buyPriceCents: 100000,
    expenseCents: 5000,
    refundCents: 90000,
    kind: ProfitKind.purchaseReturn,
  );

  test('with* 不许把退卖家字段清零', () {
    final base = ProfitCalculator.aggregate([line]);
    expect(base.sellerReturnCount, 1);
    expect(base.sellerReturnProfitCents, -15000);
    expect(base.sellerRefundCents, 90000);
    expect(base.sellerReturnExpenseCents, 5000);

    final withOperating = base.withOperatingCost(1234);
    expect(withOperating.operatingCostCents, 1234);
    expect(withOperating.sellerReturnCount, 1);
    expect(withOperating.sellerReturnProfitCents, -15000);
    expect(withOperating.sellerRefundCents, 90000);
    expect(withOperating.sellerReturnExpenseCents, 5000);

    final withAfterSale = withOperating.withAfterSaleCash(
      totalCents: 100,
      count: 1,
      inPnlCents: 100,
      capitalizedCents: 0,
    );
    expect(withAfterSale.afterSaleTotalCents, 100);
    expect(withAfterSale.sellerReturnCount, 1);
    expect(withAfterSale.sellerReturnProfitCents, -15000);
    expect(withAfterSale.sellerRefundCents, 90000);
    expect(withAfterSale.sellerReturnExpenseCents, 5000);
  });
}
