import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/palette.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../domain/enums.dart';
import '../../domain/money.dart';
import '../../ui/glass_card.dart';
import '../../ui/gradient_text.dart';
import '../../ui/shimmer.dart';
import 'book_ui.dart';

/// 总类页：三类账本的第一屏。
///
/// 三块内容：净利大卡（手机毛利 − 运营支出）、手机类与运营类两张账本卡、
/// 一条「毛利 vs 运营支出」的占比条。前两块可点，直接切到对应账本。
class TotalBookPage extends ConsumerStatefulWidget {
  const TotalBookPage({super.key, required this.onOpenBucket});

  /// 切到另一本账：1 = 手机，2 = 运营。
  final void Function(int index) onOpenBucket;

  @override
  ConsumerState<TotalBookPage> createState() => _TotalBookPageState();
}

class _TotalBookPageState extends ConsumerState<TotalBookPage> {
  DashboardFilter _filter = DashboardFilter.all;

  Future<void> _pickFilter() async {
    final applied = await showBookFilterSheet(context, _filter);
    if (applied == null || !mounted) return;
    setState(() => _filter = applied);
  }

  /// 点净利卡上的胶囊，看这批单子到底是谁。
  ///
  /// 状态集合必须与汇总口径逐字一致：`soldCount` 只在「已卖出 / 已到账」自增，
  /// `activeCount` 只数在库与已上架（已退货算退货轮，不占在途资金）——
  /// 否则下钻出来的条数和胶囊上的数字对不上。
  void _openItems({required bool sold}) {
    openBookItemList(
      context,
      title: sold ? '已卖出' : '未卖出',
      statuses: sold
          ? const <ItemStatus>{ItemStatus.sold, ItemStatus.completed}
          : const <ItemStatus>{ItemStatus.inStock, ItemStatus.listed},
      filter: _filter,
    );
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(profitSummaryProvider(_filter));
    final palette = context.palette;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: palette.pageGradient),
        child: async.when(
          loading: () => const DashboardSkeleton(),
          error: (err, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('读取数据失败：$err'),
            ),
          ),
          data: (agg) {
            final summary = agg.summary;
            final phone = summary.totalProfitCents;
            final operating = agg.operatingCostCents;
            final net = phone - operating;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                BookFilterBar(filter: _filter, onTap: _pickFilter),
                const SizedBox(height: 12),
                _NetHero(
                      net: net,
                      phone: phone,
                      operating: operating,
                      soldCount: summary.soldCount,
                      activeCount: summary.activeCount,
                      onOpenSold: () => _openItems(sold: true),
                      onOpenActive: () => _openItems(sold: false),
                      onOpenOperating: () => widget.onOpenBucket(2),
                    )
                    .animate()
                    .fadeIn(duration: 420.ms, curve: Curves.easeOut)
                    .slideY(
                      begin: 0.05,
                      duration: 520.ms,
                      curve: Curves.easeOutCubic,
                    ),
                const SizedBox(height: 12),
                _BucketCards(
                  phone: phone,
                  operating: operating,
                  soldCount: summary.soldCount,
                  onOpenBucket: widget.onOpenBucket,
                ),
                const SizedBox(height: 16),
                if (phone > 0 || operating > 0)
                  _CompositionBar(phone: phone, operating: operating),
                const SizedBox(height: 12),
                _InStockNote(
                  activeCount: summary.activeCount,
                  occupiedCents: summary.capitalOccupiedCents,
                ),
                const SizedBox(height: 24),
                Text(
                  '三类账：手机类记进货与卖货，运营类记不跟货走的开销，总类只做减法。'
                  '商品分类不参与这里的任何数字。',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.6,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// 净利大卡：一屏里最该被看到的数。
class _NetHero extends StatelessWidget {
  const _NetHero({
    required this.net,
    required this.phone,
    required this.operating,
    required this.soldCount,
    required this.activeCount,
    required this.onOpenSold,
    required this.onOpenActive,
    required this.onOpenOperating,
  });

  final int net;
  final int phone;
  final int operating;
  final int soldCount;
  final int activeCount;
  final VoidCallback onOpenSold;
  final VoidCallback onOpenActive;
  final VoidCallback onOpenOperating;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final glow = net >= 0 ? palette.profit : palette.loss;

    return GlassCard(
      radius: 20,
      blur: 24,
      tint: glow,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '净利',
                style: TextStyle(
                  fontSize: 13,
                  letterSpacing: 0.5,
                  color: palette.textSecondary,
                ),
              ),
              const SizedBox(width: 6),
              Tooltip(
                message: '手机毛利 − 运营支出。在库占用不是费用，不参与减法。',
                child: Icon(
                  Icons.info_outline,
                  size: 15,
                  color: palette.textSecondary.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GradientText(
            Money(net).toYuanString(),
            gradient: moneyGradient(net, palette),
            glow: 14,
            glowColor: glow,
            autoFit: true,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w700,
              height: 1.05,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _Chip(
                text: '已卖出 $soldCount',
                color: palette.profit,
                onTap: onOpenSold,
              ),
              _Chip(
                text: '未卖出 $activeCount',
                color: palette.warning,
                onTap: onOpenActive,
              ),
              _Chip(
                text: '运营 ${Money(operating).toYuanString()}',
                color: palette.receivable,
                onTap: onOpenOperating,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.text,
    required this.color,
    required this.onTap,
  });

  final String text;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        // 水波画在底色之上：用 Ink 而不是 Container 的背景色，否则点击反馈被盖住。
        child: Ink(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Container(
            // 24dp 的胶囊对指头偏小，撑到 30dp；右侧小箭头用来提示「这是能点的」。
            constraints: const BoxConstraints(minHeight: 30),
            padding: const EdgeInsets.fromLTRB(12, 4, 8, 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
                const SizedBox(width: 1),
                Icon(
                  Icons.chevron_right,
                  size: 13,
                  color: color.withValues(alpha: 0.75),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 两张账本卡：手机类 / 运营类，点一下切过去。
class _BucketCards extends StatelessWidget {
  const _BucketCards({
    required this.phone,
    required this.operating,
    required this.soldCount,
    required this.onOpenBucket,
  });

  final int phone;
  final int operating;
  final int soldCount;
  final void Function(int index) onOpenBucket;

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      _BucketCard(
        icon: Icons.smartphone,
        title: '手机毛利',
        hint: '所有轮次损益（含退货/报废）',
        amount: phone,
        footnote: '$soldCount 单已结',
        onTap: () => onOpenBucket(1),
      ),
      _BucketCard(
        icon: Icons.receipt_long_outlined,
        title: '运营支出',
        hint: '房租、水电、推广、包装耗材',
        amount: -operating,
        footnote: '不跟货走的开销',
        onTap: () => onOpenBucket(2),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 560) {
          return Column(
            children: [
              for (var i = 0; i < cards.length; i++) ...[
                if (i > 0) const SizedBox(height: 10),
                cards[i]
                    .animate()
                    .fadeIn(
                      duration: 400.ms,
                      delay: (i * 70).ms,
                      curve: Curves.easeOut,
                    )
                    .slideY(
                      begin: 0.08,
                      duration: 460.ms,
                      delay: (i * 70).ms,
                      curve: Curves.easeOutCubic,
                    ),
              ],
            ],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < cards.length; i++) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: cards[i]
                      .animate()
                      .fadeIn(
                        duration: 400.ms,
                        delay: (i * 70).ms,
                        curve: Curves.easeOut,
                      )
                      .slideY(
                        begin: 0.08,
                        duration: 460.ms,
                        delay: (i * 70).ms,
                        curve: Curves.easeOutCubic,
                      ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _BucketCard extends StatelessWidget {
  const _BucketCard({
    required this.icon,
    required this.title,
    required this.hint,
    required this.amount,
    required this.footnote,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String hint;
  final int amount;
  final String footnote;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = moneyColor(amount, palette);

    return GlassCard(
      radius: 16,
      blur: 12,
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(icon, size: 17, color: color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: palette.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: palette.textSecondary,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              Money(amount).toYuanString(),
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                fontFeatures: kTabularFigures,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              hint,
              style: TextStyle(
                fontSize: 11,
                color: palette.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              footnote,
              style: TextStyle(
                fontSize: 11,
                color: palette.textSecondary.withValues(alpha: 0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 占比条：毛利与运营支出各占多少，一眼看出是「赚得少」还是「花得多」。
class _CompositionBar extends StatelessWidget {
  const _CompositionBar({required this.phone, required this.operating});

  final int phone;
  final int operating;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final base = phone.abs() + operating.abs();
    final phoneShare = base == 0 ? 0.0 : phone.abs() / base;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '毛利与运营支出',
              style: TextStyle(fontSize: 12, color: palette.textSecondary),
            ),
            const Spacer(),
            Text(
              '${(phoneShare * 100).toStringAsFixed(0)}% / '
              '${((1 - phoneShare) * 100).toStringAsFixed(0)}%',
              style: TextStyle(
                fontSize: 11,
                fontFeatures: kTabularFigures,
                color: palette.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: Row(
            children: [
              Expanded(
                flex: (phoneShare * 1000).round().clamp(1, 999),
                child: Container(height: 8, color: palette.profit),
              ),
              Expanded(
                flex: ((1 - phoneShare) * 1000).round().clamp(1, 999),
                child: Container(height: 8, color: palette.warning),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InStockNote extends StatelessWidget {
  const _InStockNote({required this.activeCount, required this.occupiedCents});

  final int activeCount;
  final int occupiedCents;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Icon(
          Icons.savings_outlined,
          size: 14,
          color: palette.textSecondary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            '在库 $activeCount 台 · 占用 '
            '${Money(occupiedCents).toYuanString()}，不算费用',
            style: TextStyle(fontSize: 12, color: palette.textSecondary),
          ),
        ),
      ],
    );
  }
}
