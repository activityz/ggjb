# Tasks

## 0. Seam 与测试边界（编码前先确认）

- [x] 0.1 报备本变更要测的 public 边界：三类汇总（`profitAggregateProvider` + 运营分组合计）、四个页面（总类 / 手机 / 运营 / 设置）的 widget 行为、导航切换；明确不测视觉密度、粒子动效与真实库数据。验证：用户在本文件确认后再写第一个测试（TDD：先红后绿，一次一个切片）
- [x] 0.2 结构不变门禁：编码期间任何涉及表 / 列 / `schemaVersion` / 同步协议的改动，一律先停下写影响说明交用户决定。验证：`git diff --stat app/lib/data/db/` 为空，`schemaVersion` 仍为 7

## 1. 汇总层（只取数，不新增算术）

- [x] 1.1 新增三类汇总 provider：总类（手机毛利 / 运营支出 / 净利）、手机类（回款 / 已售成本 / 已售单杂费 / 毛利 / 在库占用）、运营分组（细项 → 笔数 + 金额）。全部从既有 `ProfitAggregate` 与 `OperatingDao` 取数，不在 UI 层做加减。验证：单测（内存库固定数据）断言 1,397.81 / 3,912.50 / −2,514.69
- [x] 1.2 运营细项分组：房租 / 水电 / 推广 / 包装耗材 / 工具 / 吃饭 / 出行 / 其他。验证：单测断言「各分组小计之和 == 总合计」；未在上述细项内的 kind 归入「其他」

## 2. 导航骨架

- [x] 2.1 `home_shell.dart` 改为四项：总类 / 手机 / 运营 / 设置，标题与 `_pages` 同步；index 0 为总类页。验证：widget test 断言四个 label 存在、点第 2/3 项切换 `IndexedStack.index`
- [x] 2.2 把明细页的「记一笔」入口抽成公共 `openItemEditor(context, ref, {Item? item})`，手机类页与明细页共用。验证：widget test 在手机类页点 FAB 能打开编辑页；`grep` 确认没有第二份复制实现

## 3. 总类页（新）

- [x] 3.1 三行损益表：手机毛利（1,397.81）/ 运营支出（3,912.50）/ 净利（−2,514.69），每行右侧箭头；底部脚注「在库 15 台 · 占用 66,908.29，不算费用」。验证：widget test 断言三行金额与脚注文案
- [x] 3.2 下钻用切 tab：点手机毛利 → index 1，点运营支出 → index 2，不 push 新路由。验证：widget test 断言 index 变化且 `Navigator` 栈深不变
- [x] 3.4 总类页视觉打磨（用户反馈「太单调」）：净利做成渐变发光大卡 + 已卖出/未卖出/运营三颗胶囊；手机毛利与运营支出改成并排账本卡（图标 + 金额 + 说明 + 箭头）；加一条「毛利 vs 运营支出」占比条与在库脚注；卡片错峰入场。验证：widget test 数字与下钻不变，`analyze` 0 issue
- [x] 3.3 时间段筛选沿用 `DashboardFilter`（全部时间 / 本月 / 上月 / 最近 7 天 / 今年 / 自定义）。验证：widget test 切到「本月」后三行金额按区间重算（用固定夹具）

## 4. 手机类页（由 dashboard 拆分）

- [x] 4.1 汇总头五项：回款 / 已售手机成本 / 已售单杂费 / 毛利 / 在库占用；下方保留「平均每单利润 / 已实现利润率」两项指标（design 开放问题已定为保留）。验证：widget test 断言五项金额
- [x] 4.2 状态胶囊（已卖出 / 待收 / 未卖）与明细入口：胶囊下钻仍走 `ItemListPage`，条目数与胶囊数字一致；「全部明细」push 列表页。验证：widget test 断言 N 条 == 胶囊数字（沿用 `dashboard-drilldown` 场景）
- [x] 4.3 手机类页不出现分类 / 渠道筛选入口。验证：widget test 断言页面上查不到「分类」「渠道」筛选控件

## 5. 运营类页（改造）

- [x] 5.1 去掉 `AppBar` 返回键，作为导航页；顶部保留时间段筛选。验证：widget test 断言页面无 `BackButton`，时间筛选可用
- [x] 5.2 列表上方加「按细项分组小计」区块（分组名 / 笔数 / 金额），点击分组可筛出该组明细。验证：widget test 断言分组行金额，点分组后列表只剩该细项

## 6. 清理旧看板

- [x] 6.1 移除看板上的分类 / 渠道排行 UI 引用（`categoryStatsProvider` / `platformStatsProvider`），`StatDao` 与 provider 保留不删。验证：`grep` 页面目录无这两个 provider 引用；`flutter analyze` 无 unused 告警
- [x] 6.2 更新受影响的既有测试（`dashboard_page_test.dart`、`widget_test.dart`、运营页测试），使其匹配四页结构。验证：`flutter test` 全绿

## 7. 验证与文档
- [x] 7.1 运行 `D:\develop\flutter\fvm\versions\3.47.1\bin\flutter.bat analyze`，零 error。验证：贴出命令与结果摘要
- [x] 7.2 运行 `...\flutter.bat test`，全部通过（含 3.1–5.2 新增用例）。验证：贴出通过数与关键用例名
- [x] 7.3 热重载核对：开发版切到总类 / 手机 / 运营三页，数字与旧看板一致（手机毛利 1,397.81、运营 3,912.50、净利 −2,514.69），并留截图。验证：截图 + 三页对照记录
- [x] 7.4 `docs/agent/memory.md` 增补「三类账本口径」小节（归口规则、三行公式、分类不参与账目）。验证：文件 diff
- [x] 7.5 兼容性验证：用 `dist/data/ggjb.sqlite` 的副本在新版本里启动，`PRAGMA user_version` 仍为 7、日志无迁移执行、42 单与 36 笔运营成本原样可读。验证：sqlite 命令输出 + 三类数字截图

## 8. 第二轮反馈（2026-12-09 下午）

- [x] 8.1 「卖货回款」改为「已收货款」且只算已到账，「单件杂费」改为「总杂费」；毛利 = 已收货款 − 手机成本 − 总杂费（`received*` 字段）。验证：dashboard 测试按 2 单 sold + 1 单 completed 断言 1,200 / 1,000 / 200
- [x] 8.2 修「今天的数据筛不到」：明细时间筛选默认「买入或卖出」（`DateField.both`，DAU 层 OR 条件），两处筛选弹窗加「今天」。验证：`date_filter_test` 两条（both 能筛到今天买入的在库单，sell 不能）
- [x] 8.3 运营页合计改成大卡（总费用 + 笔数 + 渐变数字），分组前加「按细项」小标题。验证：operating 测试全过、analyze 0 issue
