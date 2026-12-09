# Design

## Context

见 proposal.md - Why。现状三条事实决定了改法：

1. 排序只有一处：`DictDao._order`（`sort_order asc, label asc`），下拉弹窗与字典管理页都走它
2. 新增已有能力：`DictSheet._addNew()` 写 `dict_entries`，父项用 `idOfLabel` 反查，插入时 `sort_order = existing.length`
3. 表结构里已有 `built_in` 列（内置 1 / 自建 0），`schemaVersion` 不需要动

## Goals / Non-Goals

**Goals**：自建项排前、下拉右上角可直接新增、两处入口永远一致。

**Non-Goals**：不改表、不改同步协议、不重做字典管理页的拖拽排序、不做字典值合并/去重批处理。

## Decisions

### D1 排序放在 DAO，不放在界面

`_order` 改为 `built_in asc, sort_order asc, label asc`。`built_in = 0` 是自建，asc 天然排在 1（内置）前面。

备选「界面里各自排序」被否：下拉、管理页、Excel 导入查找三处都要排，散在界面必然漂移；备选「新增时把 sort_order 设成 -1」被否：会把用户拖拽顺序压平，且老数据没有负值可继承。

### D2 右上角入口复用同一个写方法

`DictSheet` 顶栏右侧加 `IconButton(Icons.add)`，点开 `showDialog` 输入；提交走**与现有底部按钮相同的**写入路径（`DictDao.insert` + 父项反查 + `dictEntriesProvider` 失效），成功后 `Navigator.pop(label)` 直接选中。

备选「输入框 suffixIcon 加 +」被否：输入框本身是 `readOnly` 且整框点开弹窗，两个热区会打架；弹窗顶栏是明确的「面板级操作」位置，也符合用户说的「右上角」。

### D3 重名直接选中，不写第二条

提交前在已加载列表里比对 `label`：相同则直接 pop 该值，不插入。理由：同一 `kind` 下重名条目会让下拉出现两条一样的选项，拖动排序也会错乱。

### D4 空值与父项查不到都不写

与现有 `_addNew` 一致：空白不写、父项 label 查不到 id 时提示「先选品牌」。这条不新增状态，沿用现有行为。

## Risks / Trade-offs

- [排序变化会让字典管理页里内置项「下沉」] → 用户明确要求自建项在上方；拖拽仍按当前显示顺序写 `sort_order`，行为不变
- [自建项变多后清单变长] → 弹窗已有搜索框，新增入口不改变检索方式
- [与对端同步的字典项顺序可能不同] → 顺序是查询属性，不落库；两端同样规则算出同样顺序
- [新增后当前编辑页已选的父项为空] → 机型新增前必须先选品牌，沿用现有校验

## Migration Plan

- 无数据迁移、无 `schemaVersion` 变更；既有 `sort_order` 原样保留
- 回滚：还原 `dict_dao.dart` 的 `_order` 与 `dict_field.dart` 的顶栏按钮即可
