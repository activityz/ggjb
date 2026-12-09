import 'package:flutter/material.dart';

import 'item_edit_page.dart';

/// 打开商品编辑页。新建传 null，编辑传 [itemId]。
///
/// 返回 true 表示存过盘 —— 扣款汇总、列表这些调用方据此决定要不要重算。
/// 抽成公共函数是为了让「手机类页」和明细列表共用同一个入口，
/// 而不是两处各写一份 `Navigator.push(ItemEditPage(...))`。
Future<bool> openItemEditor(BuildContext context, {String? itemId}) async {
  final saved = await Navigator.of(context).push<bool>(
    MaterialPageRoute(builder: (_) => ItemEditPage(itemId: itemId)),
  );
  return saved ?? false;
}
