# refund-and-after-sales（v10 商品级）

## Why

v9 的轮次模型把每次成交做成 `sale_cycles`，费用 / 退款按轮归属。用户 2026-12-09 明确要求
「轮次去掉，费用 / 退款纯商品级」：只保留当前商品的退款，历史退款不再单独保留；手机成本 =
买入 + 所有费用；退货 = 净退款 − 售后，成本在途；卖出 = 卖价 −（买入 + 所有费用 + 售后）。

## What Changes

- **轮次模型退役**：`sale_cycles` / `expenses.cycle_id` / `after_sales.cycle_id` 保留为历史列，
  代码不再读写；不再有成交轮次 UI、轮次下拉、轮次标签、Excel 轮次 sheet / 列。
- `items` 新增 `refund_cents / refund_received / returned_at / return_note`；退款只记当前商品。
- 费用与售后只挂商品；手机成本 = 买入 + 所有费用；退货 = 净退款 − 售后，成本留在在途；
  卖出 / 报废时一次扣手机成本。
- 退款默认 = 原卖价，可改到 0..卖价；`sold` 也可退；再卖 / 回库 / 报废清零退款字段。
- 看板「N 单亏钱」、退货卡（退款 / 原收款 / 净留存）、退货页、售后页、详情页、编辑页去轮次。
- Excel 三张表：商品 / 费用明细 / 售后；旧文件缺列兼容。
- v10 迁移：`items` 加四列；把「当前已退货」商品的最新 v9 returned 轮退款搬回商品；
  `sale_cycles` 保留但不再读写。迁移前备份 `.bak-v9-<时间戳>` + `.v10-backup`。
- **BREAKING（数据）**：`schemaVersion` 9 → 10；两端必须同时升级。

## Capabilities

### New Capabilities

- `refund-and-after-sales`：商品级退货 / 售后录入、手机成本与利润口径。

### Modified Capabilities

- `ledger-buckets`：六卡口径、总利润公式、退货卡与在途卡。

## Impact

- 数据层：`tables.dart`（items 四列）、`app_database.dart`（v10 迁移 / 备份）。
- 领域层：`ProfitLine` 商品级（卖出 / 退货 / 资产 / 报废），退货不扣费用。
- 仓储 / DAO：退款写 items；费用 / 售后挂商品；去掉轮次开结。
- 界面：退货弹窗、编辑页、详情页手机成本、看板六卡、退货 / 售后明细。
- Excel：三张表，去成交轮次 sheet 与轮次列。
- 测试：迁移 v10、商品级退款、费用 / 售后、利润口径、看板 / 明细 widget。

## 非目标

- 不做分期退款、不做跨商品分摊、不改运营成本、不改买入价语义、不做汇率 / 税。
- 不保留同一件商品多次退货的历史退款（用户选 C 的明确取舍）。
