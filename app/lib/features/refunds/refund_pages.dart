import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/palette.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../data/db/app_database.dart';
import '../../domain/date_period.dart';
import '../../domain/money.dart';
import '../../ui/glass_card.dart';
import '../item_detail/item_detail_page.dart';

/// 退货退款明细。金额是「退出去的钱」，所以显示成负数。
class ReturnsPage extends ConsumerWidget {
  const ReturnsPage({super.key, required this.filter});

  final DashboardFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(returnsProvider(filter));
    final palette = context.palette;

    return Scaffold(
      appBar: AppBar(title: const Text('退货退款')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('读取失败：$err')),
        data: (rows) {
          if (rows.isEmpty) {
            return Center(
              child: Text(
                '这段时间没有退货',
                style: TextStyle(color: palette.textSecondary),
              ),
            );
          }
          final total = rows.fold<int>(0, (sum, r) => sum + r.refundCents);
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              GlassCard(
                radius: 16,
                blur: 16,
                tint: palette.loss,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      '退款合计',
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      Money(-total).toYuanString(),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        fontFeatures: kTabularFigures,
                        color: palette.loss,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              for (final row in rows) ...[
                _RowCard(
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ItemDetailPage(itemId: row.id),
                      ),
                    );
                    if (context.mounted) {
                      ref.invalidate(returnsProvider);
                    }
                  },
                  title: row.title,
                  subtitle: _returnSubtitle(row),
                  amountCents: -row.refundCents,
                ),
                const SizedBox(height: 8),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// 售后成本明细。
class AfterSalesPage extends ConsumerWidget {
  const AfterSalesPage({super.key, required this.filter});

  final DashboardFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(afterSalesProvider(filter));
    final palette = context.palette;

    return Scaffold(
      appBar: AppBar(title: const Text('售后')),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('读取失败：$err')),
        data: (rows) {
          if (rows.isEmpty) {
            return Center(
              child: Text(
                '这段时间没有售后支出',
                style: TextStyle(color: palette.textSecondary),
              ),
            );
          }
          final total = rows.fold<int>(0, (sum, r) => sum + r.amountCents);
          final titles =
              ref
                  .watch(itemTitlesProvider(_idsKey(rows.map((r) => r.itemId))))
                  .value ??
              const <String, String>{};

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              GlassCard(
                radius: 16,
                blur: 16,
                tint: palette.warning,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      '售后合计',
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      Money(-total).toYuanString(),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        fontFeatures: kTabularFigures,
                        color: palette.warning,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              for (final row in rows) ...[
                _RowCard(
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ItemDetailPage(itemId: row.itemId),
                      ),
                    );
                    if (context.mounted) {
                      ref.invalidate(afterSalesProvider);
                    }
                  },
                  title: '${titles[row.itemId] ?? row.itemId} · ${row.kind}',
                  subtitle: _afterSaleSubtitle(row),
                  amountCents: -row.amountCents,
                ),
                const SizedBox(height: 8),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _RowCard extends StatelessWidget {
  const _RowCard({
    required this.title,
    required this.subtitle,
    required this.amountCents,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final int amountCents;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return GlassCard(
      radius: 12,
      blur: 10,
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            Money(amountCents).toYuanString(),
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              fontFeatures: kTabularFigures,
              color: palette.loss,
            ),
          ),
        ],
      ),
    );
  }
}

String _idsKey(Iterable<String> ids) =>
    (ids.toSet().toList()..sort()).join(',');

/// 售后行的副标题：发生日期 + 备注。
String _afterSaleSubtitle(AfterSale row) {
  final note = (row.note ?? '').isEmpty ? '' : ' · ${row.note}';
  return '${DateRange.formatDate(row.happenedAt)}$note';
}

/// 退货行的副标题：退款、净留、退货日期。
String _returnSubtitle(Item row) {
  final net =
      (row.refundReceived ? (row.sellPriceCents ?? 0) : 0) - row.refundCents;
  final parts = <String>[
    if (row.returnedAt != null) DateRange.formatDate(row.returnedAt!),
    row.refundReceived ? '已收' : '未收',
    '原卖价 ${Money(row.sellPriceCents ?? 0).toYuanString()}',
    '退款 ${Money(row.refundCents).toYuanString()}',
    '净留 ${Money(net).toYuanString()}',
    if ((row.returnNote ?? '').isNotEmpty) row.returnNote!,
  ];
  return parts.join(' · ');
}
