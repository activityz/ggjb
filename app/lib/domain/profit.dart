/// 利润口径的唯一实现。
///
/// **全项目只有这个文件可以决定「赚了多少钱」。** UI、DAO、导出模块都只能
/// 调用这里的函数，不得自己写 `sell - buy`。
///
/// 轮次口径（v9）：
/// - 一件商品每次成交 = 一轮。轮次行只有两种损益：
///   - 卖出轮（sold / completed / scrapped）：收入 − 商品底价 − 本轮费用 − 本轮售后
///   - 退货轮（returned）：净现金（原收款 − 退款）− 本轮费用 − 本轮售后
///   - 取消轮（cancelled）：0 − 本轮费用 − 本轮售后
/// - 商品底价（买入价 + 无轮次费用）只在该商品最终卖出/报废时扣一次；
///   退货/在库/在架时底价在「在途占用」，不进损益。
/// - 在途占用是资产，不是亏损。
/// - 总利润 = 已到账 + 待到账 + 退货轮 + 报废轮 + 取消轮（再减运营成本）。
/// - 「了结亏损」只统计负的轮次，是视角，不参与再次加总。
library;

import 'enums.dart';

/// 利润行的类型。
enum ProfitKind {
  /// 卖出 / 到账 / 报废轮：含商品底价。
  sale,

  /// 退货轮：只含本轮费用与售后，收入是净现金。
  returnCycle,

  /// 退卖家：从没卖出过，按「(买入 − 退款) + 费用 + 售后」结算，
  /// 退款恒按录入金额冲减（不看到账状态）。
  purchaseReturn,

  /// 取消成交：货回到在库，本轮费用算损失。
  cancelled,

  /// 在库 / 在架 / 已退货待处理：只有底价占用，没有损益。
  asset,
}

/// 单条轮次（或资产行）的利润明细。
class ProfitLine {
  const ProfitLine({
    required this.itemId,
    required this.status,
    this.buyPriceCents = 0,
    this.expenseCents = 0,
    this.afterSaleCents = 0,
    this.displayExpenseCents = 0,
    this.sellPriceCents,
    this.tradeInCents = 0,
    this.refundCents = 0,
    this.refundReceived = false,
    ProfitKind? kind,
    this.seq = 0,
    this.date,
  }) : _kind = kind;

  final String itemId;
  final ItemStatus status;

  /// 商品买入价（纯买入价，不含费用）。退货轮与取消轮为 0。
  final int buyPriceCents;

  /// 本条轮次的费用合计（含商品底价里的费用，当本条是卖出轮时）。
  final int expenseCents;

  /// 本条轮次的售后合计（含商品底价里的售后，当本条是卖出轮时）。
  final int afterSaleCents;

  /// 退货 / 取消轮的费用合计：只用于展示与手机成本，**不参与损益**。
  ///
  /// 费用已经累计进手机成本；退货轮再扣一次就等于同一笔钱扣两遍。
  final int displayExpenseCents;

  final int? sellPriceCents;

  /// 置换抵扣（分）。只做记录，不参与利润。
  ///
  /// 旧机的价值要等它作为新商品再卖出去时结算，否则同一笔钱会被算两次。
  final int tradeInCents;

  /// 这笔单是不是「以旧换新」：买家拿旧机折了价。
  bool get isTradeIn => tradeInCents > 0;

  /// 退货轮实际退出去的钱（分）。
  final int refundCents;

  /// 买家退货时，钱是否已经退给买家。
  ///
  /// **退卖家不看这个字段**：退款默认已到账，口径里恒按录入金额冲减。
  final bool refundReceived;

  /// 轮次序号；资产行为 0。
  final int seq;

  /// 归集日期：成交轮用卖出日，退货/报废/取消用结轮日；资产行为 null。
  final DateTime? date;

  final ProfitKind? _kind;

  ProfitKind get kind =>
      _kind ??
      switch (status) {
        ItemStatus.returned => ProfitKind.returnCycle,
        ItemStatus.returnedToSeller => ProfitKind.purchaseReturn,
        ItemStatus.inStock || ItemStatus.listed => ProfitKind.asset,
        _ => ProfitKind.sale,
      };

  /// 该条的总投入：买入 + 费用 + 售后。退货轮只有本轮费用。
  int get totalCostCents => buyPriceCents + expenseCents + afterSaleCents;

