import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/app_database.dart';
import '../../domain/staff_pin.dart';

/// 人员与密码：验机签名的身份来源。
///
/// 规则：密码只能本人改（先输旧密码）；忘记密码由**另一名已设密码的人**重置，
/// 重置会记下是谁做的。删除人员不影响历史签名里的名字文本。
class StaffPage extends ConsumerWidget {
  const StaffPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(staffListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('人员与密码')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addPerson(context, ref),
        icon: const Icon(Icons.person_add_alt),
        label: const Text('新增人员'),
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('读取失败：$e')),
        data: (staff) => ListView(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
              child: Text(
                '密码是 4 位数字，只存加盐散列。它挡的是「顺手替别人签」，'
                '拿到数据库的人仍能穷举 —— 别把密码写在纸上或告诉别人。',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ),
            for (final person in staff) _personTile(context, ref, person, staff),
          ],
        ),
      ),
    );
  }

  Widget _personTile(
    BuildContext context,
    WidgetRef ref,
    StaffData person,
    List<StaffData> all,
  ) {
    final hasPin = person.pinHash != null;
    final resetBy = person.pinResetBy;
    final at = person.pinUpdatedAt;
    final subtitle = StringBuffer(hasPin ? '已设密码' : '未设密码');
    if (at != null) {
      subtitle.write(
        ' · ${at.year}-${at.month.toString().padLeft(2, '0')}-'
        '${at.day.toString().padLeft(2, '0')} '
        '${at.hour.toString().padLeft(2, '0')}:'
        '${at.minute.toString().padLeft(2, '0')}',
      );
    }
    if (resetBy != null && resetBy.isNotEmpty) {
      subtitle.write(' · 由 $resetBy 重置');
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(person.name.characters.first),
        ),
        title: Text(person.name),
        subtitle: Text(subtitle.toString()),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            switch (value) {
              case 'pin':
                await _setOrChangePin(context, ref, person);
              case 'rename':
                await _rename(context, ref, person);
              case 'reset':
                await _resetPin(context, ref, person, all);
              case 'delete':
                await _delete(context, ref, person);
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 'pin',
              child: Text(hasPin ? '修改密码' : '设置密码'),
            ),
            const PopupMenuItem(value: 'rename', child: Text('改名')),
            if (hasPin)
              const PopupMenuItem(value: 'reset', child: Text('忘记密码，重置')),
            const PopupMenuItem(value: 'delete', child: Text('删除')),
          ],
        ),
      ),
    );
  }

  Future<void> _addPerson(BuildContext context, WidgetRef ref) async {
    final name = await _askText(context, title: '新增人员', label: '名字');
    if (name == null || name.isEmpty) return;
    await ref.read(staffDaoProvider).insert(
      name,
      deviceId: ref.read(deviceIdProvider),
    );
    ref.invalidate(staffListProvider);
  }

  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    StaffData person,
  ) async {
    final name = await _askText(
      context,
      title: '改名',
      label: '名字',
      initial: person.name,
    );
    if (name == null || name.isEmpty) return;
    await ref.read(staffDaoProvider).rename(person.id, name);
    ref.invalidate(staffListProvider);
  }

  Future<void> _setOrChangePin(
    BuildContext context,
    WidgetRef ref,
    StaffData person,
  ) async {
    final dao = ref.read(staffDaoProvider);
    if (person.pinHash != null) {
      final old = await _askPin(context, title: '先输旧密码', label: '旧密码');
      if (old == null) return;
      if (!await dao.verify(person, old)) {
        if (context.mounted) _toast(context, '旧密码不对');
        return;
      }
    }
    if (!context.mounted) return;
    final pin = await _askPin(
      context,
      title: person.pinHash == null ? '设置密码' : '新密码',
      label: '4 位数字密码',
    );
    if (pin == null || !StaffPin.isValidFormat(pin)) {
      if (context.mounted) _toast(context, '密码必须是 4 位数字');
      return;
    }
    await dao.setPin(person.id, pin);
    ref.invalidate(staffListProvider);
  }

  Future<void> _resetPin(
    BuildContext context,
    WidgetRef ref,
    StaffData person,
    List<StaffData> all,
  ) async {
    final candidates = all
        .where((s) => s.id != person.id && s.pinHash != null)
        .toList();
    if (candidates.isEmpty) {
      if (context.mounted) _toast(context, '没有其他设过密码的人，无法重置；可删除后重新添加');
      return;
    }
    final helper = await showDialog<StaffData>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('谁来重置'),
        children: [
          for (final c in candidates)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(ctx, c),
              child: Text(c.name),
            ),
        ],
      ),
    );
    if (helper == null || !context.mounted) return;
    final pin = await _askPin(
      context,
      title: '${helper.name} 的密码',
      label: '输自己的密码确认重置',
    );
    if (pin == null) return;
    final dao = ref.read(staffDaoProvider);
    if (!await dao.verify(helper, pin)) {
      if (context.mounted) _toast(context, '密码不对');
      return;
    }
    await dao.clearPin(person.id, resetBy: helper.name);
    ref.invalidate(staffListProvider);
    if (context.mounted) _toast(context, '${person.name} 的密码已清空，需重新设置');
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    StaffData person,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('删除「${person.name}」'),
        content: const Text('历史记录里的签名名字与时间会保留，只是以后不能再选这个人。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(staffDaoProvider).softDelete(person.id);
    ref.invalidate(staffListProvider);
  }

  Future<String?> _askText(
    BuildContext context, {
    required String title,
    required String label,
    String? initial,
  }) {
    final controller = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(labelText: label),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }

  Future<String?> _askPin(
    BuildContext context, {
    required String title,
    required String label,
  }) {
    final controller = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          obscureText: true,
          maxLength: 4,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(labelText: label, counterText: ''),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  void _toast(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }
}
