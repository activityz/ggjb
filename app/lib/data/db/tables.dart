import 'package:drift/drift.dart';

import '../../domain/enums.dart';

/// 商品（一次买入记录 = 一行）。
///
/// `sellPriceCents` 为 null 表示尚未卖出；售出但未填价格用 0 表示「白送/赠出」。
/// 所有跨端同步的表都带 [createdAt] / [updatedAt] / [deletedAt] / [deviceId]。
class Items extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();
  TextColumn get category => text().nullable()();
  TextColumn get brand => text().nullable()();
  TextColumn get model => text().nullable()();

  /// 内存规格（如 `12+256`），来自字典 `dict_entries.kind = 'storage'`。
  TextColumn get storage => text().nullable()();

  /// 颜色，来自字典 `dict_entries.kind = 'color'`。
  TextColumn get color => text().nullable()();

  /// 买入时成色描述，自由文本（如「95新」「有划痕」）。
  TextColumn get conditionBought => text().nullable()();

  /// 卖出时成色描述。
  TextColumn get conditionSold => text().nullable()();

  TextColumn get status =>
      text().map(const ItemStatusConverter()).withDefault(
            Constant(ItemStatus.inStock.dbValue),
          )();

  /// 买入来源：闲鱼/转转/朋友/线下店……
  TextColumn get sourcePlatform => text().nullable()();
  DateTimeColumn get buyDate => dateTime().nullable()();

  IntColumn get buyPriceCents => integer()();

  DateTimeColumn get sellDate => dateTime().nullable()();
  IntColumn get sellPriceCents => integer().nullable()();
  TextColumn get sellPlatform => text().nullable()();

  /// 打包买卖时，同批商品共享一个 lotId；单独交易为 null。
  TextColumn get lotId => text().nullable()();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  // -------------------------------------------------------------------
  // v4 新增列。
  //
  // **必须声明在表定义的最后。** SQLite 的 `ALTER TABLE ADD COLUMN` 只能
  // 把列追加到末尾，而 drift 建新库时按声明顺序排。这三位如果写在中间，
  // 「全新安装的库」和「v3 升级上来的库」列顺序就会不一样，
  // 同步时 merge.dart 的 `_verifySchema` 会直接判为两端不兼容。
  // -------------------------------------------------------------------

  /// 电池健康百分比（0–100 整数）。null = 没测或没填。
  ///
  /// 用整数而不是「95新」这类文本：以后要按它排序、算均值、看衰减曲线，
  /// 文本没法比大小。
  IntColumn get batteryHealth => integer().nullable()();

  /// 置换时的挂牌价（分）。例：挂牌 1000、旧机抵 600、实收 400。
  ///
  /// [sellPriceCents] 存的是**实收**（参与利润），这里只做记录，
  /// 两者之差就是抵扣额。挂牌价为空表示普通交易。
  IntColumn get listPriceCents => integer().nullable()();

  /// 置换时买家旧机折的价（分）。
  ///
  /// **当前不参与利润计算**：旧机的价值要等它作为新商品再卖出去才结算，
  /// 否则同一笔 600 元会被算两次。只单独展示。
  IntColumn get tradeInCents => integer().nullable()();

  // -------------------------------------------------------------------
  // v6 新增列（保修）。同样必须追加在最后，原因同上。
  // -------------------------------------------------------------------

  /// 保修状态：无保修 / 在保 / 已过保。
  ///
  /// 不用布尔：旧机器要能区分「不知道」和「确定过保」。
  /// 带常量默认值，而不是可空：`ALTER TABLE ADD COLUMN` 带字面量默认值时
  /// SQLite 不会重写旧行，旧库升级后旧行读出来就是「无保修」，与新建库一致；
  /// 若做成可空，列类型就变成 `WarrantyStatus?`，调用端处处要判 null。
  TextColumn get warrantyStatus => text()
      .map(const WarrantyStatusConverter())
      .withDefault(const Constant('none'))();

  /// 保修开始日（只存日期，时分为零）。只在「在保」时有值。
  DateTimeColumn get warrantyStart => dateTime().nullable()();

  /// 保修到期日。只在「在保」时有值。
  DateTimeColumn get warrantyEnd => dateTime().nullable()();

  // -------------------------------------------------------------------
  // v7 新增列（序列号 + 商家保修）。同样必须追加在最后，原因同上。
  //
  // 注意语义：上面 v6 那三列 `warranty_*` 是**厂家保修**（厂商还剩多久，
  // 收货议价时记录）；下面两列是**商家保修**（本店对买家承诺的区间，
  // 出货时才产生）。两套信息互不覆盖，界面与导出里分别叫「厂家保修」
  // 与「商家保修」。
  // -------------------------------------------------------------------

  /// 序列号文本。非必填、不唯一。
  ///
  /// 与 `attachments.role = 'serial'` 的铭牌照片并存：照片是证据，
  /// 文本是可查、可印在保修卡上的凭据。不建唯一索引——同一串号会被
  /// 先录错后修正，拆机件也可能重号，唯一约束只会把用户卡在保存上。
  TextColumn get serial => text().nullable()();

  /// 商家保修开始日（本店承诺的区间起点）。
  DateTimeColumn get merchantWarrantyStart => dateTime().nullable()();

  /// 商家保修到期日。与开始日一起构成给买家的承诺区间。
  DateTimeColumn get merchantWarrantyEnd => dateTime().nullable()();

  // -------------------------------------------------------------------
  // v10 新增列（商品级退货退款）。必须追加在最后，原因同上。
  // 轮次模型退役：退款只记当前商品这一次，历史轮不再单独保留。
  // -------------------------------------------------------------------

  /// 当前这一次退货实际退出去的钱（分）。只有 returned 状态有意义。
  IntColumn get refundCents => integer().withDefault(const Constant(0))();

  /// 退货时钱是否到过账。
  BoolColumn get refundReceived =>
      boolean().withDefault(const Constant(false))();

  /// 退货日期（只有 returned 状态有意义）。
  DateTimeColumn get returnedAt => dateTime().nullable()();

  /// 退货备注。
  TextColumn get returnNote => text().nullable()();

  // -------------------------------------------------------------------
  // v11 新增列（入库：库归属 + 一审/二审签名）。必须追加在最后，原因同上。
  // -------------------------------------------------------------------

  /// 库归属：正常库 / 风险库。只有「已入库 + 正常库」才允许上架与卖出。
  ///
  /// 带常量默认值而不是可空：老库升级后旧行读出来就是正常库，与新建库一致；
  /// 做成可空会让读端到处判 null，而「没有库」在业务上不存在。
  TextColumn get stockBucket => text()
      .map(const StockBucketConverter())
      .withDefault(const Constant('normal'))();

  /// 入库阶段：待一审 / 待二审 / 已入库。
  ///
  /// 老数据一律 `stocked` —— 它们本来就在库存里，不能被新规则倒退回待审。
  TextColumn get intakeStage => text()
      .map(const IntakeStageConverter())
      .withDefault(const Constant('stocked'))();

  /// 一审签名人与时间（签名存名字文本快照，人员改名不回写历史）。
  TextColumn get firstReviewer => text().nullable()();
  DateTimeColumn get firstReviewedAt => dateTime().nullable()();

  /// 二审签名人与时间。二审通过且两轮一致时才有值。
  ///
  /// 二审的**结论**可以比签名更早存在（草稿、退回重验后待改）：
  /// 是否「已签」只看这一列有没有值，作废签名时不清内容。
  TextColumn get secondReviewer => text().nullable()();
  DateTimeColumn get secondReviewedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 费用（运费、手续费、维修、包装……），挂在某个商品上。
