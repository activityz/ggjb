# Tasks

## 1. 领域层（先红后绿）

- [x] 1.1 在 `test/domain/profit_book_totals_test.dart` 先写失败用例：一单 sold（买 4,000、杂费 50、卖 4,500）→ `pendingProceedsCents = 450000`、`pendingBuyCostCents = 400000`、`pendingExpenseCents = 5000`、`pendingProfitCents = 45000`，且已收字段全为 0。验证：`flutter test test/domain/profit_book_totals_test.dart` 先红
- [x] 1.2 在 `ProfitAggregate` 补两个字段与 getter，`aggregate()` 的 sold 分支累加。验证：用例转绿，既有 closed/received 用例不回归

## 2. 手机类页两栏

- [x] 2.1 先把 `dashboard_page_test` 的汇总断言改成两栏：已收栏 4 项 + 待收栏 4 项，sold 那单的 4,500 / 4,000 / 50 / 450 出现在待收栏。验证：先红
- [x] 2.2 `_PhoneSummaryStrip` 改为并排两张卡（宽屏一行、窄屏堆叠），每张四行小表 + 标签 + 笔数。验证：用例转绿
- [x] 2.3 待收为 0 时两栏都显示、金额为 0 用次要色。验证：新增用例（全部已到账时待收栏 0）

## 3. 收口

- [x] 3.1 `flutter analyze` 零 error。验证：命令输出
- [x] 3.2 `flutter test` 全绿。验证：命令输出
- [x] 3.3 结构不变：`git diff --stat app/lib/data/db/` 为空、`schemaVersion` 仍 7。验证：命令输出
- [ ] 3.4 开发版热重启后，手机页能看到「已到账 / 待到账」两栏（当前待收为 0）。验证：你实机点一遍

## 4. 追加反馈（2026-12-09 傍晚）

- [x] 4.1 两栏首行改为全称「已收货款 / 待收货款」（不再缩写「货款」）。验证：dashboard 两栏用例
- [x] 4.2 在途占用提权：从指标卡提成独立横向大卡（台数 + 占用金额 + 可点进在库/已上架明细），「待收货款」指标卡删除（已由待到账栏覆盖）。验证：`看板剩下的卡都能点开明细` 用例（含在途占用大卡）
- [x] 4.3 合并模块：删除「已到手利润」「未到手利润」两张卡，两栏成为唯一利润口径；「了结亏损」保留并注明亏损已计入毛利。验证：`看板剩下的卡都能点开明细` 与两栏用例
