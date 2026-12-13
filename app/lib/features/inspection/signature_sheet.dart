import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../data/db/app_database.dart';
import '../../data/repo/item_repository.dart';
import '../../domain/staff_pin.dart';

/// 弹一次签名：选人 + 输本人 4 位密码。
///
/// 只返回「谁 + 密码」；真正校验密码的是仓储层（写入口必须自己兜底），
/// 这里再验一次只是为了别让用户填完一整页才被告知密码错。
Future<SignatureDraft?> showSignatureSheet(
  BuildContext context, {
  required String title,
  String? forbiddenName,
  String? hint,
}) {
  return showModalBottomSheet<SignatureDraft>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _SignatureSheet(
      title: title,
      forbiddenName: forbiddenName,
      hint: hint,
    ),
  );
}

class _SignatureSheet extends ConsumerStatefulWidget {
  const _SignatureSheet({
    required this.title,
    this.forbiddenName,
    this.hint,
  });

  final String title;
  final String? forbiddenName;
  final String? hint;

  @override
  ConsumerState<_SignatureSheet> createState() => _SignatureSheetState();
}

class _SignatureSheetState extends ConsumerState<_SignatureSheet> {
  final _pin = TextEditingController();
  StaffData? _selected;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final staff = ref.watch(staffListProvider).value ?? const <StaffData>[];
    final signers = staff.where((s) => s.pinHash != null).toList();

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (widget.hint != null) ...[
                const SizedBox(height: 6),
                Text(
                  widget.hint!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              if (signers.isEmpty)
                Text(
                  '还没有人设置过密码。先到「设置 → 人员与密码」给每个人设一个 4 位密码，才能签名。',
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                )
              else ...[
                Text('选择签名人', style: theme.textTheme.labelLarge),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final person in signers)
                      ChoiceChip(
                        label: Text(person.name),
                        selected: _selected?.id == person.id,
                        onSelected: (_) {
                          if (person.name == widget.forbiddenName) {
                            setState(() {
                              _selected = person;
                              _error = '二审人不能与一审人相同';
                            });
                            return;
                          }
                          setState(() {
                            _selected = person;
                            _error = null;
                          });
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _pin,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  maxLength: 4,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: '${_selected?.name ?? '本人'}的 4 位密码',
                    counterText: '',
                    errorText: _error,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: signers.isEmpty || _busy ? null : _confirm,
                  child: _busy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('确认签名'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirm() async {
    final person = _selected;
    if (person == null) {
      setState(() => _error = '请选择签名人');
      return;
    }
    if (person.name == widget.forbiddenName) {
      setState(() => _error = '二审人不能与一审人相同');
      return;
    }
    final pin = _pin.text.trim();
    if (!StaffPin.isValidFormat(pin)) {
      setState(() => _error = '密码是 4 位数字');
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
    });
    final ok = await ref.read(staffDaoProvider).verify(person, pin);
    if (!mounted) return;
    if (!ok) {
      setState(() {
        _busy = false;
        _error = '密码不对';
      });
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pop(SignatureDraft(name: person.name, pin: pin));
  }
}
