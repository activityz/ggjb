import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/palette.dart';
import '../../data/db/app_database.dart';
import '../../data/repo/item_repository.dart';
import '../../domain/enums.dart';
import '../../domain/image_pipeline.dart';
import '../../domain/inspection_steps.dart';
import 'attachment_viewer.dart';
import 'inspection_session.dart';

/// 验机页：15 项结论 + 每项附件。一审 / 二审共用。
///
/// - 二审也走这里，但由调用方传入**二审核自己的** session，绝不预填一审结论。
/// - [onSubmit] 为空表示「完成并把结果带回上一页」（一审在「记一笔」里保存）；
///   非空则由调用方接管（二审要签名、比对、落库）。
class InspectionPage extends ConsumerStatefulWidget {
  const InspectionPage({
    super.key,
    required this.title,
    required this.session,
    this.hint,
    this.completeLabel = '完成',
    this.onSubmit,
  });

  final String title;
  final InspectionSession session;
  final String? hint;
  final String completeLabel;
  final Future<void> Function(BuildContext context, InspectionSession session)?
  onSubmit;

  @override
  ConsumerState<InspectionPage> createState() => _InspectionPageState();
}

class _InspectionPageState extends ConsumerState<InspectionPage> {
  final ImagePipeline _pipeline = ImagePipeline();
  bool _busy = false;

  InspectionSession get _session => widget.session;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: DecoratedBox(
        decoration: BoxDecoration(gradient: context.palette.pageGradient),
        child: Column(
          children: [
            if (widget.hint != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Text(
                  widget.hint!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: inspectionSteps.length,
                itemBuilder: (_, index) => _stepCard(index),
              ),
            ),
            _bottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _stepCard(int index) {
    final step = inspectionSteps[index];
    final theme = Theme.of(context);
    final result = _session.results[step.key];
    final stored = _session.storedFor(step.key);
    final pending = _session.pendingFiles
        .asMap()
        .entries
        .where((e) => e.value.stepKey == step.key)
        .toList();

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${index + 1}. ${step.title}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showDetail(step),
                  icon: const Icon(Icons.menu_book_outlined, size: 16),
                  label: const Text('详情'),
                ),
              ],
            ),
            Row(
              children: [
                _Choice(
                  label: InspectionResult.pass.label,
                  selected: result == InspectionResult.pass,
                  color: context.palette.profit,
                  onTap: () => setState(
                    () => _session.results[step.key] = InspectionResult.pass,
                  ),
                ),
                const SizedBox(width: 10),
                _Choice(
                  label: InspectionResult.fail.label,
                  selected: result == InspectionResult.fail,
                  color: context.palette.loss,
                  onTap: () => setState(
                    () => _session.results[step.key] = InspectionResult.fail,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_session.countFor(step.key)} 个附件',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                IconButton(
                  tooltip: '添加图片 / 视频 / 文件',
                  onPressed: _busy ? null : () => _pickFile(step),
                  icon: const Icon(Icons.attach_file, size: 20),
                ),
              ],
            ),
            if (stored.isNotEmpty || pending.isNotEmpty)
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final file in stored)
                    _AttachmentTile(
                      label: Text(_storedLabel(file)),
                      thumb: file.thumb,
                      icon: _iconFor(file.mime),
                      onTap: () => showStoredAttachmentPreview(
                        context,
                        ref,
                        attachmentId: file.id,
                        mime: file.mime,
                        sizeBytes: file.sizeBytes,
                      ),
                      onDelete: () => setState(
                        () => _session.removeStored(file.id),
                      ),
                    ),
                  for (final entry in pending)
                    _AttachmentTile(
                      label: Text(entry.value.name),
                      thumb: entry.value.thumb,
                      icon: _iconFor(entry.value.mime),
                      onTap: () => showAttachmentPreview(
                        context,
                        bytes: entry.value.bytes,
                        mime: entry.value.mime,
                        name: entry.value.name,
                      ),
                      onDelete: () =>
                          setState(() => _session.removePending(entry.key)),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar() {
    final theme = Theme.of(context);
    final progress = '${_session.filled}/${inspectionSteps.length}';
    final failText = _session.fails > 0 ? ' · 未通过 ${_session.fails}' : '';
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: [
            Text(
              '已填 $progress$failText',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: _busy ? null : _submit,
              icon: const Icon(Icons.check),
              label: Text(widget.completeLabel),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_session.complete) {
      _toast('还有 ${inspectionSteps.length - _session.filled} 项没填');
      return;
    }
    final submit = widget.onSubmit;
    if (submit == null) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() => _busy = true);
    try {
      await submit(context, widget.session);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showDetail(InspectionStep step) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  step.title,
                  style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                SelectableText(
                  step.detail,
                  style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickFile(InspectionStep step) async {
    final kind = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.image_outlined),
              title: const Text('图片'),
              onTap: () => Navigator.pop(ctx, 'image'),
            ),
            ListTile(
              leading: const Icon(Icons.videocam_outlined),
              title: const Text('视频'),
              onTap: () => Navigator.pop(ctx, 'video'),
            ),
            ListTile(
              leading: const Icon(Icons.attach_file),
              title: const Text('文件'),
              onTap: () => Navigator.pop(ctx, 'file'),
            ),
          ],
        ),
      ),
    );
    if (kind == null) return;

    final result = await FilePicker.pickFiles(
      type: switch (kind) {
        'image' => FileType.image,
        'video' => FileType.video,
        _ => FileType.any,
      },
      allowMultiple: true,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    var rejected = 0;
    for (final file in result.files) {
      final bytes = file.bytes;
      if (bytes == null) continue;
      if (bytes.length > maxInspectionFileBytes) {
        rejected++;
        continue;
      }
      if (kind == 'image') {
        try {
          final processed = await _pipeline.process(bytes);
          _session.pendingFiles.add(
            InspectionFileDraft(
              stepKey: step.key,
              name: file.name,
              mime: 'image/jpeg',
              bytes: processed.bytes,
              thumb: processed.thumb,
              width: processed.width,
              height: processed.height,
            ),
          );
        } on ImagePipelineException {
          rejected++;
        }
      } else {
        _session.pendingFiles.add(
          InspectionFileDraft(
            stepKey: step.key,
            name: file.name,
            mime: mimeOfName(file.name),
            bytes: Uint8List.fromList(bytes),
          ),
        );
      }
    }
    if (!mounted) return;
    setState(() {});
    if (rejected > 0) {
      _toast('$rejected 个文件没加上（超过 50 MB 或无法解析）');
    }
  }

  String _storedLabel(Attachment file) {
    final kb = (file.sizeBytes / 1024).round();
    if (file.mime.startsWith('image/')) return '图片 · ${kb}KB';
    if (file.mime.startsWith('video/')) return '视频 · ${kb}KB';
    return '文件 · ${kb}KB';
  }

  IconData _iconFor(String mime) {
    if (mime.startsWith('image/')) return Icons.image_outlined;
    if (mime.startsWith('video/')) return Icons.videocam_outlined;
    return Icons.attach_file;
  }

  void _toast(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }
}

