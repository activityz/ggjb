# item-media Specification

## Purpose
TBD - created by archiving change thumb-fallback-and-warranty-logo. Update Purpose after archive.

## Requirements

### Requirement: 附件缩略图缺失时回退原图

附件视图 SHALL 优先使用缩略图字节；当缩略图缺失（列为 NULL 或空）时，MUST 回退读取原图字节并按缩略图尺寸渲染，在**不改动数据**的前提下把图片显示出来。

#### Scenario: 只有原图、没有缩略图

- **WHEN** 某附件的 `thumb` 为 NULL 而 `bytes` 有内容（如保修卡图片）
- **AND** 用户打开该商品的详情页「图片」模块
- **THEN** 该图按缩略图尺寸正常显示
- **AND** 画面上不出现加载指示器

#### Scenario: 缩略图存在时走缩略图

- **WHEN** 附件同时有 `thumb` 与 `bytes`
- **THEN** 视图使用 `thumb` 渲染
- **AND** 不为这张图读取原图

### Requirement: 附件完全无图时显示「无预览」而不是转圈

当缩略图缺失且原图也为空（`attachments.bytes` 是 NOT NULL 列，故「无原图」在库里表达为零长度 blob）时，附件视图 MUST 显示「无预览」静态占位，MUST NOT 显示旋转的加载指示器。

#### Scenario: 缩略图与原图都为空

- **WHEN** 某附件的 `thumb` 为 NULL 且 `bytes` 为空
- **THEN** 该位置显示「无预览」
- **AND** 不出现加载指示器

### Requirement: 保修卡图片保存时写入缩略图

生成保修卡并入库时，系统 SHALL 同时生成并写入缩略图，使其与其它附件一致；缩略图 MUST 由保修卡 PNG 缩放得到，长边不超过 256 像素。

#### Scenario: 保存后缩略图非空

- **WHEN** 用户为已卖出商品生成保修卡
- **THEN** 该附件行的 `thumb` 不为 NULL
- **AND** 解码后长边不超过 256 像素

### Requirement: 附件图片可保存到本地

用户查看商品图片时 SHALL 能把该附件保存到本机。保存 MUST 写入**原图字节**（不是缩略图），并 MUST 通过系统「另存为」对话框由用户选择目标位置；MUST NOT 未经询问就写进某个固定目录。

#### Scenario: 在大图里保存

- **WHEN** 用户点开某张图片的大图并点击「保存」
- **THEN** 弹出系统「另存为」对话框，文件名预填 `ggjb-<商品名前 10 字>-<yyyyMMdd-HHmmss>.<扩展名>`
- **AND** 用户确认后，目标位置出现一张图片，其字节与库中该附件的原图字节一致
- **AND** 界面提示保存成功

#### Scenario: 取消保存

- **WHEN** 用户在「另存为」对话框里取消
- **THEN** 不写入任何文件
- **AND** 界面不出现错误提示

#### Scenario: 图片内容为空时不提供保存

- **WHEN** 该附件的原图字节为零长度
- **THEN** 该图不提供「保存」入口
- **AND** 大图位置显示「无预览」一类的说明

### Requirement: 保存失败给出可读提示

保存失败时 SHALL 用一句话说明「保存失败」，MUST NOT 静默失败，也 MUST NOT 把异常原文或堆栈直接显示给用户。

#### Scenario: 目标位置不可写

- **WHEN** 用户在只读目录或已被占用的路径上确认保存
- **THEN** 界面提示「保存失败」
- **AND** 大图弹窗保持打开，用户可重试

### Requirement: 保存文件名安全

预填文件名 SHALL 剔除路径分隔符（`/` `\`）与 Windows 保留字符（`: * ? " < > |`），并把商品名为空或全是非法字符的情况回退为「图片」；MUST NOT 因文件名非法导致保存失败。

#### Scenario: 商品名含非法字符

- **WHEN** 商品标题为 `A/B:C*?` 且用户保存其图片
- **THEN** 预填文件名不含 `/` `:` `*` `?` 等字符
- **AND** 文件名仍以 `ggjb-` 开头、以正确扩展名结尾

#### Scenario: 扩展名跟随图片类型

- **WHEN** 附件 `mime` 为 `image/jpeg`
- **THEN** 预填文件名的扩展名为 `.jpg`
- **WHEN** 附件 `mime` 为 `image/png` 或未知
- **THEN** 预填文件名的扩展名为 `.png`
