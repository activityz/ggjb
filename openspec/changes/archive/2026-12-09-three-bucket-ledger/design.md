# Design

## Context

现状（见 proposal.md - Why）：首页是「看板」，里面混着 5 张指标卡（总利润 / 已到手 / 未到手 / 待收 / 了结亏损 / 在途占用）、一行「运营成本已扣」小字，以及按分类、按渠道两列盈亏排行。左侧导航是「看板 / 明细 / 设置」。

数据侧已经天然分好三类：`items`（商品买入价 / 卖出价）、`expenses`（挂在商品上的费用）、`operating_costs`（不挂商品的运营成本）。`ProfitAggregate` 已有 `netAfterOperatingCents`，`operatingTotalProvider` 已在算区间合计 —— 也就是说三类口径的数据能力已经具备，缺的是**页面结构与归口规则**。

## Goals / Non-Goals

**Goals**
- 导航与页面按三类账本重组：总类 / 手机 / 运营
- 每类的构成、计算规则写死在 spec，界面只做展示与下钻
- 现有数字一分不变（A 决策：生活开销全额计入运营）

**Non-Goals**
- 不改表结构、不升 `schemaVersion`、不动同步协议
- 不做「经营 / 生活」二级分账，不做机型聚合，不做报表导出改动
- 不重做视觉皮肤，沿用现有 `GlassCard` / 调色板 / 骨架屏

## Decisions

### D1 归口由「数据落在哪张表」决定，不新增 `book` 列

手机类 = `items` + `expenses`，运营类 = `operating_costs`，总类只做减法。
备选「给 `operating_costs` 加 `book` 列」被否：那是为「经营 / 生活分账」准备的，而 A 决策已经放弃这个区分；加列要升 `schemaVersion`，同步会按版本拦截旧端（见 `docs/agent/memory.md` §11），代价与收益不匹配。
备选「分类名带前缀（经营·推广）」被否：把语义塞进显示文本，改名即改账，脆弱。

### D2 导航四项：总类 / 手机 / 运营 / 设置，总类占原来的首屏位置

`home_shell.dart` 的 `_titles` / `_pages` / `_destinations` / `_railDestinations` 同步改为四项：
- index 0 → 总类页（新，替代 `DashboardPage` 首屏）
- index 1 → 手机类页（由 `DashboardPage` 拆分而来，首屏是汇总，不是列表明细）
- index 2 → 运营类页（由 `OperatingCostPage` 改造，去掉返回键）
- index 3 → 设置页（不变）

备选「保留看板 + 额外加运营 tab」被否：看板继续存在就还是两套口径；备选「看板内用 Tab 切三类」被否：三类是账本层级，应该常驻在导航栏。

### D3 总类页 = 三行损益表 + 在库脚注

三行：手机毛利（可点 → 手机类页）、运营支出（可点 → 运营类页）、净利（只读，不点击）。
数字直接取 `profitAggregateProvider` 的 `netProfitCents` 与 `operatingCostCents`、`netAfterOperatingCents`，不新写算术（金额只在 `domain/profit.dart` 计算，遵守项目纪律）。
页面底部一行小字：「在库 15 台 · 占用 ¥66,908.29，不算费用」，避免把占用误读成亏损。

备选「保留 5 张指标卡」被否：指标不是账本，五张卡正是「乱」的来源；备选「先上图表」被否：口径没定死之前图表只会放大误解。

### D4 手机类页 = 汇总头 + 状态胶囊 + 明细入口

- 汇总头：回款、已售手机成本、已售单杂费、毛利、在库占用
- 状态胶囊（已卖出 / 待收 / 未卖）保留，下钻继续走现有 `ItemListPage`（带 `ItemFilter`），维持 `dashboard-drilldown` 的计数一致性约束
- 「全部明细」入口 push `ItemListPage`；FAB「记一笔」在手机类页保留
- 编辑入口从 `ItemListPage` 私有方法抽成 `openItemEditor(context, ref, {Item? item})`，两处共用，避免复制

不把 `ItemListPage` 直接塞进手机类页首屏：它是带 `Scaffold` 与搜索框的完整页，塞进 `IndexedStack` 会多出一层 Scaffold 与两套滚动控制器。

### D5 运营类页作为导航页

沿用 `OperatingCostPage` 的列表与编辑能力，改造三点：
- 去掉 `AppBar` 返回键（不再是 push 进来的页面）
- 顶部保留时间段筛选（复用 `DashboardFilter`）
- 列表上方加「按细项分组小计」：房租 / 水电 / 推广 / 包装耗材 / 工具 / 吃饭 / 出行 / 其他，各一行金额与笔数

分组只做展示聚合，不写回库、不改变分类字典。

### D6 移除分类 / 渠道排行

`categoryStatsProvider` / `platformStatsProvider` 从页面移除。`StatDao` 与 provider **保留不删**（导出与后续报表可能用到），只是 UI 不再引用；对应测试保留在 DAO 层，页面层断言改为「不存在分类排行区块」。

### D7 下钻用切 tab 而不是 push

总类页点「手机毛利」→ 把 `_index` 切到 1；点「运营支出」→ 切到 2。理由：三类是同级账本，push 会留下返回栈，用户按返回会退回总类，与「账本切换」的心理模型不符。

## Risks / Trade-offs

- [导航从 3 项改 4 项，`widget_test.dart` 与所有「看板」文案断言失效] → 全量替换 `_titles` 与导航断言，测试跟着页面结构改
- [明细页不再是导航项，记一笔变深一层] → 手机类页保留 FAB，并在汇总头给「全部明细」入口
- [移除排行后，想按渠道复盘的人没入口] → `StatDao` 与 provider 保留，后续可单独加回「按渠道」页
- [运营类页去掉返回键后，深链/弹窗返回逻辑要复查] → 运营页只从导航进入，不参与 `Navigator.push`；弹窗仍走 `showModalBottomSheet`
- [总类净利与旧「总利润」数字相同，容易被当成没改] → 页面文案明确写「净利 = 手机毛利 − 运营支出」，并在 spec 的 scenario 里钉住三个数字

## Migration Plan

- 无数据迁移：表结构、同步协议、商品分类字典都不动，42 单与 36 笔运营成本原样使用；`schemaVersion` 保持 7（真库 `PRAGMA user_version` 已是 7）
- 兼容性验证（实施后必须做）：用 `dist/data/ggjb.sqlite` 的副本在新版本里打开，`PRAGMA user_version` 仍为 7、不触发任何迁移；同一份库用旧版本（1.11.2）仍能正常打开并读出 42 单
- 结构变更门禁：若某条需求确实必须加列（例如以后要做「经营 / 生活」二级分账），先出影响说明（`schemaVersion` +1、双端必须同升、旧端同步会被拦、迁移与回滚脚本），由用户决定后再开新的 change
- 发布顺序：先发 Windows 端自用验证（开发版热重载即可），确认三类数字与旧看板一致后再打 Android 包
- 回滚：还原 `home_shell.dart` 与 `dashboard_page.dart` 即可，数据无副作用

## Open Questions

无。两个悬而未决的点已在写 tasks 时定案：

- 运营类页先不做「按月分组小计」，只保留时间段筛选（`tasks.md` 5.1–5.2）
- 手机类页保留「平均每单利润 / 已实现利润率」两项指标，放在汇总头下方一行（`tasks.md` 4.1）
