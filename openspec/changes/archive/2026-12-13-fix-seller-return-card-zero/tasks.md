# Tasks

## 1. 先红

- [x] 1.1 新增 `app/test/domain/profit_aggregate_test.dart`：退卖家行 → `aggregate` → `withOperatingCost` → `withAfterSaleCash`，断言 `sellerReturnCount / sellerReturnProfitCents / sellerRefundCents / sellerReturnExpenseCents` 不被清零
- [x] 1.2 新增 `app/test/features/dashboard/seller_return_card_test.dart`：pump 看板，断言「退卖家」卡显示 `1 单 · 退款 ¥900`
- [x] 1.3 跑这两个文件，确认先红

## 2. 转绿

- [x] 2.1 `ProfitAggregate.withOperatingCost` 补四个退卖家字段
- [x] 2.2 `ProfitAggregate.withAfterSaleCash` 补同样四个字段
- [x] 2.3 两个文件转绿

## 3. 验证

- [x] 3.1 `flutter analyze`
- [x] 3.2 `flutter test` 全量
- [x] 3.3 热重启开发版，截图核对「退卖家」卡变成 2 单 / −¥109

## 4. 归档

- [x] 4.1 `openspec archive fix-seller-return-card-zero`
