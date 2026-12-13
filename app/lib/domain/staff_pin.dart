import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// 人员密码的加盐哈希。
///
/// 说明白它的强度：4 位数字只有 1 万种组合，就算迭代一万次，拿到数据库的人
/// 也能在几分钟内穷举出来。它挡的是「顺手替别人点一下」，不是「偷走了库的人」。
/// 真正该守的是：库不外流、密码不外传、忘记密码走另一名已设密码的人重置。
class StaffPin {
  const StaffPin._();

  /// 迭代次数。抬高离线穷举成本，同时保证手机上校验一次在几十毫秒内。
  static const int iterations = 10000;

  static final Random _random = Random.secure();

  /// 16 字节随机盐（base64Url）。
  static String newSalt() {
    final bytes = Uint8List(16);
    for (var i = 0; i < bytes.length; i++) {
      bytes[i] = _random.nextInt(256);
    }
    return base64Url.encode(bytes);
  }

  /// `SHA-256` 迭代：[salt] 与明文拼一次，之后每轮把上一轮结果再哈希一次。
  static String hash(String pin, String salt) {
    List<int> digest = utf8.encode('$salt|$pin');
    for (var i = 0; i < iterations; i++) {
      digest = sha256.convert(digest).bytes;
    }
    return _toHex(digest);
  }

  /// 常量时间比较，避免按位短路泄漏「对了几个字符」。
  static bool verify(String pin, String salt, String expected) {
    return _constantTimeEquals(hash(pin, salt), expected);
  }

  /// 密码格式：恰好 4 位数字。
  static bool isValidFormat(String pin) => RegExp(r'^\d{4}$').hasMatch(pin);

  static String _toHex(List<int> bytes) {
    final buffer = StringBuffer();
    for (final b in bytes) {
      buffer.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }
}
