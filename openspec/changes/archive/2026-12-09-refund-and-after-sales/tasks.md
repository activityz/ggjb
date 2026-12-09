# Tasks

## 11. 整体检查修复（P1/P2，2026-12-09）

- [x] 11.1 Excel 商品表加退款四列（退款金额/到账/退货日期/备注）；旧「成交轮次」文件导入用最新 returned 轮回填商品退款
- [x] 11.2 移除所有 `sale_cycles` / `cycle_id` 写入（markSold/markReturned/markScrapped/backToStock/markCompleted/save/_ensureCycleId/addAfterSale/restoreItem）；旧表 28 条保留为历史，不再新增
- [x] 11.3 在库/在架售后进在途与售后卡；退货详情显示退款金额/到账/日期/备注；在途下钻显示本金
- [x] 11.4 504 条测试全绿；`flutter analyze` 零问题；开发版已重启

## 10. v10 商品级退货退款（用户选 C，2026-12-09）

- [x] 10.1 `items` 加 `refund_cents / refund_received / returned_at / return_note`；`schemaVersion=10`；迁移把当前已退货商品的最新 v9 returned 轮退款搬回商品；备份 `.bak-v9-*` + `.v10-backup`
- [x] 10.2 `ProfitLine` / `ItemDao` 商品级：卖出 = 卖价 −（买入+所有费用+售后）；退货 = 净退款 − 售后，成本在途；报废 = −成本
- [x] 10.3 仓储：`markReturned` 写 items 退款字段；卖出/报废/回库清零；退款默认卖价、sold 也可退
- [x] 10.4 UI：去成交轮次、轮次下拉、轮次标签；退货页/售后页商品级；看板「N 单亏钱」
- [x] 10.5 Excel 三张表（商品/费用/售后），去成交轮次 sheet 与轮次列；设置文案
- [x] 10.6 测试 504 通过；`flutter analyze` 零问题；开发版已重启（v10 迁移）

## 0. v8 已落地（历史，不再改）

- [x] 0.1 `returns` / `after_sales` 两表与 v8 迁移
- [x] 0.2 退货弹窗、售后录入、两张卡、迁移测试
- [x] 0.3 `merge.dart` 表清单加两张表

## 1. v9 schema 与迁移（先红后绿）

- [x] 1.1 迁移测试：造 v8 库（1 商品 + 1 费用 + 1 退货 `refund>0/was_received=0`），用 v9 打开；断言 `sale_cycles` 存在、旧退货变 `returned` 轮且 `was_received=1`、sold/completed 补当前轮、费用 `cycle_id` 为空、行数金额不变、同级 `.bak-v8-*`。验证：`flutter test test/data/migration_v9_test.dart` 先红
- [x] 1.2 `tables.dart` 加 `SaleCycles`，`Expenses`/`AfterSales` 末尾加 `cycleId`；`schemaVersion=9`；`onUpgrade` 建表/加列/回填/删 `returns`
- [ ] 1.3 备份失败路径：只读目录时抛错且不迁移（单测）—— 待补；Windows 只读目录单测不稳定，当前由 `main.dart` 捕获后停在错误页
- [x] 1.4 `merge.dart` 表清单换 `sale_cycles`，`markTablesUpdated` 同步

## 2. 轮次生命周期（仓储）

- [x] 2.1 `markSold` 开轮（seq = max+1，status sold）
- [x] 2.2 `markCompleted` 把当前轮置 completed；`unmarkCompleted` 退回 sold
- [x] 2.3 `markReturned` 结轮：completed → 退款 0..卖价、was_received=true；sold → 退款恒 0、was_received=false；备注落库；非 sold/completed 抛错
- [x] 2.4 `markScrapped` / `backToStock`：报废开/结报废轮，取消成交结 `cancelled` 轮，回库清卖价
- [x] 2.5 测试：同一件两轮卖出 → 2 条轮次；退货后再卖 seq=2；取消成交 round-trip

## 3. 费用与售后的轮次归属（可查）

- [x] 3.1 `ExpenseDraft` / `_ExpenseEditRow` 带 `cycleId`；保存时新行按侧与状态归轮，老行保留原值
- [x] 3.2 `addAfterSale` 自动挂当前轮；无轮次时为空
- [x] 3.3 编辑页每行显示「第 N 轮 / 商品底价」；详情页费用按轮次分组，每笔可展开看金额/种类/日期/备注
- [x] 3.4 测试：第 2 轮加手续费只改第 2 轮；在库整备费进底价；迁移老费用显示商品底价

## 4. 利润聚合（领域）

- [x] 4.1 `ProfitLine` 加 `kind`（sale/return/asset）、`seq`、轮次字段；`profitCents` 按 kind 分支
- [x] 4.2 汇总：settled/unsettled/return/scrapped/cancelled；`totalProfit = 四者之和`；`closedLoss` 只收负数；在途含 returned
- [x] 4.3 测试：全额退货只亏本轮费用；部分退款 450；两轮底价只扣一次；退货净赚不进亏损；卡片相加等于总利润