/// 附件小块：缩略图 + 名字 + 删除；点开即预览。
class _AttachmentTile extends StatelessWidget {
  const _AttachmentTile({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.onDelete,
    this.thumb,
  });

  final Widget label;
  final IconData icon;
  final Uint8List? thumb;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.fromLTRB(4, 2, 2, 2),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withAlpha(60),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: thumb == null
                  ? SizedBox(
                      width: 26,
                      height: 26,
                      child: Icon(icon, size: 16),
                    )
                  : Image.memory(
                      thumb!,
                      width: 26,
                      height: 26,
                      fit: BoxFit.cover,
                    ),
            ),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 150),
              child: DefaultTextStyle(
                style: theme.textTheme.bodySmall ?? const TextStyle(),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                child: label,
              ),
            ),
            IconButton(
              tooltip: '删除',
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              padding: EdgeInsets.zero,
              onPressed: onDelete,
              icon: const Icon(Icons.close, size: 14),
            ),
          ],
        ),
      ),
    );
  }
}

/// 一枚单选按钮（不用 Radio 的 groupValue，避免新版本弃用告警）。
class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              size: 20,
              color: selected ? color : Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: selected ? color : null,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 按扩展名猜 MIME。附件类型只用来展示与导出，不做内容嗅探。
String mimeOfName(String name) {
  final dot = name.lastIndexOf('.');
  final ext = dot < 0 ? '' : name.substring(dot + 1).toLowerCase();
  return switch (ext) {
    'jpg' || 'jpeg' => 'image/jpeg',
    'png' => 'image/png',
    'heic' => 'image/heic',
    'gif' => 'image/gif',
    'webp' => 'image/webp',
    'mp4' => 'video/mp4',
    'mov' => 'video/quicktime',
    'avi' => 'video/x-msvideo',
    'mkv' => 'video/x-matroska',
    'pdf' => 'application/pdf',
    'zip' => 'application/zip',
    'txt' => 'text/plain',
    'log' => 'text/plain',
    _ => 'application/octet-stream',
  };
}