  /// 是否已了结（有损益）。
  bool get isClosed => kind != ProfitKind.asset;

  /// 在途资金占用；只有资产行有值。
  int get capitalOccupiedCents =>
      kind == ProfitKind.asset ? totalCostCents : 0;

  /// 单条轮次的利润。
  ///
  /// 返回 null 表示资产行（还在手上，谈利润没有意义）。
  int? get profitCents {
    switch (kind) {
      case ProfitKind.asset:
        return null;
      case ProfitKind.cancelled:
        return -afterSaleCents;
      case ProfitKind.returnCycle:
        return (refundReceived ? (sellPriceCents ?? 0) : 0) -
            refundCents -
            afterSaleCents;
      case ProfitKind.purchaseReturn:
        // 退给卖家：退款恒按录入金额冲减，(买入 − 退款) + 费用 + 售后。
        return refundCents - totalCostCents;
      case ProfitKind.sale:
        switch (status) {
          case ItemStatus.sold:
          case ItemStatus.completed:
            // 卖出价为空时按 0 处理：白送/赠出也要把亏损算出来。
            return (sellPriceCents ?? 0) - totalCostCents;
          case ItemStatus.scrapped:
            // 货没换成钱，底价 + 本轮费用全额计亏。
            return -totalCostCents;
          case ItemStatus.returned:
            return (refundReceived ? (sellPriceCents ?? 0) : 0) -
                refundCents -
                expenseCents -
                afterSaleCents;
          case ItemStatus.returnedToSeller:
            return refundCents - totalCostCents;
          case ItemStatus.inStock:
          case ItemStatus.listed:
            return null;
        }
    }
  }

  /// 利润率（利润 / 总投入）。总投入为 0 时返回 null，避免除零。
  double? get marginRate {
    final profit = profitCents;
    if (profit == null || totalCostCents == 0) return null;
    return profit / totalCostCents;
  }

  /// 这条行的「净现金」：卖出轮是卖价，退货轮是原收款 − 退款，
  /// 报废/取消/资产为 0。
  int get netCashCents {
    switch (kind) {
      case ProfitKind.returnCycle:
        return (refundReceived ? (sellPriceCents ?? 0) : 0) - refundCents;
      case ProfitKind.purchaseReturn:
        // 退卖家：拿回的是退款，不算「卖货回款」。
        return 0;
      case ProfitKind.sale:
        return sellPriceCents ?? 0;
      case ProfitKind.cancelled:
      case ProfitKind.asset:
        return 0;
    }
  }
}

/// 多条轮次的汇总。
class ProfitSummary {
  const ProfitSummary({
    required this.realizedProfitCents,
    required this.settledProfitCents,
    required this.unsettledProfitCents,
    required this.returnProfitCents,
    required this.purchaseReturnProfitCents,
    required this.scrappedProfitCents,
    required this.cancelledProfitCents,
    required this.tradeInTotalCents,
    required this.closedLossCents,
    required this.lossCount,
    required this.capitalOccupiedCents,
    required this.pendingReceivableCents,
    required this.soldCount,
    required this.completedCount,
    required this.receivableCount,
    required this.returnCount,
    required this.purchaseReturnCount,
    required this.scrappedCount,
    required this.cancelledCount,
    required this.activeCount,
  });

  static const ProfitSummary empty = ProfitSummary(
    realizedProfitCents: 0,
    settledProfitCents: 0,
    unsettledProfitCents: 0,
    returnProfitCents: 0,
    purchaseReturnProfitCents: 0,
    scrappedProfitCents: 0,
    cancelledProfitCents: 0,
    tradeInTotalCents: 0,
    closedLossCents: 0,
    lossCount: 0,
    capitalOccupiedCents: 0,
    pendingReceivableCents: 0,
    soldCount: 0,
    completedCount: 0,
    receivableCount: 0,
    returnCount: 0,
    purchaseReturnCount: 0,
    scrappedCount: 0,
    cancelledCount: 0,
    activeCount: 0,
  );

  /// 已实现利润 = 已到账 + 待到账（都允许负数）。
  final int realizedProfitCents;

  /// 已到账轮（completed）的损益合计，可正可负。
  final int settledProfitCents;

