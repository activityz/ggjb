import 'package:flutter/material.dart';

import '../../app/palette.dart';
import '../../domain/intake_rules.dart';

/// 两轮不一致时用户能做的两件事。
enum RoundsDiffAction {
  /// 留在二审页，自己重新核对后改结论。
  recheck,

  /// 整单退回一审重验（二审已填内容保留，只作废签名）。
  backToFirst,
}

/// 列出「项名 / 一审 / 二审」，让用户选下一步。
Future<RoundsDiffAction?> showRoundsDiffSheet(
  BuildContext context,
  List<InspectionDiff> diffs,
) {
  return showModalBottomSheet<RoundsDiffAction>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      final theme = Theme.of(ctx);
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '两轮结论不一致（${diffs.length} 项）',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '结论完全一致才能入库。可以自己重新核对这几项后改结论；'
                '或退回一审重验 —— 退回不会清掉你已经填的内容，只是作废二审签名。',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final diff in diffs)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(diff.step.title),
                        trailing: Text(
                          '一审 ${diff.firstLabel} / 二审 ${diff.secondLabel}',
                          style: TextStyle(
                            color: ctx.palette.loss,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.of(ctx).pop(RoundsDiffAction.backToFirst),
                      child: const Text('退回一审重验'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () =>
                          Navigator.of(ctx).pop(RoundsDiffAction.recheck),
                      child: const Text('我重新核对'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
