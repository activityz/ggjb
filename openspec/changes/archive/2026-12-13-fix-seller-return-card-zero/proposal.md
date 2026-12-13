# Proposal

## Why

看板「退卖家」卡一直是 `¥0 / 0 单`，库里明明有两条已退卖家的记录。用户报「卡片数据未及时更新」，实测是**数据永远算不进去**：`profitSummaryProvider` 在把运营成本与售后现金挂到汇总上时，用 `withOperatingCost` / `withAfterSaleCash` 重建了 `ProfitAggregate`，这两个方法漏传 `sellerReturnCount` / `sellerReturnProfitCents` / `sellerRefundCents` / `sellerReturnExpenseCents`，构造函数的默认值把它们全部清成 0。

## What Changes

- `ProfitAggregate.withOperatingCost` 与 `ProfitAggregate.withAfterSaleCash` 补齐四个退卖家字段，不再把已有汇总清空。
- 加回归测试：单测守住「with* 系列不许丢字段」，widget 测守住看板「退卖家」卡显示真实单数与金额。

## Capabilities

### New Capabilities

（无）

### Modified Capabilities

（无）—— 这是实现没跟上既有契约（`stock-bucket` 已要求「退卖家」卡各自计数、各自金额），不是行为变更，`.openspec.yaml` 标 `skip_specs: true`。

## Impact

- `app/lib/domain/profit.dart`：两个 `with*` 方法。
- `app/test/domain/profit_aggregate_test.dart`（新增）/ `app/test/features/dashboard/seller_return_card_test.dart`（新增）。
- 不改数据库、不改同步、不改口径。
