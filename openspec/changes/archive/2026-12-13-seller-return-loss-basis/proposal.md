# Proposal

## Why

风险库机器「退货给卖家」的亏损口径把退款挡在了门外：未勾「钱已到账」时退款按 0 计，亏损直接变成全额成本（实测那台买入 ¥999、运费 ¥99、退款 ¥999 的机器，看板显示 −¥1098）。用户要的口径是「退款照算，亏损 = 买入 − 退款，再加上运费等费用」，并且不再需要「到账」这个勾选项。

## What Changes

- **BREAKING（口径）**：退卖家亏损 = (买入 − 退款) + 费用 + 售后，退款**始终**按填写的金额冲减，不再看是否到账。
- 退货给卖家的录入弹窗去掉「钱已到账」勾选项；详情页「退卖家」区块去掉「退款到账」一行。
- `ItemRepository.markReturnedToSeller` 去掉 `refundReceived` 参数，写库时固定按「已到账」落库。
- 历史数据不迁移：库里 `refund_received = 0` 的已退卖家商品，改口径后按填写退款重算（那台 ¥999/¥99 的机器从 −¥1098 变成 −¥99）。
- 买家退货（`returned`）的口径与「退款到账」勾选**不动**，只动退卖家。

## Capabilities

### New Capabilities

（无）

### Modified Capabilities

- `stock-bucket`: 「风险库商品走「退货给卖家」流程」这一条要求改了——录入项少了「是否到账」，亏损公式改为「(买入 − 退款) + 费用 + 售后」，并要求退款恒按填写金额计算。

## Impact

- `app/lib/domain/profit.dart`：`ProfitKind.purchaseReturn` 的 `profitCents` 去掉 `refundReceived` 门控。
- `app/lib/data/repo/item_repository.dart`：`markReturnedToSeller` 签名与写库值。
- `app/lib/features/item_detail/item_detail_page.dart`：录入弹窗与详情展示。
- `app/test/data/return_to_seller_test.dart`：口径断言与「未到账」用例。
- 数据库 schema 不变（`refund_received` 列保留，买家退货仍在用），同步协议不变。
