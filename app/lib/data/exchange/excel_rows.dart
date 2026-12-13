/// Excel 导入导出的表头与取值映射。
///
/// 这一层单独存在的理由：导入与导出必须共用同一份表头定义，
/// 否则改了一边忘了另一边，导出的文件自己都导不回来。
///
/// **定位列一律按表头名，不按列号。** 用户在 Excel 里插一列、删一列、
/// 换个顺序，列号就全错了，而表头名还是稳的。
library;

import '../../domain/enums.dart';

class ExcelSchema {
  ExcelSchema._();

  static const String sheetItems = '商品';
  static const String sheetExpenses = '费用明细';

  /// 成交轮次：一件商品每卖一次一条，历史成交全在这张表。
  static const String sheetCycles = '成交轮次';

  /// 售后成本：卖出之后的维修 / 赠送。
  static const String sheetAfterSales = '售后';

  // -------------------------------------------------------------------
  // 商品表头。顺序即导出顺序；导出的第一行就是这张表。
  // -------------------------------------------------------------------
  static const String id = 'id';
  static const String title = '名称';
  static const String category = '分类';
  static const String brand = '品牌';
  static const String model = '型号';
  static const String storage = '内存';
  static const String color = '颜色';
  static const String status = '状态';
  static const String buyPrice = '买入价';
  static const String buyDate = '买入日期';
  static const String sourcePlatform = '买入来源';
  static const String conditionBought = '买入成色';
  static const String sellPrice = '卖出价';
  static const String sellDate = '卖出日期';
  static const String sellPlatform = '卖出渠道';
  static const String conditionSold = '卖出成色';

  /// 电池健康百分比（0–100 整数）。
  static const String batteryHealth = '电池健康';

  /// 置换时的挂牌价（原始要价）。实收写「卖出价」。
  static const String listPrice = '挂牌价';

  /// 置换时买家旧机折的价。只记录，不进利润。
  static const String tradeIn = '旧机抵扣';

  /// 序列号文本。非必填，导出留空就是没有。
  static const String serial = '序列号';

  /// 商家保修（本店对买家承诺）开始日。
  static const String merchantWarrantyStart = '商家保修开始';

  /// 商家保修到期日。
  static const String merchantWarrantyEnd = '商家保修到期';

  /// 厂家保修状态（无保修 / 在保 / 已过保）。
  ///
  /// 表头带「厂家」两个字：同一张表里现在还有「商家保修开始 / 到期」，
  /// 不区分就分不清这一列是哪一套保修。库内列名仍是 `warranty_status`。
  static const String warrantyStatus = '厂家保修状态';

  /// 厂家保修开始日。只在「在保」时有意义。
  static const String warrantyStart = '厂家保修开始';

  /// 厂家保修到期日。只在「在保」时有意义。
  static const String warrantyEnd = '厂家保修到期';

  /// 旧表头 → 新表头。
  ///
  /// 上一版导出的文件里这三列叫旧名字，散在用户电脑上。升级一次就让它们
  /// 导不进来等于把历史数据锁死，所以导入时按这张表把旧名映射回新列；
  /// 导出只写新名。
  static const Map<String, String> legacyHeaderAliases = <String, String>{
    '保修状态': warrantyStatus,
    '保修开始': warrantyStart,
    '保修到期': warrantyEnd,
  };

  static const String expenseTotal = '费用合计';
  static const String totalCost = '总投入';

  /// 单笔利润。v4 起「毛利」改名「利润」（口径本来就一样，只是名字统一）。
  static const String profitAmount = '利润';
  static const String profitRate = '利润率';
  static const String note = '备注';
  static const String lotId = '批次号';

  // -------------------------------------------------------------------
  // v10 商品级退货退款（追加在商品表最后）
  // -------------------------------------------------------------------
  static const String refundCents = '退款金额';
  static const String refundReceived = '退款到账';
  static const String returnedAt = '退货日期';
  static const String returnNote = '退货备注';

  // -------------------------------------------------------------------
  // v11 入库（库归属 / 入库状态 / 两轮签名）：追加在商品表最后
  // -------------------------------------------------------------------
  /// 库归属（正常库 / 风险库）。
  static const String stockBucket = '库';

