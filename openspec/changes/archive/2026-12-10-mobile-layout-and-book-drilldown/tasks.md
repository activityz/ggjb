# Tasks — mobile-layout-and-book-drilldown

TDD：每个切片先写红用例（`app/test/` 下，用 3.47.1 绝对路径跑），再写最小实现。

## 1. 明细条目金额行（seam：ItemListPage 渲染结果）

- [x] 1.1 写红用例：360×780 下渲染「买入 12,800 + 699 包装费的在库单」，断言 `takeException()` 为空且「本金」「占用」两段 rect 都落在屏内（`right <= 360`）
- [x] 1.2 改 `_ItemTile` 价格行为 `Row(左侧 Expanded(Wrap) + 右侧金额固定贴右)`，让 1.1 转绿
- [x] 1.3 补一个「十万元级 + 本金 + 盈亏」的用例，锁住换行后右侧金额仍完整、不省略
- [x] 1.4 手工核对普通两段价格（买 / 卖 + 盈亏）的条目高度未变化

## 2. 状态筛选条文字居中（seam：ItemListPage 的筛选 chip 几何）

- [x] 2.1 写红用例：默认选中「全部」时，文字中心与 chip 中心水平偏差 ≤ 1dp；未选中的「在库」同样 ≤ 1dp
- [x] 2.2 `FilterChip` 关掉 `showCheckmark`，并给 `selectedColor` / `labelStyle`（选中 accent + w600，未选中 textSecondary），让 2.1 转绿
- [x] 2.3 点选用例：点「在库」后两颗 chip 文字仍居中；组合标签（多状态）用例不回归

## 3. 总类页三颗胶囊可下钻（seam：TotalBookPage 的点击与跳转目标）

- [x] 3.1 写红用例：混合夹具（2 已卖出 + 1 已到账 + 2 在库 + 1 在库带费用），点「已卖出 3」后出现 ItemListPage 且列表 3 条、不含在库单
- [x] 3.2 写红用例：点「未卖出 N」后列表筛选为 {在库, 已上架}，条数等于 `activeCount`，不含已卖出/已到账
- [x] 3.3 写红用例：点「运营 ¥X」触发 `onOpenBucket(2)`（探针回调），不 push 新页
- [x] 3.4 写红用例：总类页筛选改成某时间段后下钻，列表沿用同一 `dateField/range`（通过 ItemFilter 相等或列表条数间接断言）
- [x] 3.5 在 `book_ui.dart` 加 `openBookItemList(context, title, statuses, filter)`，`_Chip` 支持 `onTap`，接上三颗胶囊，让 3.1–3.4 转绿

## 4. 净利金额窄屏自适应（seam：GradientText / TotalBookPage 的净利大卡）

- [x] 4.1 写红用例：净利十万元级 + 360dp，断言大卡上的金额文本无省略号且宽度不超过卡片内可用宽度
- [x] 4.2 给 `GradientText` 加 `autoFit`（`FittedBox(scaleDown, centerLeft)`），只给净利大卡打开，让 4.1 转绿

## 5. 360dp 四页冒烟

- [x] 5.1 新增 `app/test/features/layout/mobile_360_layout_test.dart`：总类页 / 手机类页 / 明细列表 / 运营类页逐个 pump，断言每页 `takeException()` 为空
- [x] 5.2 用同一夹具跑通既有用例，确认无新红

## 6. 验收

- [x] 6.1 `D:/develop/flutter/fvm/versions/3.47.1/bin/flutter.bat analyze` → `No issues found!`
- [x] 6.2 `D:/develop/flutter/fvm/versions/3.47.1/bin/flutter.bat test` → 全绿、无 skip
- [x] 6.3 `openspec validate mobile-layout-and-book-drilldown --strict` 通过
- [x] 6.4 汇报里贴红→绿证据（每条用例先红后绿的输出摘要）与改动清单
