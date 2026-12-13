# Design

## Context

- 商品是「一次买入一行」（`items`），新建与编辑共用 `features/item_edit/item_edit_page.dart`（已 900 行，含状态机、费用行、两套保修）。
- 附件表 `attachments` 只有图片语义：`role` 是文本枚举、`thumb` 供列表读、写入走 `domain/image_pipeline.dart`；`sync/merge.dart` 用 `_verifySchema` 比对列数与列序，**新增列即要求两端同版本**；同步整体是「整库快照 + ATTACH 合并」，附件字节随库一起走。
- 没有账号体系：`local_devices` 只有一行「本机是谁」。因此「是谁签的」只能靠**选人 + 本人密码**表达，不能靠登录态。
- 迁移惯例：`_addColumnIfMissing` 保证中途被杀后重跑幂等；启动时 `AppPaths.backupBeforeUpgrade()` 只备份 `user_version < 10` 的库。
- 依赖：`crypto` 已在 `pubspec.lock` 里（`convert`/`http` 等的传递依赖），本次提为直接依赖，版本不变、不新增下载。

## Goals / Non-Goals

**Goals:**

- 一审、二审是**同等完整的两次验机**：各自 15 项结论、各自附件、各自签名，二审不预填也不预看一审记录。
- 两轮结论完全一致才允许入库；不一致就卡住，并给出可操作的出口。
- 结论、附件、库、两轮签名在一次保存里成套落库，任何一步失败整体回滚。
- 不破坏既有同步、Excel 往返与利润口径。

**Non-Goals:**

- 不做第三人或管理员仲裁：不一致只走「二审就地重核」或「退回一审重验」两条路。
- 不做真正的身份认证：4 位 PIN 挡的是「顺手替别人点」，不是「拿到数据库的人」。
- 不做登录失败锁定、不做找回密码的管理员密码。
- 不做验机报告导出、不做视频播放、不做按库筛选统计、不做多套验机模板。
- 不做附件独立传输通道（视频随整库快照同步）。
- 不做审计日志表：两轮记录 + 签名 + 时间已够追溯。

## Decisions

### D1 状态机三态，待一审只用于退回重验

`IntakeStage { pendingFirst('pending_first','待一审'), pendingSecond('pending_second','待二审'), stocked('stocked','已入库') }`，`items.intake_stage` 默认 `stocked`（老记录天然已入库）。

- 新建：一审签名前商品不存在 → 落库即 `pendingSecond`
- 二审提交且两轮一致 → `stocked`
- 二审提交不一致 → 状态不变，留在 `pendingSecond`
- 二审选「退回一审重验」→ `pendingFirst`，**保留**二审已填的结论与附件，只把签名位留空（此刻本来也未签成）
- `pendingFirst` 下一审重新签名 → 回到 `pendingSecond`

理由：两轮都是完整验机，退回重验不是「二审失败」，而是「结论没对齐，需要重新验一次」，所以必须有一个能表达「等一审」的状态。

### D2 两轮各自成行：`inspections` 带 `stage`

`inspections(id, item_id, step_key, stage('first'|'second'), result('pass'|'fail'), 同步四列)`；同一 `(item_id, step_key, stage)` 只保留一行，写入按三元组查找后 upsert / 复活。

- 理由：两轮都要留档、要能逐项对比；只存一份再覆盖，就永远答不上「二审当初判的是什么」。
- 注意：`stage='second'` 的行可以是二审**草稿**（填写中、或退回重验后待改），是否「已签」只看 `items.second_reviewer` 有没有值——签名与内容分开存，才能做到「作废签名但保留内容」。
- 备选（否）：单表单值 + 变更历史 —— 历史表要额外同步、查询也要拼两次，「当前两轮结论」反而成了推导出来的东西。

### D3 一致才入库：比对放在领域纯函数

`domain/intake_rules.dart`：

- `inspectionDiffs(first, second)` → 不一致项列表（项名 / 一审 / 二审）
- `inspectionError(category, firstResults, {required bool hasStored})` → 15 项必填
- `reviewerError(firstReviewer, candidate)` → 二审人不能与一审人相同
- `signatureError(...)` / `defaultBucket(results)` / `bucketMismatchNote(...)`
- `intakeStageAfter(...)` → 是否退回待二审 / 是否作废二审签名

二审提交必须同时满足：签名通过、二审人 ≠ 一审人、15 项齐全、差异为空。任一不满足 → 不改变状态。

### D4 不一致的两条出口

