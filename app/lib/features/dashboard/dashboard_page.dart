import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/palette.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../data/dao/stat_dao.dart';
import '../../domain/enums.dart';
import '../../domain/money.dart';
import '../../domain/profit.dart';
import '../../ui/glass_card.dart';
import '../../ui/gradient_text.dart';
import '../../ui/particles.dart';
import '../../ui/rolling_number.dart';
import '../../ui/shimmer.dart';
import '../../ui/tap_scale.dart';
import '../books/book_ui.dart';
import '../item_edit/item_open.dart';
import '../item_list/item_list_page.dart';
import '../refunds/refund_pages.dart';

/// 看板上的数字／胶囊点开时用的跳转：带上标题和筛选口径，push 一页明细。
typedef _OpenItems = void Function(
  String title, {
  ItemStatus? status,
  Set<ItemStatus>? statuses,
  bool onlyLoss,
});

/// 看板：一眼看到「赚了多少、压了多少钱、还有多少没卖掉」。
///
/// 口径严格遵守 domain/profit.dart：
/// - 净到手 = 已实现利润 + 了结亏损
/// - 在途占用单独展示，**不计入利润**
class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({super.key});

  @override
  ConsumerState<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends ConsumerState<DashboardPage> {
  DashboardFilter _filter = DashboardFilter.all;

  /// 看板筛选：日期字段 + 区间。
  ///
  /// 分类筛选已经拿掉了 —— 看板回答的是「这段时间挣了多少」，按分类切一刀
  /// 只会把总数切碎，真正想看某个分类时去明细页筛更顺手。
  ///
  /// 默认「全部时间」：打开看板不该先被要求选个时间，看到的就是全部账。
  /// 筛选条件只在本地 state 里，不落库：它是「现在想怎么看」，不是一台
  /// 设备上的长期设定。
  Future<void> _pickFilter() async {
    final applied = await showBookFilterSheet(context, _filter);
    if (applied == null || !mounted) return;
    setState(() => _filter = applied);
  }

  /// 点开看板上的数字 / 胶囊，看这批单子到底是谁。
  ///
  /// 直接 push 一个新的明细页，而不是切底部 tab：tab 里的列表带着用户自己的
  /// 搜索词和状态，被看板覆盖掉再回来就找不回原样了。这里带上当前看板的时间
  /// 筛选；状态可以是一组（已卖出 = 已卖出 + 已到账），所以传 statuses。
  void _openItems(
    String title, {
    ItemStatus? status,
    Set<ItemStatus>? statuses,
    bool onlyLoss = false,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: ItemListPage(
            initialFilter: ItemFilter(
              status: status,
              statuses: statuses,
              onlyLoss: onlyLoss,
              dateField: _filter.range.isEmpty ? null : _filter.dateField,
              range: _filter.range,
            ),
          ),
        ),
      ),
    );
  }

  /// 「全部明细」：不带状态筛选，只带当前时间段。
  void _openAllItems() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('全部明细')),
          body: ItemListPage(
            initialFilter: ItemFilter(
              dateField: _filter.range.isEmpty ? null : _filter.dateField,
              range: _filter.range,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(profitSummaryProvider(_filter));

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final saved = await openItemEditor(context);
          if (!mounted || !saved) return;
          ref.invalidate(profitSummaryProvider);
        },
        icon: const Icon(Icons.add),
        label: const Text('记一笔'),
      ),
      body: Stack(
        children: [
          // 页面底渐变 + 常驻粒子：粒子只在看板出现，别的页不铺，
          // 否则每一页都在动，反而没有「哪里是重点」。
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: context.palette.pageGradient),
            ),
          ),
          const Positioned.fill(child: AmbientParticles()),
          Positioned.fill(
            child: async.when(
              loading: () => const DashboardSkeleton(),
              error: (err, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('读取数据失败：$err'),
                ),
              ),
              data: (agg) {
                // 没有任何一条记录时才显示空态。判据用计数而不是和
                // ProfitSummary.empty 比较对象——那是 const 常量，比较字段更可靠。
                final empty =
                    agg.summary.closedCount == 0 && agg.summary.activeCount == 0;
                if (empty) return const _EmptyDashboard();
                return _DashboardBody(
                  aggregate: agg,
                  filter: _filter,
                  onFilterTap: _pickFilter,
                  onOpenItems: _openItems,
                  onOpenAll: _openAllItems,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyDashboard extends StatelessWidget {
  const _EmptyDashboard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inventory_2_outlined, size: 56, color: scheme.outline),
            const SizedBox(height: 16),
            Text('还没有记录', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              '点右下角「记一笔」添加第一件商品，填上买入价，卖出后这里就会出现盈亏。',
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({
    required this.aggregate,
    required this.filter,
    required this.onFilterTap,
    required this.onOpenItems,
    required this.onOpenAll,
  });

  final ProfitAggregate aggregate;
  final DashboardFilter filter;
  final VoidCallback onFilterTap;

  /// 数字点开看明细。由页面 state 提供，body 只负责把口径传下去。
  final _OpenItems onOpenItems;

  /// 「全部明细」入口：不带状态筛选地打开列表页。
  final VoidCallback onOpenAll;

  @override
  Widget build(BuildContext context) {
    final summary = aggregate.summary;
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        BookFilterBar(filter: filter, onTap: onFilterTap),
        const SizedBox(height: 12),
        _HeroCard(aggregate: aggregate, onOpenItems: onOpenItems)
            .animate()
            .fadeIn(duration: 420.ms, curve: Curves.easeOut)
            .slideY(
              begin: 0.05,
              duration: 520.ms,
              curve: Curves.easeOutCubic,
            ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: onOpenAll,
            icon: const Icon(Icons.list_alt_outlined, size: 16),
            label: const Text('全部明细'),
          ),
        ),
        const SizedBox(height: 8),
        _SectionLabel('账本与占用'),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, c) {
            final cards = [
              _MetricCard(
                title: '已到账',
                value: Money(aggregate.receivedProfitCents).toYuanString(),
                hint: '${summary.completedCount} 单已到账',
                color: context.palette.profit,
                icon: Icons.account_balance_wallet_outlined,
                details: [
                  (
                    '已收货款',
                    Money(aggregate.receivedProceedsCents).toYuanString(),
                  ),
                  (
                    '手机成本',
                    Money(aggregate.receivedBuyCostCents).toYuanString(),
                  ),
                  ('总杂费', Money(aggregate.receivedExpenseCents).toYuanString()),
                ],
                footnote: '钱真的到手才算；亏钱的单也已经扣在毛利里',
                onTap: () => onOpenItems('已到账', status: ItemStatus.completed),
              ),
              _MetricCard(
                title: '待到账',
                value: Money(aggregate.pendingProfitCents).toYuanString(),
                hint: '${summary.receivableCount} 单钱还没到',
                color: context.palette.receivable,
                icon: Icons.hourglass_bottom,
                details: [
                  (
                    '待收货款',
                    Money(aggregate.pendingProceedsCents).toYuanString(),
                  ),
                  (
                    '手机成本',
                    Money(aggregate.pendingBuyCostCents).toYuanString(),
                  ),
                  ('总杂费', Money(aggregate.pendingExpenseCents).toYuanString()),
                ],
                footnote: '货已卖出、钱还在路上；亏钱的单也在这里',
                onTap: () => onOpenItems('待到账', status: ItemStatus.sold),
              ),
              _MetricCard(
                title: '了结亏损',
                value: Money(summary.closedLossCents).toYuanString(),
                hint: '${summary.lossCount} 单亏钱',
                color: context.palette.loss,
                icon: Icons.trending_down,
                footnote: '只算负的单：贱卖、退货净退款为负、报废、取消成交。'
                    '这些负值已经算进上面的卡，这里只是拆开看是哪几单，不要重复相加',
                onTap: () => onOpenItems('了结亏损', onlyLoss: true),
              ),
              _MetricCard(
                title: '在途占用',
                value: Money(summary.capitalOccupiedCents).toYuanString(),
                hint: '${summary.activeCount} 件未卖出（含退货待处理）',
                color: context.palette.warning,
                icon: Icons.savings_outlined,
                footnote: '压在手上的钱，不是亏损，卖掉才能变成利润',
                onTap: () => onOpenItems(
                  '在途占用',
                  statuses: const {
                    ItemStatus.inStock,
                    ItemStatus.listed,
                    ItemStatus.returned,
                  },
                ),
              ),
              _MetricCard(
                title: '退货退款',
                value: Money(aggregate.returnProfitCents).toYuanString(),
                hint:
                    '${aggregate.returnCount} 单 · 退款 '
                    '${Money(aggregate.refundTotalCents).toYuanString()}',
                color: aggregate.returnProfitCents < 0
                    ? context.palette.loss
                    : context.palette.profit,
                icon: Icons.assignment_return_outlined,
                details: [
                  (
                    '退款合计',
                    Money(-aggregate.refundTotalCents).toYuanString(),
                  ),
                  (
                    '原收款',
                    Money(aggregate.refundedProceedsCents).toYuanString(),
                  ),
                  (
                    '净留存',
                    Money(
                      aggregate.refundedProceedsCents -
                          aggregate.refundTotalCents,
                    ).toYuanString(),
                  ),
                ],
                footnote: '退货只算净退款；费用已计入手机成本，机器回到在途',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ReturnsPage(filter: filter),
                  ),
                ),
              ),
              _MetricCard(
                title: '退卖家',
                value: Money(aggregate.sellerReturnProfitCents).toYuanString(),
                hint:
                    '${aggregate.sellerReturnCount} 单 · 退款 '
                    '${Money(aggregate.sellerRefundCents).toYuanString()}',
                color: aggregate.sellerReturnProfitCents < 0
                    ? context.palette.loss
                    : context.palette.profit,
                icon: Icons.keyboard_return,
                details: [
                  (
                    '退款合计',
                    Money(aggregate.sellerRefundCents).toYuanString(),
                  ),
                  (
                    '发生费用',
                    Money(aggregate.sellerReturnExpenseCents).toYuanString(),
                  ),
                  (
                    '净亏损',
                    Money(aggregate.sellerReturnProfitCents).toYuanString(),
                  ),
                ],
                footnote: '风险库退货给卖家：亏损 = (买入 − 退款) + 费用 + 售后，'
                    '退款默认已到账',
                onTap: () => onOpenItems(
                  '退卖家',
                  statuses: const {ItemStatus.returnedToSeller},
                ),
              ),
              _MetricCard(
                title: '售后',
                value: Money(-aggregate.afterSaleTotalCents).toYuanString(),
                hint: '${aggregate.afterSaleCount} 笔',
                color: context.palette.warning,
                icon: Icons.build_outlined,
                details: [
                  (
                    '已进损益',
                    Money(-aggregate.afterSaleInPnlCents).toYuanString(),
                  ),
                  (
                    '在途整备',
                    Money(-aggregate.afterSaleCapitalizedCents).toYuanString(),
                  ),
                ],
                footnote: '卖出后的维修 / 赠送；在库整备计入在途，等最终卖出/报废才进损益',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AfterSalesPage(filter: filter),
                  ),
                ),
              ),
            ];

            if (c.maxWidth < 720) {
              return Column(
                children: [
                  for (var i = 0; i < cards.length; i++) ...[
                    if (i > 0) const SizedBox(height: 12),
                    _stagger(cards[i], i),
                  ],
                ],
              );
            }
            // 宽屏每行两张。IntrinsicHeight 让同一行两张卡等高，
            // 否则 footnote 行数不同会一高一低。
            return Column(
              children: [
                for (var row = 0; row * 2 < cards.length; row++) ...[
                  if (row > 0) const SizedBox(height: 12),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var col = 0; col < 2; col++)
                          if (row * 2 + col < cards.length) ...[
                            if (col > 0) const SizedBox(width: 12),
                            Expanded(
                              child: _stagger(cards[row * 2 + col], row * 2 + col),
                            ),
                          ],
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        _SectionLabel('效率指标'),
        const SizedBox(height: 8),
        GlassCard(
          radius: 14,
          blur: 12,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _KvRow(
                label: '平均每单利润',
                value: summary.averageRealizedCents == null
                    ? '—'
                    : Money(summary.averageRealizedCents!).toYuanString(),
              ),
              const Divider(height: 24),
              _KvRow(
                label: '已实现利润率',
                value: _rateText(
                  summary.realizedMarginRate(aggregate.realizedCostCents),
                ),
              ),
              const Divider(height: 24),
              _KvRow(
                label: '已了结单数',
                value: '${summary.closedCount} 单',
              ),
              const Divider(height: 24),
              _KvRow(
                label: '已售成本合计',
                value: Money(aggregate.realizedCostCents).toYuanString(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _SectionLabel('每月卖出'),
        const SizedBox(height: 8),
        _MonthlySoldCard(filter: filter),
        const SizedBox(height: 16),
        _Note(
          '利润率的分母只是已售商品的成本，不含还在手上的货。'
          '把在途占用算进分母会让利润率看着很低，失去参考意义。',
          color: scheme,
        ),
      ],
    );
  }

  /// 卡片错峰入场：0 / 60 / 120 / 180ms。
  ///
  /// 只给卡片用，section 标题不加 —— 标题也跟着浮起来会让整页像在「加载」。
  static Widget _stagger(Widget child, int index) {
    final delay = (index * 60).ms;
    return child.animate().fadeIn(
          duration: 420.ms,
          delay: delay,
          curve: Curves.easeOut,
        ).slideY(
          begin: 0.08,
          duration: 480.ms,
          delay: delay,
          curve: Curves.easeOutCubic,
        );
  }

  static String _rateText(double? rate) {
    if (rate == null) return '—';
    return '${(rate * 100).toStringAsFixed(1)}%';
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.aggregate, required this.onOpenItems});

  final ProfitAggregate aggregate;
  final _OpenItems onOpenItems;

  @override
  Widget build(BuildContext context) {
    final summary = aggregate.summary;
    // 手机类只管卖货：这里是「全部成交轮次的毛利」，运营支出在总类页再扣。
    final total = summary.totalProfitCents;
    final money = Money(total).toYuanString();
    final glowColor = total >= 0 ? context.palette.profit : context.palette.loss;

    return TapScale(
      scale: 0.985,
      haptic: false,
      child: GlassCard(
        radius: 20,
        blur: 24,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
        tint: glowColor,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 视差底光：滚得越远，光斑越往上飘，制造「卡在浮着」的错觉
            Positioned(
              right: -50,
              top: -70,
              child: _Parallax(
                factor: 0.10,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        glowColor.withValues(alpha: 0.20),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '手机毛利',
                      style: TextStyle(
                        fontSize: 13,
                        color: context.palette.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Tooltip(
                      message: '所有成交轮次的损益之和：'
                          '已到账 + 待到账 + 退货 + 报废 + 取消。'
                          '在途占用不是利润；运营支出在总类页再扣。',
                      child: Icon(
                        Icons.info_outline,
                        size: 15,
                        color: context.palette.textSecondary.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                GradientText(
                  money,
                  gradient: moneyGradient(total, context.palette),
                  glow: 14,
                  glowColor: glowColor,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    height: 1.05,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _Pill(
                      text: '已卖出 ${summary.soldCount}',
                      color: context.palette.profit,
                      onTap: () => onOpenItems(
                        '已卖出',
                        statuses: const {
                          ItemStatus.sold,
                          ItemStatus.completed,
                        },
                      ),
                    ),
                    const SizedBox(width: 6),
                    _Pill(
                      text: '待收 ${summary.receivableCount}',
                      color: context.palette.receivable,
                      onTap: () =>
                          onOpenItems('待收货款', status: ItemStatus.sold),
                    ),
                    const SizedBox(width: 6),
                    _Pill(
                      text: '未卖 ${summary.activeCount}',
                      color: context.palette.warning,
                      onTap: () => onOpenItems(
                        '未卖出',
                        statuses: const {
                          ItemStatus.inStock,
                          ItemStatus.listed,
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 跟随主滚动控制器做反向位移的层。
///
/// ListView 自带 `PrimaryScrollController`，所以这里不必自己维护 controller。
/// [factor] 是位移比例：0.10 背景、0.25 粒子、1.0 就是普通滚动（不用包）。
class _Parallax extends StatefulWidget {
  const _Parallax({required this.child, required this.factor});

  final Widget child;
  final double factor;

  @override
  State<_Parallax> createState() => _ParallaxState();
}

class _ParallaxState extends State<_Parallax>
    with SingleTickerProviderStateMixin {
  ScrollController? _controller;
  late final AnimationController _idle;

  @override
  void initState() {
    super.initState();
    // 拿不到 controller 时也得有个可监听的 animation，否则 AnimatedBuilder 报错。
    _idle = AnimationController(vsync: this, duration: Duration.zero);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _controller = PrimaryScrollController.maybeOf(context));
    });
  }

  @override
  void dispose() {
    _idle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animation = _controller ?? _idle;
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final c = _controller;
        final offset = (c != null && c.hasClients) ? c.offset : 0.0;
        return Transform.translate(
          offset: Offset(0, -offset * widget.factor),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// 小胶囊标签。带 [onTap] 时整颗可点，末尾带一个箭头暗示「点得动」。
class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.color, this.onTap});

  final String text;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      padding: const EdgeInsets.fromLTRB(9, 4, 7, 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.22), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
              fontFeatures: kTabularFigures,
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: 1),
            Icon(Icons.chevron_right, size: 12, color: color),
          ],
        ],
      ),
    );
    if (onTap == null) return pill;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: pill,
    );
  }
}

/// 近 12 个月每月卖出多少台。
///
/// 口径在 StatDao.monthlySoldCounts 里：只算「已卖出 / 已完成」，按卖出日期归月，
/// 退货和报废不算 —— 它们没有真正卖出去。
class _MonthlySoldCard extends ConsumerWidget {
  const _MonthlySoldCard({required this.filter});

  final DashboardFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(monthlySoldProvider(filter));

    return async.when(
      loading: () => const SizedBox(
        height: 72,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (err, _) => GlassCard(
        radius: 14,
        blur: 12,
        padding: const EdgeInsets.all(16),
        child: Text('读取失败：$err'),
      ),
      data: (rows) {
        if (rows.isEmpty || rows.every((r) => r.count == 0)) {
          return GlassCard(
            radius: 14,
            blur: 12,
            padding: const EdgeInsets.all(16),
            child: Text(
              '最近 12 个月还没有卖出的记录。',
              style: TextStyle(
                color: context.palette.textSecondary,
                height: 1.45,
              ),
            ),
          );
        }

        var max = 0;
        for (final r in rows) {
          if (r.count > max) max = r.count;
        }
        // 数据是从旧到新排的，倒过来显示，最近一个月在最上面。
        final ordered = rows.reversed.toList();

        return GlassCard(
          radius: 14,
          blur: 12,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            children: [
              for (final r in ordered) _MonthlySoldRow(row: r, max: max),
              const SizedBox(height: 8),
              Text(
                '按卖出日期归月。退货和报废的单子不算，它们没有真正卖出去。',
                style: TextStyle(
                  fontSize: 11,
                  color: context.palette.textSecondary.withValues(alpha: 0.72),
                  height: 1.45,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MonthlySoldRow extends StatelessWidget {
  const _MonthlySoldRow({required this.row, required this.max});

  final MonthlySoldCount row;
  final int max;

  @override
  Widget build(BuildContext context) {
    final ratio = max == 0 ? 0.0 : (row.count / max).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 66,
            child: Text(
              row.label,
              style: TextStyle(
                fontSize: 12,
                color: context.palette.textSecondary,
                fontFeatures: kTabularFigures,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 8,
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: context.palette.cardFill,
                borderRadius: BorderRadius.circular(3),
              ),
              child: FractionallySizedBox(
                widthFactor: ratio,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: context.palette.accent,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              '${row.count}',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: context.palette.textPrimary,
                fontFeatures: kTabularFigures,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.hint,
    required this.color,
    required this.icon,
    required this.footnote,
    this.details = const <(String, String)>[],
    this.onTap,
  });

  final String title;
  final String value;
  final String hint;
  final Color color;
  final IconData icon;
  final String footnote;

  /// 可选的三行小明细（如 货款 / 成本 / 杂费），渲染在提示语下方。
  final List<(String, String)> details;

  /// 点了去哪。null = 这张卡只是个数字，点不动。
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = GlassCard(
      radius: 14,
      blur: 12,
      padding: const EdgeInsets.all(16),
      tint: color,
      // 点击交给 GlassCard 自己：它内层的手势层会赢下竞技场，套在外面的
      // GestureDetector 收不到点击（五张卡曾因此全部点不动）。
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                  ),
                ),
              ),
              // 带 onTap 的卡末尾放个箭头：和看板上的胶囊同一套暗示，
              // 否则「整卡能点」这件事只有点过的人才知道。
              if (onTap != null)
                Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: color.withValues(alpha: 0.8),
                ),
            ],
          ),
          const SizedBox(height: 12),
          RollingNumber(
            text: value,
            color: color,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: context.palette.textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            hint,
            style: TextStyle(fontSize: 12, color: context.palette.textSecondary),
          ),
          if (details.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final d in details)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 1),
                child: Row(
                  children: [
                    Text(
                      d.$1,
                      style: TextStyle(
                        fontSize: 11,
                        color: context.palette.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      d.$2,
                      style: TextStyle(
                        fontSize: 12,
                        fontFeatures: kTabularFigures,
                        color: context.palette.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 10),
          Text(
            footnote,
            style: TextStyle(
              fontSize: 11,
              color: context.palette.textSecondary.withValues(alpha: 0.72),
              height: 1.45,
            ),
          ),
        ],
      ),
    );
    return card;
  }
}

class _KvRow extends StatelessWidget {
  const _KvRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: scheme.onSurfaceVariant)),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontFeatures: kTabularFigures,
          ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text, {required this.color});

  final String text;
  final ColorScheme color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.lightbulb_outline, size: 16, color: color.outline),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 12, color: color.onSurfaceVariant, height: 1.5),
          ),
        ),
      ],
    );
  }
}