class Expenses extends Table {
  TextColumn get id => text()();

  TextColumn get itemId =>
      text().references(Items, #id, onDelete: KeyAction.cascade)();

  TextColumn get kind => text().map(const ExpenseKindConverter())();
  TextColumn get side => text().map(const ExpenseSideConverter())();

  IntColumn get amountCents => integer()();
  DateTimeColumn get incurredAt => dateTime().nullable()();
  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  /// 所属成交轮次；null = 商品底价（买入侧费用 / 在库整备 / 迁移前历史费用）。
  ///
  /// 每笔费用必须能回答「这是第几轮花的钱」。为 null 不是「不知道」，
  /// 而是一个明确归属：它计入商品底价，只在最终卖出/报废时结算。
  TextColumn get cycleId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 图片附件。图片二进制直接进库（BLOB），不存外部路径。
///
/// [thumb] 是长边 300px 的缩略图，列表页只读这一列，避免把原图拉进内存。
class Attachments extends Table {
  TextColumn get id => text()();

  TextColumn get itemId =>
      text().references(Items, #id, onDelete: KeyAction.cascade)();

  TextColumn get role => text().map(const AttachmentRoleConverter())();

  TextColumn get mime => text().withDefault(const Constant('image/jpeg'))();

  BlobColumn get bytes => blob()();
  BlobColumn get thumb => blob().nullable()();

  IntColumn get width => integer().nullable()();
  IntColumn get height => integer().nullable()();
  IntColumn get sizeBytes => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  // -------------------------------------------------------------------
  // v11 新增列（验机附件）。必须追加在最后，原因同 items。
  // -------------------------------------------------------------------

  /// 验机步骤键；null = 普通图片（现状不变）。
  TextColumn get stepKey => text().nullable()();

  /// 属于哪一轮验机；null = 非验机附件。两轮的附件互不覆盖。
  TextColumn get stage =>
      text().map(const InspectionStageConverter()).nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 已配对设备与上次同步水位。
///
/// 一台设备可能有多个对端，但个人使用场景里通常就两台机器，
/// 所以 [peerId] 是主键，每一行代表「我和某个对端」的同步状态。
class SyncStates extends Table {
  TextColumn get peerId => text()();
  TextColumn get peerName => text().nullable()();
  DateTimeColumn get lastPullAt => dateTime().nullable()();
  DateTimeColumn get lastPushAt => dateTime().nullable()();
  DateTimeColumn get pairedAt => dateTime()();

  /// 配对时对端签发的 Bearer 凭证。持久化它，重启后才能自动同步
  /// —— 只放内存的话，进程一退出旧 token 就全失效，自动同步永远失败。
  TextColumn get peerToken => text().nullable()();

  /// 对端地址与端口，自动同步时直接拿来 ping，不用再问用户。
  TextColumn get peerHost => text().nullable()();
  IntColumn get peerPort => integer().nullable()();

  /// 上次**成功**同步完成的时刻。冲突判据（「同步之后两边都改过」）靠它。
  DateTimeColumn get lastSyncAt => dateTime().nullable()();

  /// 是否在启动时自动连这台对端：1 开（默认）、0 关。
  IntColumn get autoSync => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {peerId};
}

/// 本机身份，只应有一行。
class LocalDevices extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// 主题偏好：`light` / `dark` / `system`，缺省亮色。
  ///
  /// 放在这张表而不是 [SyncStates]：主题是**设备本地偏好**，
  /// 电脑上想用深色不代表手机上也要深色，不该跟着同步跑。
  TextColumn get themeMode =>
      text().withDefault(const Constant('light'))();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 字典项：品牌 / 机型 / 内存规格 / 颜色……统一在这一张表里维护。
///
/// - [kind] 区分类别，取值见 `DictSeeds.kindBrand` 等常量。
/// - 机型通过 [parentId] 挂在品牌下，选品牌后机型列表才有意义；
///   其他类别 [parentId] 为 null。
/// - [builtIn] = 1 表示随 App 预置的，只是用来区分「系统给的」和「自己加的」，
///   并不禁止删除 —— 这是自用工具，用户想删就删。
/// - 字典项同样参与两端同步，所以带同步四列。
class DictEntries extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get label => text()();
  TextColumn get parentId => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get builtIn => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 运营成本：不挂在任何一个商品上的支出。
///
/// 和 [Expenses] 的区别是「能不能摊到某一单」—— 运费、平台手续费、
/// 维修费摊得到，所以记在费用表里直接扣进那一单的利润；房租、包材、
/// 软件订阅摊不到，单独记在这里，看板按「总利润 − 运营成本」算净利。
///
/// 刻意不复用 `expenses` 加一列 `item_id` 可空：那会让「费用合计」
/// 聚合到处都要多一个 `item_id IS NOT NULL`，漏一处就把房租算进单笔利润。
class OperatingCosts extends Table {
  TextColumn get id => text()();

  /// 发生日期。看板按它做时间筛选，必填（默认今天）。
  DateTimeColumn get spentAt => dateTime()();

  /// 类别文本快照，来自字典 `dict_entries.kind = 'operating'`。
  ///
  /// 存文本不存外键，和商品表的品牌/分类一致：字典改名不回写历史。
  TextColumn get kind => text()();

  IntColumn get amountCents => integer()();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 成交轮次：一件商品每卖一次一条。
///
/// 商品上的 `sell_price` / `sell_date` 只是**当前轮**的投影；历史轮次
/// 全在这里。退货、报废、取消都只改本轮的 `status`，不覆盖上一轮。
/// 费用的 `cycle_id` 指向这张表；为 null 的费用属于商品底价。
class SaleCycles extends Table {
  TextColumn get id => text()();

  TextColumn get itemId =>
      text().references(Items, #id, onDelete: KeyAction.cascade)();

  /// 同一件商品内的序号：第 1 次卖出为 1，退货后再卖为 2。
  IntColumn get seq => integer()();

  TextColumn get status => text()
      .map(const CycleStatusConverter())
      .withDefault(const Constant('sold'))();

  /// 本轮卖价 / 卖出日。退货轮也保留快照；报废轮为 null。
  IntColumn get sellPriceCents => integer().nullable()();
  DateTimeColumn get sellDate => dateTime().nullable()();

  /// 退款（分）与退货时钱是否到过账。只有 returned 轮有意义。
  IntColumn get refundCents => integer().withDefault(const Constant(0))();
  BoolColumn get wasReceived =>
      boolean().withDefault(const Constant(false))();

  /// 结轮日期：退货日 / 报废日 / 取消日；completed 用卖出日兜底；sold 为 null。
  DateTimeColumn get closedAt => dateTime().nullable()();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 售后成本：卖出之后的维修、赠送。
///
/// 与 `expenses`（跟单杂费）分开：费用是卖前成本，售后是卖后成本，
/// 混在一张表里以后统计、导出都要加条件判断。
class AfterSales extends Table {
  TextColumn get id => text()();

  TextColumn get itemId => text()();

  /// 维修 / 赠送 / 其他，存文本快照。
  TextColumn get kind => text()();

  IntColumn get amountCents => integer()();

  DateTimeColumn get happenedAt => dateTime()();

  TextColumn get note => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  /// 所属成交轮次；null = 商品底价（在库 / 在架整备）。
  TextColumn get cycleId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 验机结论：一件商品 × 15 项 × 两轮。
///
/// 两轮各存一行（`stage` 区分），互不覆盖 —— 只存一份再覆盖的话，
/// 就永远答不上「二审当初判的是什么、有没有跟一审一致」。
class Inspections extends Table {
  TextColumn get id => text()();

  TextColumn get itemId =>
      text().references(Items, #id, onDelete: KeyAction.cascade)();

  /// 步骤键，见 `domain/inspection_steps.dart`。
  TextColumn get stepKey => text()();

  /// 一审 / 二审。
  TextColumn get stage => text().map(const InspectionStageConverter())();

  /// 通过 / 未通过。
  TextColumn get result => text().map(const InspectionResultConverter())();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// 人员与密码（验机签名用）。
///
/// 和字典分开：字典是「选项池」，人是「身份」，密码要挂在人身上，
/// 而且签名必须能反查到具体某个人。
class Staff extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// 盐与散列；都为 null = 还没设密码（不能签名）。
  TextColumn get pinSalt => text().nullable()();
  TextColumn get pinHash => text().nullable()();

  /// 最近一次设置 / 重置密码的时间。
  DateTimeColumn get pinUpdatedAt => dateTime().nullable()();

  /// 最近一次重置是谁做的（忘记密码时由另一名已设密码的人重置）。
  TextColumn get pinResetBy => text().nullable()();

  IntColumn get builtIn => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  TextColumn get deviceId => text()();

  @override
  Set<Column> get primaryKey => {id};
}
