/// 业务枚举。所有枚举在库中以 snake_case 文本存储，便于直接读懂裸 SQL。
library;

import 'package:drift/drift.dart';

/// 商品状态机：
/// inStock(在库) → listed(已上架) → sold(已卖出) → completed(已到账)
///                                  ↘ returned(已退货) → 回到 inStock 或 listed
///                                  ↘ scrapped(已报废)
///
/// [sold] 与 [completed] 的差别只在「钱到没到手」：货都走了、成交价都定了，
/// 但 sold 的货款还压在买家或平台上，completed 才是真到账。
/// 两者都计入已实现利润；sold 额外贡献「待收款」金额。
enum ItemStatus {
  inStock('in_stock', '在库'),
  listed('listed', '已上架'),
  sold('sold', '已卖出'),
  completed('completed', '已到账'),
  returned('returned', '已退货'),
  /// 风险库机器**退货给卖家**（从没卖出过），账面上与买家退货分开。
  returnedToSeller('returned_to_seller', '已退卖家'),
  scrapped('scrapped', '已报废');

  const ItemStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  /// 是否计入「已实现利润」：卖掉的与钱到手的都算。
  bool get isRealized => this == ItemStatus.sold || this == ItemStatus.completed;

  /// 货款已到手。
  bool get isSettled => this == ItemStatus.completed;

  /// 货已卖出但钱没到，构成「待收款」。
  bool get isReceivable => this == ItemStatus.sold;

  /// 是否属于「在途资金占用」。
  bool get isActive => this == ItemStatus.inStock || this == ItemStatus.listed;

  static ItemStatus fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => ItemStatus.inStock,
      );
}

/// 成交轮次状态：一件商品每卖一次就是一轮。
///
/// [sold] 是唯一未结的状态；到账、退货、报废、取消都会结束当前轮，
/// 下一轮从 [sold] 重新开始。商品状态（[ItemStatus]）只是当前轮的投影，
/// 历史轮次全在 `sale_cycles` 里。
enum CycleStatus {
  sold('sold', '已卖出'),
  completed('completed', '已到账'),
  returned('returned', '已退货'),
  scrapped('scrapped', '已报废'),
  cancelled('cancelled', '已取消');

  const CycleStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  /// 除 [sold] 之外都已结束。
  bool get isClosed => this != CycleStatus.sold;

  static CycleStatus fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => CycleStatus.sold,
      );
}

/// 费用种类。买入侧与卖出侧共用一张表，靠 [ExpenseSide] 区分。
enum ExpenseKind {
  shipping('shipping', '运费'),
  buyFee('buy_fee', '买入手续费'),
  sellFee('sell_fee', '卖出手续费'),
  repair('repair', '维修/清洁'),
  packaging('packaging', '包装'),
  other('other', '其他');

  const ExpenseKind(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static ExpenseKind fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => ExpenseKind.other,
      );
}

/// 费用发生在买入侧还是卖出侧。两侧都影响单笔利润，但分开展示便于复盘。
enum ExpenseSide {
  buy('buy', '买入'),
  sell('sell', '卖出');

  const ExpenseSide(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static ExpenseSide fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => ExpenseSide.buy,
      );
}

/// 图片用途。
enum AttachmentRole {
  buyShot('buy_shot', '买入图'),
  sellShot('sell_shot', '卖出图'),
  chatScreenshot('chat_screenshot', '聊天截图'),
  serial('serial', '序列号/铭牌'),

  /// 门店生成的保修卡图片。与 [serial] 不是一回事：那是买家机器上拍的
  /// 铭牌照片（证据），这是本店给买家的交付凭证（成品）。
  ///
  /// 这一列是文本枚举，加值不需要升 schema：旧版本读到未知角色时，
  /// 转换器会回落到 [other]，不会崩，也不会丢图。
  warrantyCard('warranty_card', '保修卡'),

  /// 验机步骤的附件：图片、视频或其他文件，挂在某个步骤的某一轮上。
  inspection('inspection', '验机附件'),

  other('other', '其他');

  const AttachmentRole(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static AttachmentRole fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => AttachmentRole.other,
      );
}

/// 保修状态。三态，由用户显式选择，**不由到期日推导**：
/// 「不知道到期日但确实还在保」与「三年前的老机器」都要能被如实记录。
///
/// 只有 [active] 才录入与展示保修起止日期；其余两态的日期由写入端清空。
enum WarrantyStatus {
  none('none', '无保修'),
  active('active', '在保'),
  expired('expired', '已过保');

  const WarrantyStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  /// 只有「在保」才录入与展示保修起止日期。
  bool get hasDates => this == WarrantyStatus.active;

  static WarrantyStatus fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => WarrantyStatus.none,
      );
}

