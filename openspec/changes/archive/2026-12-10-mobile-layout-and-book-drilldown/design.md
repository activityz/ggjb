# Design — mobile-layout-and-book-drilldown

## Context

看 `proposal.md` 的 Why。与实现相关的现状：

- `item_list_page.dart` 的 `_ItemTile` 里，金额行是一个不分组的 `Row`：`_PriceTag(买) / _PriceTag(卖) / _PriceTag(本金) / 抵 / Spacer / 盈亏或占用`，段间固定 12dp。360dp 下可用宽度只有 244dp（360 − 卡片内外边距 24 − 缩略图 56 − 间距 12 − 卡片内边距 24），实测溢出 29px（小金额）到 180px（大金额）。
- 状态筛选条用 `FilterChip` + 默认 `showCheckmark`。M3 选中时在左侧插入对勾图标并相应加宽，标签中心相对 chip 中心右偏 10px（360dp 实测）。筛选行是 `ListView(scrollDirection: horizontal)`，两端 padding 16。
- 总类页净利卡的 `_Chip` 是纯展示 `Container`；同页「手机毛利 / 运营支出」两张 `_BucketCard` 已能通过 `onOpenBucket(index)` 切到对应 tab。
- 手机类页（`DashboardPage`）已有成熟下钻：`_openItems` 里 push 一个 `Scaffold(appBar, body: ItemListPage(initialFilter: ...))`，注释写明**不切 tab**的理由（tab 里的列表带用户自己的搜索与状态，被覆盖后找不回来）。
- `GradientText` 固定 `maxLines: 1` + `ellipsis`，净利位数多时会被截断。

## Goals / Non-Goals

- 目标：360dp 下金额永不溢出、永不被省略号吞掉；状态筛选条选不选中文字都在正中；总类页三颗胶囊能点且落点与数字同口径。
- 非目标：不动看板卡片的既有下钻、不改筛选弹窗、不引入自适应表格布局、不动宽屏（≥560 / ≥720）排版。

## Decisions

### D1. 价格行：左侧 `Wrap` 换行 + 右侧金额固定贴右

结构改为 `Row(crossAxisAlignment: end)`，左侧是 `Expanded(Wrap(spacing: 12, runSpacing: 4))` 装买 / 卖 / 本金 / 抵，右侧是不参与 flex 的金额 `Text`。

- 选它而不是「整体一个 Wrap」：整体 Wrap 会让盈亏/占用也参与换行，金额可能被换到第二行开头、不再贴右，扫列表时对不齐。
- 选它而不是「缩小字号 / 两行固定排布」：字号一改，列表里每行的价格视觉权重就不一致；固定两行会让只有两段价格的普通单子白白多占一行高度。
- 选它而不是「横向滚动」：金额被藏在屏外正是这次要修的问题。
- 右侧金额用 `kTabularFigures`，换行后仍右对齐，数字纵向对齐不抖。

### D2. 状态筛选条：关掉 chip 的对勾，用填充色 + 字重表达选中

`FilterChip(showCheckmark: false)`，并显式给 `selectedColor: p.accent.withValues(alpha: 0.14)`、`labelStyle` 选中 `accent + w600`、未选中 `textSecondary`。

- 选它而不是「自绘 segmented tab」：自绘要重写点击态、涟漪、无障碍语义（`FilterChip` 自带 selected 语义），而 8 个状态在 360dp 下本来就放不下、仍需横向滚动，收益不成比例。
- 选它而不是「把对勾移到右侧」：位置换了，偏移仍在，只是从右偏变成左偏。
- 选中态辨识度靠填充底色 + 字重 + 字色三件套，去掉对勾也不会认错。

### D3. 总类页胶囊：已卖出 / 未卖出 push 明细，运营切 tab

- `已卖出 N` → `ItemListPage(statuses: {sold, completed})`；`未卖出 N` → `ItemListPage(statuses: {inStock, listed})`。两组必须与 `ProfitCalculator` 的自增口径逐字一致：`soldCount` 只在 `sold`/`completed` 分支自增，`activeCount` 只在 `ProfitKind.asset`（即 `inStock`/`listed`）自增。**不能把 `returned` 塞进未卖出**——它是 `returnCycle`，会另计。
- `运营 ¥X` → `widget.onOpenBucket(2)`：它就是运营类页本身，push 一个副本会形成两层同名页。
- push 明细时带 `dateField/range = _filter`（总类页当前时间段），与看板 `_openItems` 同一做法；标题用「已卖出」/「未卖出」。
- 组装 `Scaffold + AppBar + ItemListPage` 的这段代码在 `book_ui.dart` 加 `openBookItemList(...)` 供总类页使用；**看板的 `_openItems` 本轮不动**——它还有 `onlyLoss`、单状态、多状态三个分支，合并要改 4 个调用点，属于任务外重构。

### D4. 净利金额：量一遍自然宽度再收字号，而不是 `FittedBox`

`GradientText` 增加 `autoFit`（默认 false，只给净利大卡打开）：`LayoutBuilder` 里用 `TextPainter` 量出「原字号下的自然宽度」，放不下就按比例把 `fontSize` 收小（留 0.5% 余量防四舍五入又被省略），然后照常排版。

- 原计划的 `FittedBox(fit: scaleDown)` **不成立**：`RenderFittedBox` 先用 `constraints.loosen()` 排子节点，而 `Text` 在受限宽度下已经自己打了省略号并把尺寸压到上限，`FittedBox` 算出的缩放比永远是 1:1 —— 等于没修。这是本轮实测踩到的坑。
- 备选是加 `auto_size_text` 依赖（为一行字引一个包不值得）或改成两行显示（金额断行更难读）。
- 收字号而不是 `Transform.scale`：`Transform` 不改布局尺寸，父级仍按原宽度排版，等于把问题推到外层。

### D5. 360dp 冒烟：一个用例覆盖四页，只断言「无异常」

新建 `app/test/features/layout/mobile_360_layout_test.dart`：`tester.view.physicalSize = 360×780 × dpr 3`，依次 pump 总类页 / 手机类页 / 明细列表 / 运营类页，逐页 `takeException()` 断言为空。用固定 `pump` 次数而非 `pumpAndSettle`——粒子与骨架屏是常驻动画，settle 会超时（诊断阶段已踩过）。

## Risks / Trade-offs

- [换行让个别条目变高，列表高度不再整齐] → `runSpacing: 4`、段间距不变，只有真放不下时才换行；普通两段价格的单子高度不变。
- [去掉对勾后选中态变弱] → D2 的三件套；亮色主题下 `accent` 压深过一档，对比度够。若仍嫌弱，后续可加左侧竖条，本轮不做。
- [`FittedBox` 在极端金额下把字缩得过小] → `scaleDown` 只缩到放得下为止；金额上限（十万元级）下缩小幅度 ≤ 20%。
- [冒烟用例被动画/平台差异搞成偶发红] → 只断言异常为空、不比对像素；不引入 golden。
- [下钻后条数与胶囊数字不一致（已有数据里 `returned` 归在 returnCycle）] → `未卖出` 严格用 `{inStock, listed}`，与 `activeCount` 同源；测试里用混合状态夹具锁死。

## Migration Plan

纯前端改动，无表结构、无同步协议、无 Excel 列变更，不需要迁移与回滚脚本。回滚即按文件还原（`item_list_page.dart` / `total_book_page.dart` / `gradient_text.dart` / `book_ui.dart`）。

## Open Questions

- 看板 `_openItems` 与新增 `openBookItemList` 的合并，留待后续单独 change 处理（不阻塞本次）。
