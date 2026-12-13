# Design

## Context

见 `proposal.md`。现状要点（读码 + 实测数据得到）：

- `ProfitLine.profitCents` 的 `ProfitKind.purchaseReturn` 分支是 `(refundReceived ? refundCents : 0) - totalCostCents`（`app/lib/domain/profit.dart:129`）。退款未勾到账 → 退款按 0 → 亏损 = 全额成本。
- 库里的真实一单：`items.refund_cents = 99900`、`buy_price_cents = 99900`、`refund_received = 0`、一条 9900 分的买入运费，看板「退卖家」显示 −¥1098。
- `markReturnedToSeller` 在写入口强制 `refundCents <= buyPriceCents`，所以「退款 − 买入」恒 ≤ 0，亏损不会因为退款冲减变成收益。
- `refund_received` 列同时被**买家退货**（`markReturned`）使用，那里的语义是「我们把钱退给买家了没有」，与本条无关。

## Goals / Non-Goals

**Goals**

- 退卖家亏损口径 = `(买入 − 退款) + 费用 + 售后`，退款恒按录入金额计。
- 录入与详情都不再出现「到账」概念。

**Non-Goals**

- 不动买家退货（`ItemStatus.returned` / `ProfitKind.returnCycle`）的口径与到账勾选。
- 不改数据库 schema、不改同步协议（`refund_received` 列保留）。
- 不迁移历史数据：口径改了，老记录按新口径重算即可。

## Decisions

**D1：公式写在 `profit.dart` 一处，去掉 `refundReceived` 门控。**

`case ProfitKind.purchaseReturn: return refundCents - totalCostCents;`

`totalCostCents` 已经等于「买入 + 费用 + 售后」，所以这就是 `(买入 − 退款) + 费用 + 售后`。既然 `refund ≤ buy` 被写入口保证，结果恒 ≥ 0 的补集（即损益 ≤ 0），不需要额外 `max(0, …)`；结果是 0 时 `profit < 0` 判定自然不计入亏损单数。

被否：在 UI 层算 `max(0, buy - refund)` 再拼费用——利润口径必须只有一处实现（`profit.dart` 文件头注释的硬约束），UI 自己算就会出现两套数。

**D2：`markReturnedToSeller` 去掉 `refundReceived` 参数，写库固定 `Value(true)`。**

保留写 `true` 是为了让「退款已到账」在数据层也成立，避免以后有人读这一列时看到 `false` 又去加门控。被否：直接删列——买家退货还在用，删列要升 schema v12 并处理两端同步，代价与收益不成比例。

**D3：历史行不迁移。**

库里 `refund_received = 0` 的已退卖家商品，公式不再读这一列，重算即生效（那台机器 −¥1098 → −¥99）。被否：跑一次数据订正脚本——公式本身已经不看这一列，订正只是把冗余位改成 `true`，不改任何金额，收益为零。

**D4：`ProfitLine.refundReceived` 字段保留。**

买家退货仍在用（`returnCycle` 的净现金口径依赖它）。只删 `purchaseReturn` 分支对它的读取。

## Risks / Trade-offs

- [口径变化会让历史「退卖家」金额变大（少亏）] → 属于用户明确要求的修正；归档 spec 时同步更新 `stock-bucket` 契约文本，避免下一个人照旧口径写代码。
- [「只有退款比买入少才算亏损」在带费用时不成立] → 用户已确认「要加上运费等费用」，所以带费用时仍会有一笔小额亏损；spec 里写明这一条，避免以后误判为 bug。
- [漏改其他读 `refundReceived` 的 UI] → 详情页「退款到账」一行对 `returnedToSeller` 隐藏，对 `returned` 保留；用 grep 复查所有 `refundReceived` 使用点。

## Migration Plan

1. 改 `profit.dart` 公式与注释。
2. 改 `markReturnedToSeller` 签名与写库值；改调用点（详情页）。
3. 改详情页弹窗与展示。
4. 改测试（口径断言 + 删「未到账」用例 + 加「退款 = 买入」两个用例），跑 `flutter test` 与 `analyze`。
5. 归档 change，delta 合进 `openspec/specs/stock-bucket/spec.md`。

回滚：公式与 UI 都是纯代码改动，`git revert` 该提交即可；数据库没有 schema 变更，回滚后旧口径能直接读新数据（`refund_received = true` 的行按旧口径算也等于全额退款）。

## Open Questions

（无）
