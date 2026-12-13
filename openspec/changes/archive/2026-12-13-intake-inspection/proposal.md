# intake-inspection

## Why

收货入库前那 15 项验机（外观、关于本机、重启记录、气密性、抹除还原、主板测试……）现在全靠脑子记：验完哪几项、有没有拍图留证、是谁验的、有没有人复核，库里一条记录都没有。后果是几天后才发现某台机器当时漏测了某项，而它在列表里和验干净的机器长得一模一样。

两台人验机不等于两个人各自验一遍：如果二审只是"看一下一审的记录再签个字"，第二道就形同虚设。这次把验机拆成**一审、二审两轮同等完整的验机**——各自独立填 15 项、各自留附件、各自用本人密码签名，**两轮结论完全一致才允许入库**，不一致就卡住，直到两人都认可同一份结论。

## What Changes

- **两轮都是完整验机**：一审、二审各自独立记录 15 项结论与附件，互不预填；二审人提交前 MUST NOT 看到一审结论（避免照抄）
- **两轮结论必须完全一致才允许入库**：二审提交时逐项比对，有任何一项不一致 → 拒绝入库并列出差异项，可在二审页就地重核，或整单退回一审重验（退回**不清空**二审已填的结论与附件，只作废签名）
- 新增入库状态三态：`待一审`（退回重验用）/ `待二审` / `已入库`；老数据一律「已入库」
- **签名 = 选人 + 输本人 4 位密码**：密码错不落库；未设密码的人不出现在签名候选里
- 新增 `staff` 表：人员（内置 明 / 慈 / 浩，可增删改）+ 每人密码的加盐哈希；**密码只在设置页「人员与密码」维护**
- 新增 `inspections` 表，带 `stage`（first / second）：同一商品同一项有两行，分别是两轮各自的结论
- `attachments` 追加 `step_key`（属于哪一项）与 `stage`（属于哪一轮）：两轮的图片/视频/文件各自留档，单文件 50MB 上限
- 新增 `items.stock_bucket`（正常库 / 风险库，非字典，必填）：默认由**两轮一致的结论**推导，二审签名后定稿；人工偏离需二次确认
- **只有「已入库 + 正常库」的商品能上架 / 卖出**：待一审、待二审、风险库一律拒绝；风险库要卖，只能重新验机并让两轮重新一致、二审签名后回到正常库
- **风险库 = 待退货给卖家**：详情页提供「退货给卖家」，记录退款（0–买入价）、是否到账与备注；退货后是独立的「已退卖家」状态，亏损口径「退款 − 买入 − 费用 − 售后」计入「了结亏损」；看板上「退卖家」与买家退货的「退货退款」是两张各自计数的卡
- 库在一审阶段只读（按一审结论推导），二审定稿时才可改；已入库商品的库不可直接改写
- **改动验机结论或附件必须重新签名**（含待二审阶段），只改价格/备注不弹签名
- 已入库后改验机结论或附件 → 退回「待二审」并自动下架（仅对在库 / 已上架；已卖出等历史记录不倒退）
- 详情页可按一审 / 二审分别查看两轮结论与各自附件；两轮签名时间精确到时分秒；列表页加「待二审」筛选与「待二审 / 风险库」标识
- 分类固定为「手机」且不可改（历史其他品类原样保留）；未走完两轮的商品显示「未入库」而不是「在库」；验机附件可预览（图片应用内看，视频/文件可导出或用系统程序打开）
- 已入库后**一审、二审可以各自单独再改**：改一审 → 退回待二审；改二审 → 与一审一致就保持已入库并刷新签名，不一致就退回待二审
- Excel 商品表加「库 / 入库状态 / 一审人 / 二审人」四列；旧文件缺这些列时保留库内原值
- **BREAKING（同步层面）**：`schemaVersion` 10 → 11，两端都必须升到 v11 才能互相合并

## Capabilities

### New Capabilities

- `intake-inspection`：手机入库前的 15 项验机、两轮独立验机与签名、两轮一致才入库的判定、状态机与退回规则、每轮附件
- `stock-bucket`：库（正常库 / 风险库）的必填、按两轮一致结论推导、二审定稿与二次确认，以及列表 / 详情 / Excel 的呈现
- `staff-credentials`：人员名单、每人的 4 位密码、密码的设置 / 修改 / 重置、签名校验规则

### Modified Capabilities

（无。`data-integrity`、`dict-management`、`item-list-layout`、`test-infrastructure` 的行为契约不变；`ledger-buckets` 指账本，与本次的「库」不是同一概念。）

## Impact

- 数据层：`data/db/tables.dart`（items 六列、`inspections` 带 stage、`staff`、attachments 两列）、`data/db/app_database.dart`（v11 迁移）、`domain/enums.dart`（`StockBucket` / `IntakeStage` / `InspectionStage` / `InspectionResult` / `AttachmentRole.inspection`）
- 新增：`domain/inspection_steps.dart`、`domain/staff_pin.dart`、`domain/intake_rules.dart`（必填 / 两轮一致 / 签名人不同 / 退回判定）、`data/dao/inspection_dao.dart`、`data/dao/staff_dao.dart`、`features/inspection/inspection_page.dart`、`features/inspection/rounds_diff_sheet.dart`、`features/staff/staff_page.dart`
- 写入口：`data/repo/item_repository.dart`（`ItemDraft` 六字段、`save` 带两轮记录与签名、单事务、售卖准入）
- 界面：`features/item_edit/item_edit_page.dart`、`features/item_detail/item_detail_page.dart`、`features/item_list/item_list_page.dart`、`features/settings/settings_page.dart`
- 同步：`sync/merge.dart`、`sync/sync_controller.dart` 的表清单加 `inspections`、`staff`
- 表格：`data/exchange/excel_rows.dart` / `excel_export.dart` / `excel_import.dart`（四列 + 旧文件缺列保留）
- 依赖：`crypto` 从传递依赖提为直接依赖（版本不变），用于密码加盐哈希
- 不影响：利润口径、看板统计、二维码、打印、保修卡
