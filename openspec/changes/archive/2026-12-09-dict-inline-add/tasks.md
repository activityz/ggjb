# Tasks

## 1. 排序（先红后绿）

- [x] 1.1 在 `test/data/dict_dao_test.dart` 先写失败用例：同类里自建项排在全部内置项之前，组内按 `sort_order`、`label`。验证：`flutter test test/data/dict_dao_test.dart` 先红
- [x] 1.2 改 `DictDao._order` 为 `built_in asc, sort_order asc, label asc`。验证：同一用例转绿，其余字典用例不回归

## 2. 下拉框右上角新增

- [x] 2.1 先写失败用例：打开 `DictSheet`，点右上角「+」，输入新值提交后弹窗关闭且返回该值；字典表里多一条 `built_in = 0` 的记录。验证：`flutter test test/features/dict/`
- [x] 2.2 实现顶栏「+」与输入对话框，提交复用 `_addNew` 的写库路径（父项反查 + provider 失效 + pop 选中值）。验证：用例转绿
- [x] 2.3 空值不写库、重名直接选中已有项。验证：两条用例

## 3. 同步到字典管理

- [x] 3.1 新增项出现在 `DictManagePage` 对应类别且排在内置项前，可改名 / 删除 / 拖动。验证：`test/features/dict/dict_manage_page_test.dart` 新增用例

## 4. 收口

- [x] 4.1 `flutter analyze` 零 error。验证：命令输出
- [x] 4.2 `flutter test` 全绿（含新增用例）。验证：命令输出
- [x] 4.3 结构不变：`git diff --stat app/lib/data/db/` 为空、`schemaVersion` 仍 7。验证：命令输出
- [x] 4.4 `docs/agent/memory.md` 补一条「字典排序与内联新增」的约定。验证：文件 diff