  /// 待到账轮（sold）的损益合计，可正可负。
  final int unsettledProfitCents;

  /// 退货轮损益合计（净现金 − 本轮费用 − 本轮售后），可正可负。
  final int returnProfitCents;

  /// 退卖家损益合计（退款 − 买入 − 费用 − 售后），恒 ≤ 0。
  final int purchaseReturnProfitCents;

  /// 报废轮损益合计，恒 ≤ 0。
  final int scrappedProfitCents;

  /// 取消成交轮损益合计，恒 ≤ 0。
  final int cancelledProfitCents;

  /// 置换抵扣合计（分）。只做记录，不进任何利润字段。
  final int tradeInTotalCents;

  /// 所有负利润行之和，恒 ≤ 0。**视角字段，不参与总利润加总。**
  final int closedLossCents;

  /// 所有亏钱的轮次数（视角卡「N 单亏钱」）。
  final int lossCount;

  /// 在库 + 已上架 + 已退货待处理的底价合计，恒 ≥ 0。
  final int capitalOccupiedCents;

  /// 待收货款：sold 轮卖价合计。
  final int pendingReceivableCents;

  /// 卖出轮总数（sold + completed）。
  final int soldCount;

  /// 已到账轮数。
  final int completedCount;

  /// 其中钱还没到的轮数。
  final int receivableCount;

  /// 退货轮数。
  final int returnCount;

  /// 退卖家轮数。
  final int purchaseReturnCount;

  /// 报废轮数。
  final int scrappedCount;

  /// 取消成交轮数。
  final int cancelledCount;

  /// 在库 + 已上架 + 已退货待处理的行数。
  final int activeCount;

  /// 总利润 = 已实现 + 退货轮 + 报废轮 + 取消轮。
  ///
  /// **不包含** [closedLossCents]：它只是把上面几栏里的负数再列一遍。
  int get totalProfitCents =>
      realizedProfitCents +
      returnProfitCents +
      purchaseReturnProfitCents +
      scrappedProfitCents +
      cancelledProfitCents;

  /// 旧名，等同 [totalProfitCents]。
  int get netProfitCents => totalProfitCents;

  /// 了结轮数（卖出轮 + 退货轮 + 报废轮 + 取消轮）。
  int get closedCount =>
      soldCount +
      returnCount +
      purchaseReturnCount +
      scrappedCount +
      cancelledCount;

  /// 退货 + 报废的轮数（兼容旧字段名）。
  int get lossClosedCount => returnCount + purchaseReturnCount + scrappedCount;

  /// 平均每笔已实现净额。
  int? get averageRealizedCents =>
      soldCount == 0 ? null : realizedProfitCents ~/ soldCount;

  /// 已实现利润率：已实现净额 / 已售成本。
  double? realizedMarginRate(int realizedCostCents) =>
      realizedCostCents == 0
      ? null
      : realizedProfitCents / realizedCostCents;

