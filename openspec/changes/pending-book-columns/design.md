# Design

## Context

手机类页当前的 `_PhoneSummaryStrip` 是一条四格条：已收货款 / 手机成本 / 总杂费 / 在库占用，全部取自已到账口径（`received*` 字段）。`ProfitSummary` 里已有 `pendingReceivableCents`（待收货款）与 `unsettledProfitCents + soldLossCents`（待收单的利润），但**没有待收单的成本与杂费**，所以挂账单的成本无处显示。

## Goals / Non-Goals

**Goals**：待收单的货款、成本、杂费、毛利四项各自可核对；两栏恒等式成立；不改表、不改同步。

**Non-Goals**：不动总类页与净利口径（净利仍是「已收手机毛利 − 运营支出」）；不做待收账龄、不做部分收款。

## Decisions

### D1 在 `ProfitAggregate` 上补两个 sold 合计，不改表

`pendingBuyCostCents` / `pendingExpenseCents` 在 `aggregate()` 的 `case ItemStatus.sold` 累加；
`pendingProceedsCents => summary.pendingReceivableCents`；
`pendingProfitCents => pendingProceedsCents - pendingBuyCostCents - pendingExpenseCents`。

恒等式与 `sellPriceCents` 的缺失处理一致（卖出价为空的单按 0 算），保证「三项相减」永远等于利润口径。

备选「在界面里从 pendingReceivable − unsettledProfit 倒推成本」被否：亏本卖出的单会算错（亏损进的是 soldLoss，不在 unsettled 里）。

### D2 两栏卡片，不做第二张大卡

手机类页顶部已有一张「手机毛利（已到账）」大卡。再加大卡会变成两个主角。
两栏用并排的 `GlassCard`：宽屏一行两张，窄屏上下堆叠；每张顶部带「已到账 / 待到账」标签与笔数，内部四行小表（货款 / 成本 / 杂费 / 毛利）。

### D3 待收栏为 0 时照常显示

不隐藏空栏：两栏并列才有「这笔钱还在路上」的稳定预期；隐藏会让页面在有无挂账之间跳动。
金额为 0 时用次要色，不抢视线。

## Risks / Trade-offs

- [页面变长、信息密度上升] → 每栏只留四行，字号小于大卡；窄屏堆叠时可滚动
- [两栏毛利容易和「未到手利润」卡混淆] → 待收栏标签写「待到账毛利」，并在提示里说明与 `未到手利润` 同口径
- [sold 单卖出价为空的极端数据] → 按 0 处理，与 `profitCents` 一致，不额外报错

## Migration Plan

- 无数据迁移、无 `schemaVersion` 变更
- 回滚：还原 `profit.dart` 的两个字段与 `dashboard_page.dart` 的汇总区
