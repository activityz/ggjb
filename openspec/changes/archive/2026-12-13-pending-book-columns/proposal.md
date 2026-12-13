# pending-book-columns

## Why

手机类页现在是「已到账」单一口径：已收货款、手机成本、总杂费、毛利四项只算 completed。一笔「已卖出、钱没到」的单，卖价进了「待收货款」、利润进了「未到手利润」，但它的**买入价和杂费没有任何一行单独显示** —— 只能拿「待收 − 未到手利润」倒推。挂账一多，这笔钱就像凭空消失了。

## What Changes

- 手机类页的汇总区从一条四格改成**两栏并排**：
  - **已收栏（已到账）**：已收货款 − 手机成本 − 总杂费 = 手机毛利（口径不变）
  - **待收栏（已卖出未到账）**：待收货款 − 待收成本 − 待收杂费 = 待到账毛利
- 域层 `ProfitAggregate` 增加 `pendingBuyCostCents`、`pendingExpenseCents`；`pendingProceedsCents` 复用现有 `summary.pendingReceivableCents`，`pendingProfitCents` 由三项相减得出，保证恒等式
- 宽屏两栏并排，窄屏上下堆叠；两栏各自带「已到账 / 待到账」标签与笔数
- 页面顶部大卡仍显示「手机毛利（已到账）」，两栏放在它下面，不做第二张大卡
- 不改表结构、不升 `schemaVersion`、不改同步协议

## Capabilities

### New Capabilities

无。

### Modified Capabilities

- `ledger-buckets`：新增「待收栏」要求 —— 已卖出未到账的货款、成本、杂费、毛利各自可核对。

## Impact

- 领域层：`app/lib/domain/profit.dart`（`aggregate` 里补 sold 口径的三个合计）
- 界面：`app/lib/features/dashboard/dashboard_page.dart`（`_PhoneSummaryStrip` 改成两栏卡片）
- 测试：`test/features/dashboard/dashboard_page_test.dart`（两栏金额与恒等式）
- 数据：无迁移；当前数据 `已卖出 0 单`，待收栏显示 0