1. **就地重核**：留在二审页，改自己的结论后再次提交（这是「重新看过一遍」，不是抄一审）。
2. **退回一审重验**：`pendingFirst`，保留二审这一轮已填的结论与附件，只留空签名位，等一审人重签；重签后二审人回来能接着改。

- 理由：只允许「改到一致」会把矛盾压给二审人一个人；只允许「退回」又会让二审人为了一次分歧反复付成本。两条都给，由当事人判断。
- 代价：两条出口都要写清「发生了什么」。任一出口都**不清空已填内容**，只作废签名，二审人回来看到的是自己上次填的，而不是空白。

### D5 附件两列：`step_key` + `stage`

`attachments.step_key`（属于哪一项）、`attachments.stage`（属于哪一轮，`first` / `second`，null = 非验机图片）。同一项的两轮附件互不覆盖；详情页分别计数。

- 理由：既然两轮独立，附件也必须独立；否则二审人会「看到一审的照片就直接签字」。
- 备选（否）：只加 `step_key` 共用一套 —— 分不清谁拍的，也违背独立验机的前提。

### D6 人员与密码：`staff` 表 + 加盐迭代哈希

`staff(id, name, pin_salt, pin_hash, pin_updated_at, pin_reset_by, built_in, 同步四列)`，内置 明 / 慈 / 浩（`pin_*` 为空）。

密码规则：4 位数字；盐 16 字节（`Random.secure()`）；`hash = SHA-256` 迭代 10,000 次（`salt || pin`），存 hex；校验用常量时间比较。签名存**名字文本快照**，人员改名/删除不回写历史。

- 理由：4 位 PIN 组合空间只有 1 万，迭代只抬高离线暴力成本，真正的防线是库不外流——界面要写清这点。
- 备选（否）：存明文（不可接受）；引入 `flutter_secure_storage`（新增平台依赖）；PBKDF2（`crypto` 无现成实现）。

### D7 签名与状态校验都在写入口

`ItemRepository.save(draft, expenses, {InspectionDraft? inspection, SignatureDraft? signature})` 与 `submitSecondReview(...)` 都在 repository 里做最后一道校验：签名、两轮一致、售卖准入。UI 只负责提示。

- 理由：上架/卖出有列表长按、详情按钮、扫码页多个入口，只靠界面藏按钮一定漏。

### D8 库：两轮一致后推导、二审定稿

一审阶段库只读（按一审结论推导，显示「待定 · 建议 X」）；只在二审提交且两轮一致时定稿；人工偏离要二次确认；已入库商品的库不可直接改写。

- 理由：库等于「能不能卖」，改库必须跟"两人都验过"绑定；一审时还没有第二个人看过，不该给这个权限。
- 备选（否）：一审允许手改库 —— 等于给单人放行售卖。

### D9 改验机必须重新签名，改动基准就作废对方签名（内容保留）

任何一次保存只要改动了结论或附件，都必须带签名；同时：

- 待二审期间一审人改了一审结论 → 二审签名作废，二审已填内容保留（二审验的是旧基准，需要重新核对）
- 已入库后改了结论 → 退回 `pendingSecond`，清空 `second_*` 签名但保留二审已填的结论与附件，详情页标注「上次二审已失效」
- 商品原本「已上架」→ 同事务回落「在库」

- 理由：签名是对「这一份结论」的背书；基准变了，对方的背书就失效了。
- 备选（否）：改结论保留对方签名 —— 等于让二审为没见过的结论背书。

### D10 保存走单事务，附件字节在提交时才读

事务内 `_writeItem` → 费用 → 该轮 `inspections` upsert → 该轮附件插入/软删。新建时先 `uuid.v4()` 取 id 再插 item。验机页选文件只记 `(path, name, mime, size)`，提交时 `readAsBytes()`。

- 理由：一次保存要么全成、要么全不成；50 MB 视频不在内存里挂十分钟。

### D11 Excel 四列，缺列时保留库内原值

商品表尾追加「库 / 入库状态 / 一审人 / 二审人」（`itemHeaders` 35 → 39）。库、入库状态写中文，导入同时认 `normal`/`risk`、`pending_first`/`pending_second`/`stocked`；认不出报行级错误。导入前预读受影响商品的现有四列，文件里没有对应列时用库内原值；导入不写 `inspections`，因此既有商品的验机与签名不会被清空。

- 理由：现有导入对缺列按空串覆盖，直接沿用会把库归属与入库状态洗掉。

### D12 同步表与备份门槛

