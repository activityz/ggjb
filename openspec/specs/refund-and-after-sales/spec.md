# refund-and-after-sales Specification

## Purpose
规定退货退款、售后、费用归属与手机成本 / 利润口径。v10 起轮次模型退役：退款只记当前商品，
费用与售后挂商品，不再按 `sale_cycles` 记账。

## Requirements

### Requirement: 商品级成交与退款

一件商品 SHALL 用 `items.status` 表示当前状态（inStock / listed / sold / completed /
returned / scrapped），MUST NOT 再按 `sale_cycles` 轮次记账。退款 MUST 写入
`items.refund_cents`、`items.refund_received`、`items.returned_at`、`items.return_note`。
再次卖出 / 回库 / 报废 MUST 清零这些字段；历史退款不再单独保留。

#### Scenario: 卖出开单

- **WHEN** 在库商品标记卖出 1,200
- **THEN** 状态变为 `sold`，`sell_price` 写入 1,200，退款字段为 0 / 空
- **AND** 不再生成成交轮次

#### Scenario: 退货

- **WHEN** 已卖出或已到账商品退货，退款 1,200
- **THEN** 状态变为 `returned`，`refund_cents` 写 1,200，`returned_at` 写入
- **AND** 再上架 / 再卖 / 报废后退款字段清零

### Requirement: 费用与售后挂商品

费用与售后 SHALL 只挂商品（`item_id`），MUST NOT 再要求轮次归属。每笔费用 / 售后 MUST
能在详情页或编辑页查到金额、种类、日期与备注。旧的 `cycle_id` 列保留为历史，代码不再读写。

#### Scenario: 运费

- **WHEN** 商品记一笔运费 50
- **THEN** 它计入该商品的手机成本
- **AND** 详情页「费用明细」能看到

#### Scenario: 售后

- **WHEN** 已到账商品记一笔维修 200
- **THEN** 该商品利润减少 200
- **AND** 售后页按发生日期列出

### Requirement: 手机成本与利润

手机成本 SHALL = 买入价 + 该商品所有费用。卖出 = 卖价 − 手机成本 − 售后；退货 =
`(到账?卖价:0) − 退款 − 售后`，成本留在在途；报废 = −手机成本 − 售后。成本 MUST 只在
最终卖出 / 报废时从损益里扣一次；退货 / 在库 / 在架时计入在途。

#### Scenario: 第一次卖出

- **WHEN** 买入 1,000、卖 1,200、快递/包装 50
- **THEN** 手机成本 1,050，本轮利润 150
- **AND** 详情页成本明细显示买入 1,000 + 费用 50 = 1,050

#### Scenario: 全退

- **WHEN** 上述商品退货、退款 1,200
- **THEN** 退货损益为 0
- **AND** 手机成本 1,050 留在在途

#### Scenario: 再卖

- **WHEN** 同一台再卖 1,200、费用 50
- **THEN** 手机成本 1,100，本轮利润 100

#### Scenario: 报废

- **WHEN** 手机成本 1,100 时报废
- **THEN** 报废损益为 −1,100 − 售后

### Requirement: 退货录入

退货 SHALL 只能从「已卖出」或「已到账」触发。退款金额 MUST 在 0 与原卖价之间，**默认等于
原卖价**，商家可手动改小；MUST NOT 因为「未到账」强制为 0。备注 MUST 写入 `return_note`。

#### Scenario: 默认退全款

- **WHEN** 卖价 1,200 的商品退货
- **THEN** 退款金额预填 1,200
- **AND** 可改成更小的数

#### Scenario: 未到账退货

- **WHEN** 商品状态为「已卖出」，退款填 0
- **THEN** 退货损益为 `0 − 售后`（费用已计入手机成本）

#### Scenario: 部分退款

- **WHEN** 原收款 4,500、退款 4,000
- **THEN** 退货损益为 `500 − 售后`

### Requirement: 汇总

总利润 SHALL = 已到账 + 待到账 + 退货（净退款 − 售后）+ 报废 − 运营成本。`了结亏损`
MUST 只统计负的单，是视角卡，不参与再次加总。在途占用 MUST 包含在库、已上架与已退货
商品的「买入 + 费用」。

#### Scenario: 卡片能对上总利润

- **WHEN** 已到账 +1,000、待到账 +200、退货 0、报废 −500、运营 100
- **THEN** 总利润 600
- **AND** 四栏相加再减运营得到同一个数

#### Scenario: 退货净赚不进亏损

- **WHEN** 退货损益 +450
- **THEN** 「了结亏损」不包含这笔
- **AND** 「退货退款」卡显示 +450

### Requirement: 时间归集

成交 SHALL 按 `sell_date` 归集；退货按 `items.returned_at`；报废按 `updated_at`；
在途占用 SHALL 取当前状态，不随看板时间区间变化。

#### Scenario: 跨月退货

- **WHEN** 11 月卖出、12 月退货
- **THEN** 12 月的看板里出现退货损益与退款
- **AND** 11 月的看板不再把这一单算成已成交

### Requirement: v10 迁移

升级前 SHALL 备份 `.bak-v9-<时间戳>` 并写 `.v10-backup` 标记。迁移 MUST 给 `items` 加
退款四列；把「当前已退货」商品的最新 v9 `returned` 轮退款搬回商品；`sale_cycles` 保留
但不再读写。迁移失败 MUST 中止，不得带旧结构继续使用。

#### Scenario: v9 库升级

- **WHEN** 用 v10 打开 v9 库
- **THEN** `items` 多出退款四列
- **AND** 已退货商品能读到退款金额与退货日期
- **AND** 同级目录出现 `.bak-v9-*`

#### Scenario: 全新库

- **WHEN** 全新安装 v10
- **THEN** 没有 `.bak-v9-*`，`user_version = 10`
