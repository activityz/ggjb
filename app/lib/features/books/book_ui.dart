import 'package:flutter/material.dart';

import '../../app/palette.dart';
import '../../app/providers.dart';
import '../../domain/date_period.dart';
import '../../domain/enums.dart';
import '../item_list/item_list_page.dart';

/// 打开一页按状态筛好的明细 —— 总类页的胶囊用它。
///
/// 为什么 push 而不是切底部 tab：tab 里的列表带着用户自己的搜索词与状态，
/// 被下钻覆盖掉再回来就找不回原样了。手机类页的下钻也是同一条做法。
/// 时间段沿用调用方当前的口径，保证「下钻出来的条数 = 卡片上那个数」。
Future<void> openBookItemList(
  BuildContext context, {
  required String title,
  required Set<ItemStatus> statuses,
  required DashboardFilter filter,
}) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => Scaffold(
        appBar: AppBar(title: Text(title)),
        body: ItemListPage(
          initialFilter: ItemFilter(
            statuses: statuses,
            dateField: filter.range.isEmpty ? null : filter.dateField,
            range: filter.range,
          ),
        ),
      ),
    ),
  );
}

/// 三类账本共用的时间段筛选弹窗。
///
/// 从原看板抽出来：总类页与手机类页要开同一个弹窗，复制两份必然漂移。
/// 只负责「选一段时间」，不做任何查询 —— 口径仍由调用方传 [DashboardFilter]。
Future<DashboardFilter?> showBookFilterSheet(
  BuildContext context,
  DashboardFilter current,
) async {
  var field = current.dateField;
  var range = current.range;
  final now = DateTime.now();

  return showModalBottomSheet<DashboardFilter>(
    context: context,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setLocal) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '看哪段时间？',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '只看这段时间卖出去或买进来的单子。不选就是全部账。',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final f in DateField.values)
                        ChoiceChip(
                          label: Text(f.label),
                          selected: field == f,
                          onSelected: (_) => setLocal(() => field = f),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        label: const Text('全部时间'),
                        onPressed: () =>
                            setLocal(() => range = DateRange.all),
                      ),
                      ActionChip(
                        label: const Text('本月'),
                        onPressed: () =>
                            setLocal(() => range = DateRange.thisMonth(now)),
                      ),
                      ActionChip(
                        label: const Text('今天'),
                        onPressed: () => setLocal(
                          () => range = DateRange(from: now, to: now),
                        ),
                      ),
                      ActionChip(
                        label: const Text('上月'),
                        onPressed: () =>
                            setLocal(() => range = DateRange.lastMonth(now)),
                      ),
                      ActionChip(
                        label: const Text('最近 7 天'),
                        onPressed: () =>
                            setLocal(() => range = DateRange.lastDays(now, 7)),
                      ),
                      ActionChip(
                        label: const Text('今年'),
                        onPressed: () =>
                            setLocal(() => range = DateRange.thisYear(now)),
                      ),
                      ActionChip(
                        avatar: const Icon(Icons.date_range, size: 16),
                        label: const Text('自定义…'),
                        onPressed: () async {
                          final start = range.from ?? now;
                          final end = range.to ?? now;
                          final picked = await showDateRangePicker(
                            context: ctx,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                            initialDateRange: end.isBefore(start)
                                ? null
                                : DateTimeRange(start: start, end: end),
                            helpText: '选一段时间（含首尾两天）',
                            saveText: '就这段',
                          );
                          if (picked == null) return;
                          setLocal(
                            () => range = DateRange(
                              from: picked.start,
                              to: picked.end,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '当前：${field.label} · ${range.label}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(
                            ctx,
                          ).pop(const DashboardFilter()),
                          child: const Text('重置'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton(
                          onPressed: () => Navigator.of(ctx).pop(
                            DashboardFilter(dateField: field, range: range),
                          ),
                          child: const Text('应用'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

/// 三类账本顶部的时间段筛选条：一行说明当前口径，点开换。
class BookFilterBar extends StatelessWidget {
  const BookFilterBar({super.key, required this.filter, required this.onTap});

  final DashboardFilter filter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final text = filter.isAll
        ? '全部时间'
        : '${filter.dateField.label} · ${filter.range.label}';

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: palette.cardFill,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(
              Icons.filter_alt_outlined,
              size: 16,
              color: palette.textSecondary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: palette.textSecondary),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 18,
              color: palette.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
