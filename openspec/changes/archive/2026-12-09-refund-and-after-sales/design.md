# Design

## Context

用户 2026-12-09 选 C：**轮次去掉，费用 / 退款纯商品级**。v9 的 `sale_cycles` 退役，
只保留为历史数据；退款只记当前商品这一次；历史退款不再单独保留。

## Goals / Non-Goals

**Goals**：手机成本 = 买入 + 所有费用；退货 = 净退款 − 售后，成本在途；卖出 = 卖价 −
手机成本 − 售后；退款默认卖价、可改；UI / Excel 不再出现轮次。

**Non-Goals**：不做分期退款、不做按轮分摊、不做跨商品分摊、不保留历史退款。

## Decisions

### D1 轮次退役

`sale_cycles` / `expenses.cycle_id` / `after_sales.cycle_id` 保留为历史列，代码不读不写；
`items` 加 `refund_cents / refund_received / returned_at / return_note`。v10 迁移把
「当前已退货」商品的最新 v9 `returned` 轮退款搬回商品，其余轮次不再使用。

备选「只去 UI、内部保留轮次记账」被否：用户要的是不再按轮次记账。
备选「回退 v8 `returns` 表」被否：用户接受历史退款不保留，不需要再维护一张历史表。

### D2 手机成本商品级

`手机成本 = 买入 + 所有费用`；退货只算 `(到账?卖价:0) − 退款 − 售后`，不扣费用；
`returned / inStock / listed` 时成本在在途；`completed / scrapped` 时一次扣。
费用 / 售后挂商品，不再有 `cycle_id` 归属。

### D3 退款默认卖价

退款默认 = 原卖价，可改到 0..卖价；`sold` 也可退；未到账时净现金 = `0 − 退款`。
再卖 / 回库 / 报废清零退款字段，历史退款不保留。

### D4 汇总

总利润 = 已到账 + 待到账 + 退货（净退款 − 售后）+ 报废 − 运营；`了结亏损` 只收负数，
是视角卡；在途 = 在库 / 在架 / 已退货的「买入 + 费用」。

### D5 Excel

三张表：商品 / 费用明细 / 售后；不再写「成交轮次」sheet 与「轮次」列；旧文件缺列兼容。

### D6 迁移 / 备份

`schemaVersion = 10`；迁移前备份 `.bak-v9-<时间戳>` + `.v10-backup`；`items` 四列；
`migrateLatestReturnToItem` 只搬当前已退货商品；失败停错误页。