  ProfitSummary merge(ProfitSummary other) => ProfitSummary(
    realizedProfitCents:
        realizedProfitCents + other.realizedProfitCents,
    settledProfitCents: settledProfitCents + other.settledProfitCents,
    unsettledProfitCents: unsettledProfitCents + other.unsettledProfitCents,
    returnProfitCents: returnProfitCents + other.returnProfitCents,
    purchaseReturnProfitCents:
        purchaseReturnProfitCents + other.purchaseReturnProfitCents,
    scrappedProfitCents: scrappedProfitCents + other.scrappedProfitCents,
    cancelledProfitCents: cancelledProfitCents + other.cancelledProfitCents,
    tradeInTotalCents: tradeInTotalCents + other.tradeInTotalCents,
    closedLossCents: closedLossCents + other.closedLossCents,
    lossCount: lossCount + other.lossCount,
    capitalOccupiedCents:
        capitalOccupiedCents + other.capitalOccupiedCents,
    pendingReceivableCents:
        pendingReceivableCents + other.pendingReceivableCents,
    soldCount: soldCount + other.soldCount,
    completedCount: completedCount + other.completedCount,
    receivableCount: receivableCount + other.receivableCount,
    returnCount: returnCount + other.returnCount,
    purchaseReturnCount: purchaseReturnCount + other.purchaseReturnCount,
    scrappedCount: scrappedCount + other.scrappedCount,
    cancelledCount: cancelledCount + other.cancelledCount,
    activeCount: activeCount + other.activeCount,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProfitSummary &&
          realizedProfitCents == other.realizedProfitCents &&
          settledProfitCents == other.settledProfitCents &&
          unsettledProfitCents == other.unsettledProfitCents &&
      returnProfitCents == other.returnProfitCents &&
      purchaseReturnProfitCents == other.purchaseReturnProfitCents &&
      scrappedProfitCents == other.scrappedProfitCents &&
          cancelledProfitCents == other.cancelledProfitCents &&
          tradeInTotalCents == other.tradeInTotalCents &&
          closedLossCents == other.closedLossCents &&
          lossCount == other.lossCount &&
          capitalOccupiedCents == other.capitalOccupiedCents &&
          pendingReceivableCents == other.pendingReceivableCents &&
          soldCount == other.soldCount &&
          completedCount == other.completedCount &&
          receivableCount == other.receivableCount &&
      returnCount == other.returnCount &&
      purchaseReturnCount == other.purchaseReturnCount &&
      scrappedCount == other.scrappedCount &&
          cancelledCount == other.cancelledCount &&
          activeCount == other.activeCount;

  @override
  int get hashCode => Object.hash(
    realizedProfitCents,
    settledProfitCents,
    unsettledProfitCents,
    returnProfitCents,
    scrappedProfitCents,
    cancelledProfitCents,
    tradeInTotalCents,
    closedLossCents,
    lossCount,
    capitalOccupiedCents,
    pendingReceivableCents,
    soldCount,
    completedCount,
    receivableCount,
    returnCount,
    scrappedCount,
    cancelledCount,
    activeCount,
  );
}

/// [ProfitCalculator.aggregate] 的返回值：汇总 + 账本对账用的分项。
class ProfitAggregate {
  const ProfitAggregate({
    required this.summary,
    required this.realizedCostCents,
    this.operatingCostCents = 0,
    this.sellProceedsCents = 0,
    this.closedBuyCostCents = 0,
    this.closedExpenseCents = 0,
    this.closedAfterSaleCents = 0,
    this.receivedProceedsCents = 0,
    this.receivedBuyCostCents = 0,
    this.receivedExpenseCents = 0,
    this.receivedAfterSaleCents = 0,
    this.pendingProceedsCents = 0,
    this.pendingBuyCostCents = 0,
    this.pendingExpenseCents = 0,
    this.pendingAfterSaleCents = 0,
    this.refundTotalCents = 0,
    this.refundedProceedsCents = 0,
    this.returnCount = 0,
    this.returnProfitCents = 0,
    this.sellerReturnCount = 0,
    this.sellerReturnProfitCents = 0,
    this.sellerRefundCents = 0,
    this.sellerReturnExpenseCents = 0,
    this.returnExpenseCents = 0,
    this.afterSaleTotalCents = 0,
    this.afterSaleCount = 0,
    this.afterSaleInPnlCents = 0,
    this.afterSaleCapitalizedCents = 0,
  });

  final ProfitSummary summary;

  /// 卖出轮的总投入（底价 + 本轮费用 + 售后），利润率分母。
  final int realizedCostCents;

  /// 这段时间的运营成本，默认 0；不并入 [summary]。
  final int operatingCostCents;

  /// 净现金口径的回款：卖出轮卖价 + 退货轮净现金。
  final int sellProceedsCents;

  /// 已了结商品的**买入价**合计（不含费用）。
  final int closedBuyCostCents;

  /// 已了结商品的费用合计（含退货轮 / 取消轮的本轮费用）。
  final int closedExpenseCents;

  /// 已了结商品的售后合计。
  final int closedAfterSaleCents;

  final int receivedProceedsCents;
  final int receivedBuyCostCents;
  final int receivedExpenseCents;
  final int receivedAfterSaleCents;
  final int pendingProceedsCents;
  final int pendingBuyCostCents;
  final int pendingExpenseCents;
  final int pendingAfterSaleCents;

  /// 退款合计（分）。
  final int refundTotalCents;

  /// 已到账退货的原收款合计。
  final int refundedProceedsCents;

  /// 退货轮数。
  final int returnCount;

