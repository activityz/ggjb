import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../app/providers.dart';

/// 验机附件预览：图片直接看，视频 / 文件至少能确认内容并导出。
///
/// 不引第三方播放器：Windows 上「用系统程序打开」临时文件，
/// Android 上导出到用户选的位置再用系统播放器打开。
Future<void> showAttachmentPreview(
  BuildContext context, {
  required Uint8List bytes,
  required String mime,
  required String name,
}) async {
  if (bytes.isEmpty) {
    _toast(context, '附件内容为空');
    return;
  }
  if (mime.startsWith('image/')) {
    await showDialog<void>(
      context: context,
      builder: (ctx) => _ImageViewerDialog(bytes: bytes, name: name),
    );
    return;
  }
  await showDialog<void>(
    context: context,
    builder: (ctx) => _FilePreviewDialog(bytes: bytes, mime: mime, name: name),
  );
}

/// 从库里读一条附件再预览。
Future<void> showStoredAttachmentPreview(
  BuildContext context,
  WidgetRef ref, {
  required String attachmentId,
  required String mime,
  required int sizeBytes,
}) async {
  final bytes = await ref.read(itemRepositoryProvider).fullImage(attachmentId);
  if (!context.mounted) return;
  if (bytes == null) {
    _toast(context, '这条附件读不出来（可能已被删除）');
    return;
  }
  await showAttachmentPreview(
    context,
    bytes: bytes,
    mime: mime,
    name: _nameOf(mime, sizeBytes),
  );
}

String _nameOf(String mime, int sizeBytes) {
  final kb = (sizeBytes / 1024).round();
  if (mime.startsWith('image/')) return '图片 · ${kb}KB';
  if (mime.startsWith('video/')) return '视频 · ${kb}KB';
  return '文件 · ${kb}KB';
}

Future<void> _exportBytes(
  BuildContext context, {
  required Uint8List bytes,
  required String name,
}) async {
  final suggested = _suggestName(name);
  try {
    final path = await FilePicker.saveFile(
      dialogTitle: '保存附件',
      fileName: suggested,
      bytes: bytes,
    );
    if (path == null) return;
    if (context.mounted) _toast(context, '已保存到 $path');
  } catch (e) {
    if (context.mounted) _toast(context, '保存失败：$e');
  }
}

String _suggestName(String raw) {
  final cleaned = raw.replaceAll(RegExp(r'[\\/:*?"<>|]'), ' ').trim();
  final stamp = DateTime.now().millisecondsSinceEpoch;
  final base = cleaned.isEmpty ? '验机附件' : cleaned;
  return base.contains('.') ? base : '$base-$stamp';
}

/// Windows 上把字节落成临时文件再交给系统默认程序打开。
Future<void> _openWithSystem(
  BuildContext context, {
  required Uint8List bytes,
  required String name,
}) async {
  if (!(defaultTargetPlatform == TargetPlatform.windows && Platform.isWindows)) {
    _toast(context, '手机上没有内置播放器，请先「导出」再用系统打开');
    return;
  }
  try {
    final dir = Directory.systemTemp.createTempSync('ggjb_preview_');
    final file = File(p.join(dir.path, _suggestName(name)));
    await file.writeAsBytes(bytes, flush: true);
    await Process.start('cmd', ['/c', 'start', '', file.path]);
  } catch (e) {
    if (context.mounted) _toast(context, '打开失败：$e');
  }
}

void _toast(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

class _ImageViewerDialog extends StatelessWidget {
  const _ImageViewerDialog({required this.bytes, required this.name});

  final Uint8List bytes;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: Stack(
        children: [
          InteractiveViewer(child: Image.memory(bytes)),
          Positioned(
            right: 4,
            top: 4,
            child: Row(
              children: [
                IconButton(
                  tooltip: '保存',
                  onPressed: () => _exportBytes(
                    context,
                    bytes: bytes,
                    name: name,
                  ),
                  icon: const Icon(Icons.download_outlined),
                ),
                IconButton(
                  tooltip: '关闭',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilePreviewDialog extends StatelessWidget {
  const _FilePreviewDialog({
    required this.bytes,
    required this.mime,
    required this.name,
  });

  final Uint8List bytes;
  final String mime;
  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isVideo = mime.startsWith('video/');
    return AlertDialog(
      title: Text(isVideo ? '视频附件' : '文件附件'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: theme.textTheme.titleSmall),
          const SizedBox(height: 6),
          Text(
            '$mime · ${(bytes.length / 1024).round()} KB',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '应用内不内置播放器 / 浏览器。可以先「用系统程序打开」（桌面端），'
            '或「导出」到本地再用系统应用查看。',
            style: theme.textTheme.bodySmall?.copyWith(height: 1.5),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => _exportBytes(context, bytes: bytes, name: name),
          child: const Text('导出'),
        ),
        FilledButton(
          onPressed: () => _openWithSystem(context, bytes: bytes, name: name),
          child: const Text('用系统程序打开'),
        ),
      ],
    );
  }
}
