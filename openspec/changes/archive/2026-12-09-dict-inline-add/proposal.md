# dict-inline-add

## Why

字典值现在只有一条新增路径：在下拉弹窗里先输入关键字，再点底部的「把「xx」加进字典」。而新增项追加在 27 个内置项之后（`sort_order = existing.length`），下次再选同一项要一路滚到底。

用户要求两件事：**用户自建的字典值排在同类内置值之前**；**所有用到字典的下拉框，右上角直接给一个新增入口**，加完立刻可选，并同步出现在字典管理页。

## What Changes

- **排序**：同类字典项里，用户自建项（`built_in = 0`）排在全部内置项之前；组内仍按 `sort_order`、再按 `label`。改动只在 `DictDao._order` 一处，下拉弹窗与字典管理页同时生效
- **下拉框右上角新增**：`DictSheet` 顶栏右侧加「+」，点开一个小输入框；提交后写入 `dict_entries`、清掉筛选、把新值直接选中并关闭弹窗
- **父项处理**：机型这类挂在品牌下的值，新增时沿用现有的「父项 label → id 反查」，查不到时不写库并提示
- **与字典管理同步**：走同一个 `DictDao.insert`，字典管理页立刻能看到新项，可改名、删除、拖拽排序
- 保留原有的「搜不到 → 底部一键加进字典」，两条路径并存
- **不改表结构、不升 `schemaVersion`（仍为 7）**，历史商品里存的文本快照不受影响

## Capabilities

### New Capabilities

- `dict-management`：字典项的排序规则（用户自建优先）与「在下拉框内直接新增」的行为契约

### Modified Capabilities

无。

## Impact

- 数据层：`app/lib/data/dao/dict_dao.dart`（`_order` 排序）
- 界面：`app/lib/features/common/dict_field.dart`（`DictSheet` 顶栏新增按钮 + 新增对话框）
- 测试：`test/data/dict_dao_test.dart`、`test/features/dict/dict_manage_page_test.dart`、新增 `DictSheet` 新增用例
- 数据迁移：无。既有 `sort_order` 不动，只是查询时先按 `built_in` 分组
