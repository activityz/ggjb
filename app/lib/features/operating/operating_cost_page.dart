import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/palette.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../data/db/app_database.dart';
import '../../domain/date_period.dart';
import '../../domain/dict_seeds.dart';
import '../../domain/money.dart';
import '../../domain/operating_groups.dart';
import '../../ui/glass_card.dart';
import '../../ui/gradient_text.dart';
import '../books/book_ui.dart';
import '../common/dict_field.dart';

/// 运营类：不跟某一件货走的开销。
///
/// 单独一张表、单独一页，而不是塞进 expenses：费用永远挂在某个商品上，
/// 运营成本没有那件商品。混在一起以后每个报表都要问一句「这条有没有 itemId」。
///
/// 三类账本里它只回答一个问题：这段时间一共花了多少、花在哪几栏。
/// 所以页面上先给「按细项分组小计」，再给明细列表；点某一栏就筛出那一栏。
class OperatingCostPage extends ConsumerStatefulWidget {
  const OperatingCostPage({super.key});

  @override
  ConsumerState<OperatingCostPage> createState() => _OperatingCostPageState();
}

class _OperatingCostPageState extends ConsumerState<OperatingCostPage> {
  DashboardFilter _filter = DashboardFilter.all;

  /// 当前选中的细项分组；null = 全部。
  String? _group;