  /// 入库状态（待一审 / 待二审 / 已入库）。
  static const String intakeStage = '入库状态';

  /// 一审签名人与二审签名人（名字文本快照，导入不校验是否在人员表里）。
  static const String firstReviewer = '一审人';
  static const String secondReviewer = '二审人';

  static const List<String> itemHeaders = <String>[
    id,
    title,
    category,
    brand,
    model,
    storage,
    color,
    status,
    buyPrice,
    buyDate,
    sourcePlatform,
    conditionBought,
    sellPrice,
    sellDate,
    sellPlatform,
    conditionSold,
    batteryHealth,
    listPrice,
    tradeIn,
    serial,
    merchantWarrantyStart,
    merchantWarrantyEnd,
    warrantyStatus,
    warrantyStart,
    warrantyEnd,
    expenseTotal,
    totalCost,
    profitAmount,
    profitRate,
    note,
    lotId,
    refundCents,
    refundReceived,
    returnedAt,
    returnNote,
    stockBucket,
    intakeStage,
    firstReviewer,
    secondReviewer,
  ];

  /// 只读列：导出时算好写死，导入时直接忽略用户改的值。
  ///
  /// 这些数字是 [ProfitLine] 的产物，导入时若采纳用户改过的值，
  /// 就会出现「表里写赚 500、库里算出来赚 300」的两套账。
  static const Set<String> computedHeaders = <String>{
    expenseTotal,
    totalCost,
    profitAmount,
    profitRate,
  };

  // -------------------------------------------------------------------
  // 成交轮次表头
  //
  // 商品表上的「卖出价 / 卖出日期」只是当前轮的投影；历史轮次只在这张表里。
  // 导出写全部未删轮次，导入按「轮次id」原地 upsert。
  // -------------------------------------------------------------------
  static const String cycleId = '轮次id';
  static const String cycleItemId = '商品id';
  static const String cycleItemTitle = '商品名称';

  /// 同一件商品内的序号：第 1 次卖出为 1，退货后再卖为 2。
  ///
  /// 费用表与售后表的「轮次」列写的就是这个序号 —— 用户看不懂 UUID，
  /// 但能看懂「第 2 轮」。导入时再按 (商品id, 序号) 换回轮次 id。
  static const String cycleSeq = '序号';
  static const String cycleStatus = '状态';
  static const String cycleSellPrice = '卖价';
  static const String cycleSellDate = '卖出日期';
  static const String cycleRefund = '退款';
  static const String cycleWasReceived = '是否到账';
  static const String cycleClosedAt = '结束日期';
  static const String cycleNote = '备注';

  static const List<String> cycleHeaders = <String>[
    cycleId,
    cycleItemId,
    cycleItemTitle,
    cycleSeq,
    cycleStatus,
    cycleSellPrice,
    cycleSellDate,
    cycleRefund,
    cycleWasReceived,
    cycleClosedAt,
    cycleNote,
  ];

  // -------------------------------------------------------------------
  // 售后表头
  // -------------------------------------------------------------------
  static const String afterSaleId = '售后id';
  static const String afterSaleItemId = '商品id';
  static const String afterSaleItemTitle = '商品名称';
  static const String afterSaleKind = '类型';
  static const String afterSaleAmount = '金额';
  static const String afterSaleDate = '发生日期';
  static const String afterSaleNote = '备注';

  static const List<String> afterSaleHeaders = <String>[
    afterSaleId,
    afterSaleItemId,
    afterSaleItemTitle,
    afterSaleKind,
    afterSaleAmount,
    afterSaleDate,
    afterSaleNote,
  ];

  /// 归属轮次（写序号，空 = 商品底价）。
  ///
  /// 费用明细与售后两张表共用这一列名。两张表里它都排最后，
  /// 旧文件没有这一列 —— 缺列时导入保留库内已有的 cycle_id，
  /// 不能把每轮费用悄悄清回商品底价。
  static const String cycleSeqRef = '轮次';