/// 库归属：正常库 / 风险库。
///
/// **不进字典**：默认值由验机结论推导、红绿配色、Excel 映射都按这两个值写死；
/// 允许用户随便加一个「报废库」，代码里的确认规则就没有分支可走了。
enum StockBucket {
  normal('normal', '正常库'),
  risk('risk', '风险库');

  const StockBucket(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static StockBucket fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => StockBucket.normal,
      );
}

/// 入库阶段。
///
/// [pendingFirst] 只在「二审发现两轮不一致、退回一审重验」时出现；
/// 创建流程里一审签名之前商品还不存在，所以没有「待一审」这个初始态。
enum IntakeStage {
  pendingFirst('pending_first', '待一审'),
  pendingSecond('pending_second', '待二审'),
  stocked('stocked', '已入库');

  const IntakeStage(this.dbValue, this.label);

  final String dbValue;
  final String label;

  bool get isStocked => this == IntakeStage.stocked;

  /// 还没走完两轮（不能上架、不能卖出、库未定稿）。
  bool get isPending => !isStocked;

  static IntakeStage fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => IntakeStage.stocked,
      );
}

/// 验机轮次：一审 / 二审各留一套记录，互不覆盖。
enum InspectionStage {
  first('first', '一审'),
  second('second', '二审');

  const InspectionStage(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static InspectionStage fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => InspectionStage.first,
      );
}

/// 单项验机结论。
enum InspectionResult {
  pass('pass', '通过'),
  fail('fail', '未通过');

  const InspectionResult(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static InspectionResult fromDb(String value) => values.firstWhere(
        (e) => e.dbValue == value,
        orElse: () => InspectionResult.pass,
      );
}

// ---------------------------------------------------------------------------
// Drift TypeConverter：枚举 <-> snake_case 文本
// ---------------------------------------------------------------------------

class ItemStatusConverter extends TypeConverter<ItemStatus, String> {
  const ItemStatusConverter();

  @override
  ItemStatus fromSql(String fromDb) => ItemStatus.fromDb(fromDb);

  @override
  String toSql(ItemStatus value) => value.dbValue;
}

class CycleStatusConverter extends TypeConverter<CycleStatus, String> {
  const CycleStatusConverter();

  @override
  CycleStatus fromSql(String fromDb) => CycleStatus.fromDb(fromDb);

  @override
  String toSql(CycleStatus value) => value.dbValue;
}

class ExpenseKindConverter extends TypeConverter<ExpenseKind, String> {
  const ExpenseKindConverter();

  @override
  ExpenseKind fromSql(String fromDb) => ExpenseKind.fromDb(fromDb);

  @override
  String toSql(ExpenseKind value) => value.dbValue;
}

class ExpenseSideConverter extends TypeConverter<ExpenseSide, String> {
  const ExpenseSideConverter();

  @override
  ExpenseSide fromSql(String fromDb) => ExpenseSide.fromDb(fromDb);

  @override
  String toSql(ExpenseSide value) => value.dbValue;
}

class WarrantyStatusConverter extends TypeConverter<WarrantyStatus, String> {
  const WarrantyStatusConverter();

  @override
  WarrantyStatus fromSql(String fromDb) => WarrantyStatus.fromDb(fromDb);

  @override
  String toSql(WarrantyStatus value) => value.dbValue;
}

class AttachmentRoleConverter extends TypeConverter<AttachmentRole, String> {
  const AttachmentRoleConverter();

  @override
  AttachmentRole fromSql(String fromDb) => AttachmentRole.fromDb(fromDb);

  @override
  String toSql(AttachmentRole value) => value.dbValue;
}

class StockBucketConverter extends TypeConverter<StockBucket, String> {
  const StockBucketConverter();

  @override
  StockBucket fromSql(String fromDb) => StockBucket.fromDb(fromDb);

  @override
  String toSql(StockBucket value) => value.dbValue;
}

class IntakeStageConverter extends TypeConverter<IntakeStage, String> {
  const IntakeStageConverter();

  @override
  IntakeStage fromSql(String fromDb) => IntakeStage.fromDb(fromDb);

  @override
  String toSql(IntakeStage value) => value.dbValue;
}

class InspectionStageConverter extends TypeConverter<InspectionStage, String> {
  const InspectionStageConverter();

  @override
  InspectionStage fromSql(String fromDb) => InspectionStage.fromDb(fromDb);

  @override
  String toSql(InspectionStage value) => value.dbValue;
}

class InspectionResultConverter extends TypeConverter<InspectionResult, String> {
  const InspectionResultConverter();

  @override
  InspectionResult fromSql(String fromDb) => InspectionResult.fromDb(fromDb);

  @override
  String toSql(InspectionResult value) => value.dbValue;
}
