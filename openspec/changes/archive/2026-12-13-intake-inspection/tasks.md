# 任务

> 纪律：本清单按 TDD 排序，每个 seam 先红后绿；§2 开始前先确认 §0 的 seam 表。

## 0. Seam 报备（写第一个测试前确认）

| # | 被测 public 边界 | 位置 | 抓住什么 | 漏掉什么（本次不测） |
| --- | --- | --- | --- | --- |
| S1 | 纯函数：15 项常量、必填判定、两轮差异、二审人 ≠ 一审人、状态流转、默认库推导、密码哈希 | `lib/domain/inspection_steps.dart`、`lib/domain/intake_rules.dart`、`lib/domain/staff_pin.dart` | 15 条与顺序、详情原文关键句、差异项清单、状态机每种转移、哈希可校验且不可逆推 | 页面是否真的调用了它（S5–S7 兜底） |
| S2 | 迁移：`AppDatabase`（内存库） | `lib/data/db/app_database.dart` | v10→v11：`intake_stage` 全 `stocked`、`stock_bucket` 全 `normal`、`inspections` 带 `stage`、附件两列、内置三人无密码、重跑幂等 | 真机文件系统、WAL 并发 |
| S3 | DAO：`InspectionDao` / `StaffDao` | `lib/data/dao/*.dart` | 两轮记录互不覆盖、按三元组 upsert / 复活、按轮次读写、人员密码设置 / 校验 / 重置 | 并发写锁 |
| S4 | 写入口：`ItemRepository.save` / `submitSecondReview` / 售卖准入 | `lib/data/repo/item_repository.dart` | 两轮记录成套落库、失败回滚、不一致拒绝入库、退回二审内容保留只作废签名、只有「已入库 + 正常库」能卖 | 页面文案 |
| S5 | 编辑页 widget（真库 + ProviderScope） | `lib/features/item_edit/item_edit_page.dart` | 手机 15 项必填、一审签名、密码错不落库、改结论要重签、待状态商品不给卖 | 系统文件选择器（注入假选择器） |
| S6 | 验机页 / 二审页 widget | `lib/features/inspection/*` | 二审页 15 项为空且看不到一审、两轮一致才可提交、差异清单、退回一审重验 | 真实相册/相机、视频播放 |
| S7 | 人员与密码页 widget | `lib/features/staff/staff_page.dart` | 三人列出、4 位密码、改密码要旧密码、忘记由他人重置 | 密码强度与抗破解（明确非目标） |
| S8 | 列表页 / 详情页 | `lib/features/item_list/item_list_page.dart`、`lib/features/item_detail/item_detail_page.dart` | 待一审/待二审/风险库标识、两轮对照与差异标红、库待定显示建议值 | 真机像素级视觉 |
| S9 | Excel：`ExcelSchema` + 导出/导入 | `lib/data/exchange/*` | 四列往返、旧文件缺列保留、非法取值报行错、导入不清空验机 | Excel 样式与列宽 |

## 1. 数据层与领域

- [x] 1.1 `app/lib/domain/enums.dart`：新增 `StockBucket`（normal/risk）、`IntakeStage`（pending_first/pending_second/stocked）、`InspectionStage`（first/second）、`InspectionResult`（pass/fail）及 Converter；`AttachmentRole` 追加 `inspection`
- [x] 1.2 `app/lib/data/db/tables.dart`：`Items` 末尾追加 `stockBucket`（默认 `normal`）、`intakeStage`（默认 `stocked`）、`firstReviewer`、`firstReviewedAt`、`secondReviewer`、`secondReviewedAt`；`Attachments` 追加 `stepKey` / `stage`；新增 `Inspections`（id / itemId / stepKey / stage / result / 同步四列）与 `Staff`（id / name / pinSalt / pinHash / pinUpdatedAt / pinResetBy / builtIn / 同步四列）
- [x] 1.3 `app/lib/data/db/app_database.dart`：`schemaVersion` 10 → 11；`if (from < 11)` 按「items 六列 → attachments 两列 → 建两张表 → 索引 → 补种三人」顺序，全部幂等；`@DriftDatabase` 注册两张表；版本历史注释加 v11
- [x] 1.4 `app/pubspec.yaml`：`crypto` 提为直接依赖（版本沿用 lock，不新增下载）
- [x] 1.5 新增 `app/lib/domain/inspection_steps.dart`：15 条常量（key / 简写标题 / 详情原文逐字照抄）+ `maxInspectionFileBytes`
- [x] 1.6 新增 `app/lib/domain/staff_pin.dart`：`newSalt` / `hash`（SHA-256 迭代 10,000）/ `verify`（常量时间）/ `isValidFormat`
- [x] 1.7 新增 `app/lib/domain/intake_rules.dart`：`inspectionDiffs`、`inspectionError`、`reviewerError`、`signatureError`、`defaultBucket`、`bucketMismatchNote`、`intakeStageAfter`
- [x] 1.8 新增 `app/lib/data/dao/inspection_dao.dart`：`listForItem(stage)`、`upsertAll(stage, results)`、`clearStage`、`softDeleteMissing`、`attachmentCounts`
- [x] 1.9 新增 `app/lib/data/dao/staff_dao.dart`：`watchAll`、`ensureSeeds`、`setPin`、`clearPin`、`verify`、`rename`、`insert`、`softDelete`
- [x] 1.10 `app/lib/data/repo/item_repository.dart`：`ItemDraft` 六字段（`stockBucket` 可空 = 沿用默认）、`SignatureDraft` / `InspectionDraft` / `InspectionFileDraft`；`save`（一审/编辑，带签名）与 `submitSecondReview`（二审，校验一致 + 二审人不同）；`backToFirstReview`（退回一审重验，**保留**二审已填结论与附件、只清二审签名）；`markSold` / `markListed` 在非「已入库 + 正常库」时抛错
- [x] 1.11 `app/lib/data/dao/item_dao.dart`：`softDeleteItem` 一并软删该商品的 `inspections`
- [x] 1.12 `app/lib/app/providers.dart`：`ItemFilter` 增加 `stage`
- [x] 1.13 `app/lib/domain/app_paths.dart`：备份门槛 10 → 11，标记文件改 `.v11-backup`
- [x] 1.14 跑 `build_runner` 重新生成 `app_database.g.dart`，确认新列在表尾、顺序与迁移段落一致

