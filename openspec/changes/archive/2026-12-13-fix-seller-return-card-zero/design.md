# Design

## Context

`profitSummaryProvider`（`app/lib/app/providers.dart:333`）拿到 `ProfitCalculator.aggregate(lines)` 之后，为了挂运营成本和售后现金，连续调用两个 `with*` 方法重建汇总对象。两个方法都是手写全字段构造，漏了 1.12.0 新加的四个退卖家字段；`ProfitAggregate` 构造函数给它们默认 0，于是看板读到 0。

## Goals / Non-Goals

**Goals**：两个 `with*` 方法保住所有既有字段；有测试盯着，下次加字段不会再漏。

**Non-Goals**：不动口径、不动 `ProfitSummary`、不重构 `ProfitAggregate`。

## Decisions

**D1：只在两个 `with*` 里补四个字段。**

```dart
sellerReturnCount: sellerReturnCount,
sellerReturnProfitCents: sellerReturnProfitCents,
sellerRefundCents: sellerRefundCents,
sellerReturnExpenseCents: sellerReturnExpenseCents,
```

被否：改成「`with*` 内部用 `copyWith` 泛化」——`ProfitAggregate` 没有 `copyWith`，临时造一个等于重写半个类，收益不抵风险。

**D2：测试分两层。**

- 单测（`profit_aggregate_test.dart`）：构造一个退卖家行 → `aggregate` → `withOperatingCost` → `withAfterSaleCash`，断言四个字段不变。这层直接抓住「with* 丢字段」这个根因。
- widget 测（`seller_return_card_test.dart`）：pump 看板，断言「退卖家」卡显示 `1 单 · 退款 ¥900`。这层抓住用户看到的现象。

被否：只写 widget 测——它会被卡片布局改动打碎，而且说不清是哪一层丢的。

## Risks / Trade-offs

- [以后再加字段还会漏] → 单测断言的是具体字段，新字段要自己加断言；这是 Dart 无默认 `copyWith` 的固有代价。
- [卡上还有别的字段可能同样丢] → 本轮只修退卖家；`returnExpenseCents` 等其余字段两个方法都传了，已核对。

## Migration Plan

改代码 → 跑 `flutter test` / `analyze` → 热重启开发版核对卡片 → 归档。

## Open Questions

（无）