## 5. DAO 与查询

- [x] 5.1 `allProfitLines` 改为「轮次行 + 资产行」，底价只加在最终处置轮；日期按 D6
- [x] 5.2 `ItemWithExpenses` 带轮次与售后；`toProfitLine` 用当前轮
- [x] 5.3 `watchList` 批量附加当前轮/本轮费用，列表亏损列与筛选跟上新口径
- [x] 5.4 测试：跨月退货按退货月归集；在途不受区间影响；旧数据无轮次时兜底

## 6. 界面

- [x] 6.1 退货弹窗：sold 不显示退款输入、可勾「已到账」；completed 默认卖价、上限卖价；备注保存
- [x] 6.2 看板六卡：退货卡主数=轮次损益，明细退款/原收款/费用/笔数；在途含退货待处理；脚注写清视角卡
- [x] 6.3 退货明细页显示轮次损益与本轮费用；售后明细显示所属轮次
- [x] 6.4 详情页：轮次历史 + 按轮次分组的费用列表；已退货利润卡显示本轮损益与在途底价
- [x] 6.5 widget 测试：退货备注保存、sold 退货无退款、第 2 轮费用标签

## 9. 成本累计口径（用户 2026-12-09 明确）

- [x] 9.1 `ProfitLine` / `aggregate`：退货轮不扣费用；新增 `displayExpenseCents` 供退货卡/成本明细展示。
- [x] 9.2 `_currentLine` / `allProfitLines`：卖出/资产行用全部费用（所有轮次 + 底价），退货/取消行 `expense=0`、只带 display。
- [x] 9.3 退款默认卖价、可改；`sold` 也可退；仓储只校验 0..卖价，`wasReceived` 决定净现金。
- [x] 9.4 详情页「手机成本 + 每轮成本明细」；在途底价显示手机成本。
- [x] 9.5 更新利润/轮次/看板/退货/详情/Excel 测试；analyze + 全量 test + 重启开发版。

## 8. 审计修复（2026-12-09 只读审计后）

- [x] 8.1 `allProfitLines` 以轮次为唯一出行依据：latest 为 returned/cancelled 时只出资产行+该轮，不再按 item.status 二次出行；latest 为 sold/completed/scrapped 时出成交行，历史退货/取消各一条。测试：terminal item + returned latest 不出两条退货行；active item + completed latest 不丢收入。
- [x] 8.2 `softDeleteItem` 同步 tombstone `sale_cycles` / `after_sales`；`backToStock` 软删报废轮前把该轮费用/售后 `cycle_id` 置空（转底价）。
- [x] 8.3 统一“总利润”：头部「手机毛利」、总账「净利」改用 `summary.totalProfitCents`；设置「累计净到手」改用 `netAfterOperatingCents`；tooltip/口径文案同步。
- [x] 8.4 了结亏损下钻按“任一负轮”筛（`lossCents`），在途下钻加 `returned`；售后卡改用 `after_sales` 记录（按 `happenedAt`）聚合，与售后页同口径。
- [x] 8.5 退货明细行损益减本轮售后。
- [x] 8.6 `markCompleted` / `unmarkCompleted` 校验当前轮状态；`save` 的 returned 状态把 latest sold/completed 原地改为 returned（全退默认），不再丢成交。
- [x] 8.7 `backupBeforeUpgrade` 先读 SQLite header 的 user_version，>=9 不备份，备份名带实际版本。
- [x] 8.8 迁移补 scrapped 轮；`_currentLine` 的日期兜底 `closedAt`/`updatedAt`。
- [x] 8.9 Excel 导入缺 `轮次` 列时保留库内 `cycle_id`（用 `Value.absent()`），不再清空；新增轮次列与退货/售后 sheet 作为后续。
- [x] 8.10 `cycleSeqProvider` / `cycleExpenseTotalsProvider` watch `syncTick` 并在页面返回时失效。
- [x] 8.11 详情页新增「成交轮次」列表：每轮状态/日期/卖价/退款/本轮费用/本轮售后/损益。
- [x] 8.12 编辑页每笔费用加「轮次」下拉（商品底价 / 第 N 轮），历史费用可手动归轮；新费用按当前轮给默认值。
- [x] 8.13 Excel 闭环：「成交轮次」「售后」两张 sheet + 费用「轮次」列；`restoreItem` 新库导入还原轮次/退款/费用归属/售后；旧文件无列时保留 `cycle_id`。测试：`excel_roundtrip_test` / `item_restore_test`。

## 7. 收口

- [x] 7.1 `flutter analyze` 零 error
- [x] 7.2 `flutter test` 全绿
- [x] 7.3 真实库副本 v8→v9：备份生成、44 商品/费用/运营成本原样、4 条退货变 4 条轮次、金额对账
- [x] 7.4 `docs/agent/memory.md` 补轮次口径与 v9 迁移
- [x] 7.5 `openspec validate refund-and-after-sales` 通过