  /// 退货轮损益合计（= summary.returnProfitCents）。
  final int returnProfitCents;

  /// 退卖家轮数（与买家退货分开计数）。
  final int sellerReturnCount;

  /// 退卖家损益合计（= summary.purchaseReturnProfitCents）。
  final int sellerReturnProfitCents;

  /// 退卖家拿回来的退款合计。
  final int sellerRefundCents;

  /// 退卖家商品身上发生过的费用合计（买入侧运费 / 维修等）。
  final int sellerReturnExpenseCents;

  /// 退货轮的本轮费用合计。
  final int returnExpenseCents;

  /// 区间内售后现金支出合计（含在途整备）。
  final int afterSaleTotalCents;

  /// 有售后的行数。
  final int afterSaleCount;

  /// 其中已进轮次损益的部分。
  final int afterSaleInPnlCents;

  /// 其中还在在途（资产）的部分。
  final int afterSaleCapitalizedCents;

  /// 总利润再扣掉运营成本。
  int get netAfterOperatingCents =>
      summary.totalProfitCents - operatingCostCents;

  /// 已收口径的手机毛利：已收货款 − 已收成本 − 总杂费 − 售后。
  int get receivedProfitCents =>
      receivedProceedsCents -
      receivedBuyCostCents -
      receivedExpenseCents -
      receivedAfterSaleCents;

  /// 待到账毛利：待收货款 − 待收成本 − 待收杂费 − 售后。
  int get pendingProfitCents =>
      pendingProceedsCents -
      pendingBuyCostCents -
      pendingExpenseCents -
      pendingAfterSaleCents;

  /// 账本恒等式：总利润 = 净回款 − 买入 − 费用 − 售后。
  bool get reconciles =>
      summary.totalProfitCents ==
      sellProceedsCents -
          closedBuyCostCents -
          closedExpenseCents -
          closedAfterSaleCents;

  ProfitAggregate withOperatingCost(int cents) => ProfitAggregate(
    summary: summary,
    realizedCostCents: realizedCostCents,
    operatingCostCents: cents,
    sellProceedsCents: sellProceedsCents,
    closedBuyCostCents: closedBuyCostCents,
    closedExpenseCents: closedExpenseCents,
    closedAfterSaleCents: closedAfterSaleCents,
    receivedProceedsCents: receivedProceedsCents,
    receivedBuyCostCents: receivedBuyCostCents,
    receivedExpenseCents: receivedExpenseCents,
    receivedAfterSaleCents: receivedAfterSaleCents,
    pendingProceedsCents: pendingProceedsCents,
    pendingBuyCostCents: pendingBuyCostCents,
    pendingExpenseCents: pendingExpenseCents,
    pendingAfterSaleCents: pendingAfterSaleCents,
    refundTotalCents: refundTotalCents,
    refundedProceedsCents: refundedProceedsCents,
    returnCount: returnCount,
    returnProfitCents: returnProfitCents,
    sellerReturnCount: sellerReturnCount,
    sellerReturnProfitCents: sellerReturnProfitCents,
    sellerRefundCents: sellerRefundCents,
    sellerReturnExpenseCents: sellerReturnExpenseCents,
    returnExpenseCents: returnExpenseCents,
    afterSaleTotalCents: afterSaleTotalCents,
    afterSaleCount: afterSaleCount,
    afterSaleInPnlCents: afterSaleInPnlCents,
    afterSaleCapitalizedCents: afterSaleCapitalizedCents,
  );