## 2. 测试先行（红灯）

- [x] 2.1 `app/test/domain/inspection_steps_test.dart`：15 条且 key 唯一；第 2 项详情含「M=零售机」「CH=国行」；第 13 项含「不能作为唯一依据」
- [x] 2.2 `app/test/domain/intake_rules_test.dart`：手机缺 1 项 → 报错含标题；非手机不报错；`inspectionDiffs` 全一致 → 空、差一项 → 精确列出；`reviewerError` 同人 → 报错；`intakeStageAfter` 各分支；`defaultBucket` 三态
- [x] 2.3 `app/test/domain/staff_pin_test.dart`：同 PIN 两次加盐哈希不同；`verify` 正确/错误；`123`/`12345`/`12a4` 判非法
- [x] 2.4 `app/test/data/migration_v11_test.dart`：v10 库升级后三态默认 `stocked`、`stock_bucket` 全 `normal`、签名四列为空、两张表存在、`inspections` 有 `stage` 列、附件有 `step_key`/`stage`、内置三人无密码；重跑幂等
- [x] 2.5 `app/test/data/inspection_dao_test.dart`：两轮记录互不覆盖；同轮 upsert 只留一行；`clearStage` 只清一轮；复活不产生重复
- [x] 2.6 `app/test/data/staff_dao_test.dart`：设置 / 校验 / 重置密码；改名不回写历史签名
- [x] 2.7 `app/test/data/intake_persistence_test.dart`：`save` 带一审 15 项 + 图 + 签名 → 读回一致；`submitSecondReview` 带二审 15 项 → 两轮都在；事务中途抛错 → 全部不在
- [x] 2.8 `app/test/data/two_round_consistency_test.dart`：两轮一致 → `stocked`；差一项 → 抛错且状态仍 `pendingSecond`；二审人 == 一审人 → 抛错；`backToFirstReview` → `pendingFirst`，二审已填结论与附件仍在、签名为空
- [x] 2.9 `app/test/data/intake_guard_test.dart`：待一审 / 待二审的商品 `markSold` / `markListed` 抛错；风险库抛错；正常库两步成功
- [x] 2.10 `app/test/data/intake_revert_test.dart`：已入库改结论 → 退回 `pendingSecond` 并自动回落「在库」；已卖出商品补录不改状态
- [x] 2.11 `app/test/features/item_edit/first_signature_test.dart`：手机漏 1 项被拦；密码错不落库且内容还在；正确 → 待二审；非手机不弹签名；待二审商品改结论要重签
- [x] 2.12 `app/test/features/inspection/second_review_page_test.dart`：二审页 15 项为空且看不到一审结论；填完不一致 → 提交被拒并列出差异；一致 → 入库
- [x] 2.13 `app/test/features/inspection/inspection_page_test.dart`：15 行标题、详情弹窗原文、单选状态、附件超限 50 MB
- [x] 2.14 `app/test/features/staff/staff_page_test.dart`：三人初始未设密码；设置后显示已设；改密码要旧密码；重置需另一人密码
- [x] 2.15 `app/test/features/item_list/intake_badges_test.dart`：待一审 / 待二审 / 风险库标的互斥与组合
- [x] 2.16 `app/test/features/item_list/pending_filter_test.dart`：「待二审」「待一审」筛选
- [x] 2.17 `app/test/features/item_detail/intake_summary_test.dart`：两轮对照成行、未通过标出、库待定显示建议、视频不进图片区
- [x] 2.18 `app/test/features/item_detail/signature_legacy_test.dart`：升级前老商品两栏「未记录」，不出现「待二审」
- [x] 2.19 `app/test/data/intake_excel_test.dart`：四列往返；旧文件缺列保留风险库与入库状态；库列写「仓库A」→ 行级报错；导入不清空验机与签名
- [x] 2.20 更新 `app/test/data/excel_schema_test.dart`：商品表 39 列