`MergeService.syncedTables` 与 `SyncController.watchedTables` 加 `inspections`、`staff`；`AppPaths.backupBeforeUpgrade` 门槛 `user_version < 10` → `< 11`，标记文件改 `.v11-backup`（仍只备份一次）。

- 代价：`items` +6 列、`attachments` +2 列、两张新表 → 两端必须同为 v11 才能合并。

### D13 详情页：两轮对照

详情页新增「入库」块：库（待一审/待二审显示待定 + 建议）、一审人/时间、二审人/时间、两轮 15 项结论并排（未通过用 `palette.loss` 标出，不一致项标红）、每项两轮各自的附件数；附件可看图片、可导出视频/文件。图片区只列 `mime` 以 `image/` 开头的附件。

- 理由：`_ThumbView` 拿不到 thumb 会显示占位，混进视频会被当成「坏图」。
- 二审提交前不展示一审结论：这是**界面层**的遮蔽，数据仍在库里；挡住的是「照抄」，不是安全边界。

风险库机器的主路径是**退货给卖家**（不是修好再卖）：`markReturnedToSeller` 把状态置 `returnedToSeller`、卖价留空，
利润行走 `ProfitKind.purchaseReturn`（退款 − 买入 − 费用 − 售后），自然落进「了结亏损」；看板上与买家退货的
「退货退款」卡分开统计（`ProfitSummary.purchaseReturn*` / `ProfitAggregate.sellerReturn*`）。想卖仍保留「重新验机 → 二审转正常库」这条路。

### D14 售卖准入：已入库 + 正常库

`markListed` / `markSold` 在 repository 统一校验：`intake_stage == stocked` **且** `stock_bucket == normal` 才放行；待一审、待二审、风险库一律抛错并给出可照做的提示。

- 理由：把「能不能卖」收敛到一个判断里，避免各处漂移。
- 代价：提示文案必须写清「怎么才能卖」，否则会被当成 bug。

### D15 待二审的发现路径

列表页筛选行加「待二审」「待一审」筛选（`ItemFilter` 增加 `stage`）；详情页对两种待状态显示标识与对应入口。

- 理由：二审人需要一个稳定入口找「轮到我处理的机器」。

## Risks / Trade-offs

- **两轮都要完整验，工作量翻倍** → 二审页复用一审页布局、进度条与「详情」按需展开，尽量把单轮成本压到最低；这是用户明确要的代价。
- **不一致会卡住入库** → 提供两条出口并在差异页写清后果（就地重核 / 退回重验；两者都保留已填内容、只作废签名）。
- **退回只作废签名、保留已填内容** → 二审人回来看到的是自己上次填的那一版，只需核对改动项；详情页保留「上次二审已失效」的痕迹，避免误以为已签。
- **4 位 PIN 强度低** → 明确它只提高代填成本，不等于身份认证；重置必须由另一名已设密码者操作。
- **共用设备仍可被合谋绕过**（重置他人密码后冒签） → 重置留痕（谁重置的、何时）。
- **待一审 / 待二审不能卖出** → 提示必须写清「先二审」。
- **视频撑大全库快照** → 单文件 50 MB 上限；独立附件通道留后续 change。
- **老版本 App 打开 v11 库** → 两端同时升级；启动备份保证可回滚。
- **`staff` 进同步** → 两台设备密码散列互相覆盖，同时改密码时按 `(updated_at, device_id)` 取大者。
- **库存口径不区分待状态** → 待一审/待二审仍计入「在库占用」，本次不改看板。
- **Excel 的签名列只是文本快照** → 导入不校验名字是否在人员表里。

## Migration Plan

1. 启动备份门槛 `v10 → v11`：升级前自动 `ggjb.sqlite.bak-v10-<时间戳>`（含 `-wal`/`-shm`），失败则停在错误页不打开库。
2. v11 迁移顺序：`items` 六列（`stockBucket` / `intakeStage` / `firstReviewer` / `firstReviewedAt` / `secondReviewer` / `secondReviewedAt`）→ `attachments.stepKey` / `attachments.stage` → `m.createTable(inspections)` / `m.createTable(staff)` + 索引 → 补种「明 / 慈 / 浩」三名人员（`insertOrIgnore`，不带密码）。
3. 回滚：装回旧版本 + 把 `.bak-v10-*` 改名为 `ggjb.sqlite`（同目录）。
4. 发布：两端（Windows / Android）同时升到 v11 再配对同步。

## Open Questions

（无。已拍板：两轮都完整独立、二审不预填不预看、两轮一致才入库、不一致可就地重核或退回一审重验、库在二审定稿、密码在设置页维护、二审人 ≠ 一审人。）