  // -------------------------------------------------------------------
  // 费用表头
  // -------------------------------------------------------------------
  /// 费用自己的 id。有了它，导入才能原地覆盖而不是每次都插新行。
  static const String expenseId = '费用id';
  static const String expenseItemId = '商品id';
  static const String expenseItemTitle = '商品名称';
  static const String expenseKind = '种类';
  static const String expenseSide = '侧别';
  static const String expenseAmount = '金额';
  static const String expenseDate = '发生日期';
  static const String expenseNote = '备注';

  static const List<String> expenseHeaders = <String>[
    expenseId,
    expenseItemId,
    expenseItemTitle,
    expenseKind,
    expenseSide,
    expenseAmount,
    expenseDate,
    expenseNote,
  ];

  /// 日期列的书写格式。导入时也认 `2024/01/05` 与 `2024.1.5`。
  static const String datePattern = 'yyyy-MM-dd';

  // -------------------------------------------------------------------
  // 枚举 <-> 中文标签
  //
  // 导出写中文（人要看），导入同时认中文标签与 dbValue（人可能手敲
  // `sold`，也可能是脚本生成的表）。
  // -------------------------------------------------------------------
  static String statusLabel(ItemStatus value) => value.label;

  static ItemStatus? statusFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in ItemStatus.values) {
      if (value.label == text) return value;
    }
    for (final value in ItemStatus.values) {
      if (value.dbValue == text) return value;
    }
    return null;
  }

  static String warrantyLabel(WarrantyStatus value) => value.label;

  /// 保修状态互转：中文标签与库内文本（none/active/expired）都认。
  ///
  /// 认不出返回 null（而不是默默当成「无保修」）：用户手填了「在修」这类词时，
  /// 当成无保修会静默抹掉一条在保机器，宁可报错让他改。
  static WarrantyStatus? warrantyFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in WarrantyStatus.values) {
      if (value.label == text) return value;
    }
    for (final value in WarrantyStatus.values) {
      if (value.dbValue == text) return value;
    }
    return null;
  }

  static String kindLabel(ExpenseKind value) => value.label;

  static ExpenseKind? kindFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in ExpenseKind.values) {
      if (value.label == text) return value;
    }
    for (final value in ExpenseKind.values) {
      if (value.dbValue == text) return value;
    }
    return null;
  }

  static String cycleStatusLabel(CycleStatus value) => value.label;

  /// 轮次状态互转：中文标签与库内文本（sold/completed/…）都认。
  ///
  /// 认不出返回 null，由导入端报错 —— 当成 sold 会把一条退货轮
  /// 静默改成「已卖出」，利润直接算反。
  static CycleStatus? cycleStatusFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in CycleStatus.values) {
      if (value.label == text) return value;
    }
    for (final value in CycleStatus.values) {
      if (value.dbValue == text) return value;
    }
    return null;
  }

  /// 「是否到账」这类布尔列写中文，人看表时不用猜 TRUE 是哪边。
  static String boolLabel(bool value) => value ? '是' : '否';

  /// 空串返回 null（调用方自己决定默认值）；认不出的词也返回 null，
  /// 由调用方按「有值但认不出」报错，而不是默默当 false。
  static bool? boolFromLabel(String raw) {
    switch (raw.trim().toLowerCase()) {
      case '':
        return null;
      case '是':
      case 'true':
      case '1':
      case 'y':
      case 'yes':
        return true;
      case '否':
      case 'false':
      case '0':
      case 'n':
      case 'no':
        return false;
      default:
        return null;
    }
  }

  static String sideLabel(ExpenseSide value) => value.label;

  static String bucketLabel(StockBucket value) => value.label;

  /// 库：中文标签与库内文本（normal / risk）都认；认不出返回 null，
  /// 由导入端报行级错误 —— 默默当成正常库等于把风险机洗白。
  static StockBucket? bucketFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in StockBucket.values) {
      if (value.label == text || value.dbValue == text) return value;
    }
    return null;
  }

  static String intakeStageLabel(IntakeStage value) => value.label;

  static IntakeStage? intakeStageFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in IntakeStage.values) {
      if (value.label == text || value.dbValue == text) return value;
    }
    return null;
  }

  static ExpenseSide? sideFromLabel(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    for (final value in ExpenseSide.values) {
      if (value.label == text) return value;
    }
    for (final value in ExpenseSide.values) {
      if (value.dbValue == text) return value;
    }
    return null;
  }
}
