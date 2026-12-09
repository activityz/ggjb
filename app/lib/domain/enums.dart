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