  /// 用售后**记录**的区间合计覆盖三张售后显示字段。
  ///
  /// 聚合层是按轮次行汇总的，asset 行不受时间筛选；售后卡要与
  /// `AfterSalesPage` 按 `happenedAt` 的列表同口径，必须用这张查询覆盖。
  ProfitAggregate withAfterSaleCash({
    required int totalCents,
    required int count,
    required int inPnlCents,
    required int capitalizedCents,
  }) => ProfitAggregate(
    summary: summary,
    realizedCostCents: realizedCostCents,
    operatingCostCents: operatingCostCents,
    sellProceedsCents: sellProceedsCents,
    closedBuyCostCents: closedBuyCostCents,
    closedExpenseCents: closedExpenseCents,
    closedAfterSaleCents: closedAfterSaleCents,
    receivedProceedsCents: receivedProceedsCents,
    receivedBuyCostCents: receivedBuyCostCents,
    receivedExpenseCents: receivedExpenseCents,
    receivedAfterSaleCents: receivedAfterSaleCents,
    pendingProceedsCents: pendingProceedsCents,
    pendingBuyCostCents: pendingBuyCostCents,
    pendingExpenseCents: pendingExpenseCents,
    pendingAfterSaleCents: pendingAfterSaleCents,
    refundTotalCents: refundTotalCents,
    refundedProceedsCents: refundedProceedsCents,
    returnCount: returnCount,
    returnProfitCents: returnProfitCents,
    sellerReturnCount: sellerReturnCount,
    sellerReturnProfitCents: sellerReturnProfitCents,
    sellerRefundCents: sellerRefundCents,
    sellerReturnExpenseCents: sellerReturnExpenseCents,
    returnExpenseCents: returnExpenseCents,
    afterSaleTotalCents: totalCents,
    afterSaleCount: count,
    afterSaleInPnlCents: inPnlCents,
    afterSaleCapitalizedCents: capitalizedCents,
  );
}

/// 汇总器。纯函数，无 IO，可单测。
class ProfitCalculator {
  const ProfitCalculator._();