## 3. 生产实现

- [x] 3.1 新增 `app/lib/features/inspection/inspection_page.dart`：15 张卡片（标题 + 详情 + 两枚单选 + 附件区）+ 汇总；`first` / `second` 两种模式，二审模式不预填
- [x] 3.2 新增 `app/lib/features/inspection/rounds_diff_sheet.dart`：不一致清单（项名 / 一审 / 二审）+「我重新核对」「退回一审重验」两个出口（后者二次确认）
- [x] 3.3 新增 `app/lib/features/inspection/signature_sheet.dart`：选人（仅已设密码者）+ 4 位密码 + 校验 + 无候选时引导去设置
- [x] 3.4 编辑页：「入库验机」块（库只读 + 进度 + 去验机）、一审签名、改结论重签；待状态商品隐藏上架/卖出
- [x] 3.5 详情页：入库块（库 / 两轮签名 / 两轮 15 项对照 / 附件数）+「去二审」或「待一审」提示；图片区按 mime 过滤；风险库把卖出按钮换成说明
- [x] 3.6 新增 `app/lib/features/staff/staff_page.dart` + 设置页「人员与密码」入口：列表、设置/修改/重置、改名、增删
- [x] 3.7 列表页：待一审 / 待二审 / 风险库标识（互斥规则见 S8）、筛选行加入口
- [x] 3.8 二审流程：列表/详情进入二审页 → 独立填写 → 签名 → 比对 → 一致入库 / 不一致给出出口
- [x] 3.9 Excel：`excel_rows.dart` 四列与映射；`excel_export.dart` 写四列；`excel_import.dart` 预读现有值、缺列保留、非法值报行错
- [x] 3.10 同步：`merge.dart` 的 `syncedTables` 与 `sync_controller.dart` 的 `watchedTables` 加 `inspections`、`staff`

## 4. 验证

- [x] 4.1 `D:/develop/flutter/fvm/versions/3.47.1/bin/flutter.bat test` 全绿（基线 500+ 条 + 新增）
- [x] 4.2 同上 `analyze` → `No issues found!`
- [x] 4.3 `openspec validate intake-inspection --strict` → 通过
- [ ] 4.4 手工核对（待用户）：设置三人密码 → 新建手机（一审 15 项 + 图 + 视频）→ 一审签名 → 二审（独立填、看不到一审）→ 故意差一项 → 被拒并列出差异 → 改成一致 → 入库 → 风险库试卖出被拒 → 改结论 → 退回待二审 → 二审一致 → 转正常库 → 可卖

## 5. 收尾

- [x] 5.1 `app/pubspec.yaml` 版本号 `1.11.3+17` → `1.12.0+18`；`installer/ggjb.iss` 的 `#define AppVersion` 同步改为 `1.12.0`
- [x] 5.2 `README.md` 版本历史补 1.12.0 一行（含 v11 不兼容说明）
- [x] 5.3 汇报里提醒：两端设备需同时升到 v11；升级后先到「设置 → 人员与密码」给三个人设密码

## 6. 真机实测反馈（2026-12-13，已全部落地）

- [x] 6.1 分类固定为「手机」且不可改；历史非手机记录原样保留（`_categoryField`）
- [x] 6.2 未走完两轮的商品在列表/详情显示「未入库」（`displayStatusLabel`）
- [x] 6.3 验机附件可预览：图片应用内看，视频/文件确认类型后可导出/系统打开（`attachment_viewer.dart`）
- [x] 6.4 二审库确认弹窗点「取消」= 中止提交，不再按建议值继续
- [x] 6.5 已入库后一审、二审可各自单独再改（`submitFirstReview` + `submitSecondReview` 复审路径）
- [x] 6.6 审核签名时间精确到时分秒
- [x] 6.7 详情页按一审 / 二审分别查看结论与该轮附件
- [x] 6.8 回归：`re_review_flow_test` 10 条、`intake_summary_test` 新增「两轮可单独再改」1 条
- [x] 6.9 守卫：单独改一审缺项拒绝、没有一审不能二审、已卖出等历史交易不倒退
- [x] 6.10 详情页两个入口：改一审 / 改二审（待二审时「去二审」、待一审时「重新一审」）
- [x] 6.11 风险库 = 待退货给卖家：详情页「退货给卖家」（退款 / 是否到账 / 备注），状态变「已退货」
- [x] 6.12 退卖家亏损口径：退款 − 买入 − 费用 − 售后（未到账按 0），计入「了结亏损」，可下钻看明细
- [x] 6.13 回归：`return_to_seller_test` 6 条（退货落库、亏损口径、未到账、正常库拒绝、退款上限、风险库只能退货）
- [x] 6.14 账面分开：新增「已退卖家」状态与 `purchaseReturn` 口径，看板新增「退卖家」卡，与买家退货的「退货退款」卡各自计数、互不混入
