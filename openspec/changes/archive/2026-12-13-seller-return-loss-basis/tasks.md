# Tasks

## 1. 口径（TDD 红 → 绿）

- [x] 1.1 先改测试：`app/test/data/return_to_seller_test.dart` 加「退款 = 买入 + 有运费 → 只亏运费」「退款 = 买入、无费用 → 0 且不计亏损单数」，把现有「退款 − 买入 − 费用」用例保留，删掉「未到账按全额成本」用例；跑 `flutter test` 确认先红
- [x] 1.2 `app/lib/domain/profit.dart`：`ProfitKind.purchaseReturn` 改成 `refundCents - totalCostCents`，同步注释（文件头轮次口径、`purchaseReturn` 枚举注释、`profitCents` 分支注释、`aggregate` 里的分支注释）
- [x] 1.3 跑该测试文件转绿

## 2. 写入口

- [x] 2.1 `app/lib/data/repo/item_repository.dart`：`markReturnedToSeller` 去掉 `refundReceived` 参数，写库固定 `refundReceived: const Value(true)`，更新 doc comment
- [x] 2.2 同步改测试里所有调用点

## 3. 界面

- [x] 3.1 `app/lib/features/item_detail/item_detail_page.dart` `_markReturnedToSeller`：去掉「钱已到账」勾选与 `received` 变量，提示文案改成「退款填卖家退回来的钱，亏损 = 买入 − 退款 + 费用」
- [x] 3.2 详情页「退卖家 / 退货」区块：`退款到账` 一行只对买家退货（`ItemStatus.returned`）显示
- [x] 3.3 看板「退卖家」卡 footnote 与新口径对齐

## 4. 验证

- [x] 4.1 `D:/develop/flutter/fvm/versions/3.47.1/bin/flutter.bat analyze`（app 目录）
- [x] 4.2 `flutter test`（全量，625+ 用例）
- [x] 4.3 grep 复查 `refundReceived` 的所有使用点，确认买家退货未被波及
- [x] 4.4 `openspec validate seller-return-loss-basis`

## 5. 归档

- [x] 5.1 `openspec archive seller-return-loss-basis`，delta 合进 `openspec/specs/stock-bucket/spec.md`

## Seam（测哪些 public 边界）

- `ItemRepository.markReturnedToSeller`：写入口行为（状态、退款落库、拒绝非风险库/超额退款）——已覆盖，新增「没有到账参数」由签名删除自然保证。
- `ItemDetail.toProfitLine()` + `ProfitLine.profitCents`：口径的唯一出口，抓住「退款恒冲减」与「费用进亏损」；漏掉的是 UI 展示（详情页/看板卡），本轮不加 widget 测试（现有测试也没有覆盖这两处文案）。
- `ProfitCalculator.aggregate`：抓住 `closedLossCents` 与 `lossCount` 是否把这单算进亏损。