  static ProfitAggregate aggregate(Iterable<ProfitLine> lines) {
    var settled = 0;
    var unsettled = 0;
    var returnProfit = 0;
    var purchaseReturnProfit = 0;
    var scrapped = 0;
    var cancelled = 0;
    var loss = 0;
    var lossCount = 0;
    var occupied = 0;
    var activeCount = 0;
    var pendingReceivable = 0;
    var soldCount = 0;
    var completedCount = 0;
    var receivableCount = 0;
    var returnCount = 0;
    var purchaseReturnCount = 0;
    var sellerRefund = 0;
    var sellerExpense = 0;
    var scrappedCount = 0;
    var cancelledCount = 0;
    var realizedCost = 0;
    var tradeIn = 0;
    var sellProceeds = 0;
    var closedBuy = 0;
    var closedExpense = 0;
    var closedAfterSale = 0;
    var receivedProceeds = 0;
    var receivedBuy = 0;
    var receivedExpense = 0;
    var receivedAfterSale = 0;
    var pendingProceeds = 0;
    var pendingBuy = 0;
    var pendingExpense = 0;
    var pendingAfterSale = 0;
    var refundTotal = 0;
    var refundedProceeds = 0;
    var returnExpense = 0;
    var afterSaleTotal = 0;
    var afterSaleCount = 0;
    var afterSaleInPnl = 0;
    var afterSaleCapitalized = 0;

    for (final line in lines) {
      tradeIn += line.tradeInCents;
      afterSaleTotal += line.afterSaleCents;
      if (line.afterSaleCents > 0) afterSaleCount++;

      switch (line.kind) {
        case ProfitKind.asset:
          occupied += line.capitalOccupiedCents;
          activeCount++;
          afterSaleCapitalized += line.afterSaleCents;
          continue;
        case ProfitKind.returnCycle:
          final profit = line.profitCents ?? 0;
          returnProfit += profit;
          returnCount++;
          refundTotal += line.refundCents;
          if (line.refundReceived) {
            refundedProceeds += line.sellPriceCents ?? 0;
          }
          returnExpense += line.displayExpenseCents;
          closedAfterSale += line.afterSaleCents;
          afterSaleInPnl += line.afterSaleCents;
          sellProceeds += line.netCashCents;
          if (profit < 0) {
            loss += profit;
            lossCount++;
          }
          continue;
        case ProfitKind.purchaseReturn:
          // 退卖家：退款 − 买入 − 费用 − 售后（退款恒按录入金额）；负的进了结亏损。
          final profit = line.profitCents ?? 0;
          purchaseReturnProfit += profit;
          purchaseReturnCount++;
          sellerRefund += line.refundCents;
          sellerExpense += line.expenseCents;
          closedBuy += line.buyPriceCents;
          closedExpense += line.expenseCents;
          closedAfterSale += line.afterSaleCents;
          afterSaleInPnl += line.afterSaleCents;
          if (profit < 0) {
            loss += profit;
            lossCount++;
          }
          continue;
        case ProfitKind.cancelled:
          final profit = line.profitCents ?? 0;
          cancelled += profit;
          cancelledCount++;
          closedAfterSale += line.afterSaleCents;
          afterSaleInPnl += line.afterSaleCents;
          if (profit < 0) {
            loss += profit;
            lossCount++;
          }
          continue;
        case ProfitKind.sale:
          final profit = line.profitCents ?? 0;
          realizedCost += line.totalCostCents;
          sellProceeds += line.netCashCents;
          closedBuy += line.buyPriceCents;
          closedExpense += line.expenseCents;
          closedAfterSale += line.afterSaleCents;
          afterSaleInPnl += line.afterSaleCents;
          switch (line.status) {
            case ItemStatus.sold:
              unsettled += profit;
              pendingProceeds += line.sellPriceCents ?? 0;
              pendingBuy += line.buyPriceCents;
              pendingExpense += line.expenseCents;
              pendingAfterSale += line.afterSaleCents;
              pendingReceivable += line.sellPriceCents ?? 0;
              receivableCount++;
              soldCount++;
            case ItemStatus.completed:
              settled += profit;
              receivedProceeds += line.sellPriceCents ?? 0;
              receivedBuy += line.buyPriceCents;
              receivedExpense += line.expenseCents;
              receivedAfterSale += line.afterSaleCents;
              soldCount++;
              completedCount++;
            case ItemStatus.scrapped:
              scrapped += profit;
              scrappedCount++;
            case ItemStatus.returned:
              // 兜底：调用方没标 kind，但状态是退货。
              returnProfit += profit;
              returnCount++;
              refundTotal += line.refundCents;
              if (line.refundReceived) {
                refundedProceeds += line.sellPriceCents ?? 0;
              }
            case ItemStatus.returnedToSeller:
              purchaseReturnProfit += profit;
              purchaseReturnCount++;
              sellerRefund += line.refundCents;
              sellerExpense += line.expenseCents;
            case ItemStatus.inStock:
            case ItemStatus.listed:
              break;
          }
          if (profit < 0) {
            loss += profit;
            lossCount++;
          }
      }
    }

    return ProfitAggregate(
      summary: ProfitSummary(
        realizedProfitCents: settled + unsettled,
        settledProfitCents: settled,
        unsettledProfitCents: unsettled,
        returnProfitCents: returnProfit,
        purchaseReturnProfitCents: purchaseReturnProfit,
        scrappedProfitCents: scrapped,
        cancelledProfitCents: cancelled,
        tradeInTotalCents: tradeIn,
        closedLossCents: loss,
        lossCount: lossCount,
        capitalOccupiedCents: occupied,
        pendingReceivableCents: pendingReceivable,
        soldCount: soldCount,
        completedCount: completedCount,
        receivableCount: receivableCount,
        returnCount: returnCount,
        purchaseReturnCount: purchaseReturnCount,
        scrappedCount: scrappedCount,
        cancelledCount: cancelledCount,
        activeCount: activeCount,
      ),
      realizedCostCents: realizedCost,
      sellProceedsCents: sellProceeds,
      closedBuyCostCents: closedBuy,
      closedExpenseCents: closedExpense,
      closedAfterSaleCents: closedAfterSale,
      receivedProceedsCents: receivedProceeds,
      receivedBuyCostCents: receivedBuy,
      receivedExpenseCents: receivedExpense,
      receivedAfterSaleCents: receivedAfterSale,
      pendingProceedsCents: pendingProceeds,
      pendingBuyCostCents: pendingBuy,
      pendingExpenseCents: pendingExpense,
      pendingAfterSaleCents: pendingAfterSale,
      refundTotalCents: refundTotal,
      refundedProceedsCents: refundedProceeds,
      returnCount: returnCount,
      returnProfitCents: returnProfit,
      sellerReturnCount: purchaseReturnCount,
      sellerReturnProfitCents: purchaseReturnProfit,
      sellerRefundCents: sellerRefund,
      sellerReturnExpenseCents: sellerExpense,
      returnExpenseCents: returnExpense,
      afterSaleTotalCents: afterSaleTotal,
      afterSaleCount: afterSaleCount,
      afterSaleInPnlCents: afterSaleInPnl,
      afterSaleCapitalizedCents: afterSaleCapitalized,
    );
  }
}