  Future<void> _pickFilter() async {
    final applied = await showBookFilterSheet(context, _filter);
    if (applied == null || !mounted) return;
    setState(() => _filter = applied);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final async = ref.watch(operatingCostsProvider(_filter));
    final total = ref.watch(operatingTotalProvider(_filter)).value ?? 0;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEditor(context, ref, null),
        icon: const Icon(Icons.add),
        label: const Text('记一笔'),
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('读取失败：$err')),
        data: (allRows) {
          final groups = OperatingGroups.of(allRows);
          final rows = _group == null
              ? allRows
              : allRows
                    .where((r) => OperatingGroups.bucketOf(r.kind) == _group)
                    .toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
            children: [
              BookFilterBar(filter: _filter, onTap: _pickFilter),
              const SizedBox(height: 12),
              _TotalHero(totalCents: total, count: allRows.length),
              const SizedBox(height: 16),
              if (groups.isNotEmpty) ...[
                Text(
                  '按细项',
                  style: TextStyle(
                    fontSize: 12,
                    color: palette.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              if (groups.isEmpty)
                _EmptyHint(filterIsAll: _filter.isAll)
              else ...[
                GlassCard(
                  radius: 14,
                  blur: 12,
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (var i = 0; i < groups.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        _GroupRow(
                          group: groups[i],
                          selected: _group == groups[i].label,
                          onTap: () => setState(
                            () => _group = _group == groups[i].label
                                ? null
                                : groups[i].label,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                if (_group != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      '只看「$_group」，共 ${rows.length} 笔；再点一次该分组取消',
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.textSecondary,
                      ),
                    ),
                  ),
                for (final row in rows) ...[
                  _CostTile(
                    row: row,
                    onTap: () => _openEditor(context, ref, row),
                    onDelete: () => _confirmDelete(context, ref, row),
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            ],
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    OperatingCost row,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('删掉这条？'),
        content: Text(
          '${row.kind} ${Money(row.amountCents).toYuanString()}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('算了'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('删掉'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(operatingDaoProvider).softDelete(row.id);
    // 软删之后三处要一起失效：列表、合计、看板汇总。
    // 少了这一步，删完列表和合计都不动，得退出页面再进来才看得到。
    ref.invalidate(operatingCostsProvider);
    ref.invalidate(operatingTotalProvider);
    ref.invalidate(profitSummaryProvider);
  }

  Future<void> _openEditor(
    BuildContext context,
    WidgetRef ref,
    OperatingCost? row,
  ) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _CostEditorDialog(existing: row),
    );
    if (saved == true) {
      ref.invalidate(operatingCostsProvider);
      ref.invalidate(operatingTotalProvider);
      ref.invalidate(profitSummaryProvider);
    }
  }
}

/// 运营类的合计大卡：这段时间一共花了多少、几笔。
class _TotalHero extends StatelessWidget {
  const _TotalHero({required this.totalCents, required this.count});

  final int totalCents;
  final int count;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return GlassCard(
      radius: 20,
      blur: 22,
      tint: palette.warning,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: palette.warning.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  Icons.receipt_long_outlined,
                  size: 17,
                  color: palette.warning,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '总费用',
                style: TextStyle(
                  fontSize: 13,
                  letterSpacing: 0.5,
                  color: palette.textSecondary,
                ),
              ),
              const Spacer(),
              Text(
                '$count 笔',
                style: TextStyle(fontSize: 12, color: palette.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GradientText(
            Money(totalCents).toYuanString(),
            gradient: moneyGradient(totalCents, palette),
            glow: 12,
            glowColor: palette.warning,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              height: 1.05,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// 分组小计的一行：细项 / 笔数 / 金额。点一下筛出这一栏。
class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.group,
    required this.selected,
    required this.onTap,
  });

  final OperatingGroup group;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      child: Container(
        color: selected ? palette.accent.withValues(alpha: 0.08) : null,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Text(
                    group.label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: palette.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${group.count} 笔',
                    style: TextStyle(
                      fontSize: 11,
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              Money(group.amountCents).toYuanString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFeatures: kTabularFigures,
                color: palette.textPrimary,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              selected ? Icons.filter_alt : Icons.filter_alt_outlined,
              size: 16,
              color: selected ? palette.accent : palette.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

/// 明细列表的一行。
class _CostTile extends StatelessWidget {
  const _CostTile({
    required this.row,
    required this.onTap,
    required this.onDelete,
  });

  final OperatingCost row;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.cardFill,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          row.kind,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: palette.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          DateRange.formatDate(row.spentAt),
                          style: TextStyle(
                            fontSize: 11,
                            color: palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    if ((row.note ?? '').isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        row.note!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                Money(row.amountCents).toYuanString(),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: palette.textPrimary,
                ),
              ),
              IconButton(
                tooltip: '删除',
                icon: const Icon(Icons.delete_outline, size: 18),
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({required this.filterIsAll});

  final bool filterIsAll;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 44,
            color: palette.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 12),
          Text(
            filterIsAll ? '还没记过运营成本' : '这段时间没有运营成本',
            style: TextStyle(color: palette.textSecondary),
          ),
          const SizedBox(height: 6),
          Text(
            '房租、水电、推广、包装耗材这些不跟某一件货走的钱记在这里；'
            '运费、手续费属于某一单的，记在那一单上。',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: palette.textSecondary.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _CostEditorDialog extends ConsumerStatefulWidget {
  const _CostEditorDialog({required this.existing});

  final OperatingCost? existing;

  @override
  ConsumerState<_CostEditorDialog> createState() => _CostEditorDialogState();
}

class _CostEditorDialogState extends ConsumerState<_CostEditorDialog> {
  late final TextEditingController _amount = TextEditingController(
    text: widget.existing == null
        ? ''
        : Money(widget.existing!.amountCents).toPlainString(),
  );
  late final TextEditingController _kind = TextEditingController(
    text: widget.existing?.kind ?? '',
  );
  late final TextEditingController _note = TextEditingController(
    text: widget.existing?.note ?? '',
  );
  late DateTime _spentAt = widget.existing?.spentAt ?? DateTime.now();
  String? _amountError;
  String? _kindError;
  bool _saving = false;

  @override
  void dispose() {
    _amount.dispose();
    _kind.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing == null ? '记一笔运营成本' : '改一下'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DictField(
              controller: _kind,
              label: '花在哪 *',
              kind: DictSeeds.kindOperating,
              hint: '点这里选，字典里能自己加',
            ),
            if (_kindError != null) ...[
              const SizedBox(height: 4),
              Text(
                _kindError!,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: 14),
            TextField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: '金额（元）*',
                hintText: '例：1200',
                errorText: _amountError,
              ),
            ),
            const SizedBox(height: 14),
            InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  initialDate: _spentAt,
                  helpText: '这笔钱哪天花的',
                );
                if (picked != null) setState(() => _spentAt = picked);
              },
              child: InputDecorator(
                decoration: const InputDecoration(labelText: '日期 *'),
                child: Row(
                  children: [
                    Expanded(child: Text(DateRange.formatDate(_spentAt))),
                    const Icon(Icons.calendar_today_outlined, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _note,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: '备注',
                hintText: '不填也行',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: _saving
              ? null
              : () async {
                  final amount = Money.tryParseYuan(_amount.text);
                  final kind = _kind.text.trim();
                  setState(() {
                    _amountError = _amount.text.trim().isEmpty
                        ? '必须填金额'
                        : (amount == null ? '格式不对，填数字' : null);
                    _kindError = kind.isEmpty ? '必须选一个类别' : null;
                  });
                  if (_amountError != null || _kindError != null) return;
                  setState(() => _saving = true);
                  final dao = ref.read(operatingDaoProvider);
                  final deviceId = ref.read(deviceIdProvider);
                  final note = _note.text.trim();
                  if (widget.existing == null) {
                    await dao.insert(
                      spentAt: _spentAt,
                      kind: kind,
                      amountCents: amount!.cents,
                      deviceId: deviceId,
                      note: note.isEmpty ? null : note,
                    );
                  } else {
                    await dao.update(
                      id: widget.existing!.id,
                      spentAt: _spentAt,
                      kind: kind,
                      amountCents: amount!.cents,
                      note: note.isEmpty ? null : note,
                    );
                  }
                  if (!mounted) return;
                  Navigator.pop(this.context, true);
                },
          child: const Text('存下'),
        ),
      ],
    );
  }
}
