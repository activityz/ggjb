import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/domain/staff_pin.dart';

void main() {
  test('同一 PIN 两次加盐哈希不同', () {
    final a = StaffPin.hash('0427', StaffPin.newSalt());
    final b = StaffPin.hash('0427', StaffPin.newSalt());
    expect(a, isNot(b));
  });

  test('同盐同 PIN 结果稳定', () {
    final salt = StaffPin.newSalt();
    expect(StaffPin.hash('0427', salt), StaffPin.hash('0427', salt));
  });

  test('verify 认对不认错', () {
    final salt = StaffPin.newSalt();
    final hash = StaffPin.hash('0427', salt);
    expect(StaffPin.verify('0427', salt, hash), isTrue);
    expect(StaffPin.verify('0428', salt, hash), isFalse);
  });

  test('盐是随机且不重复', () {
    final salts = {for (var i = 0; i < 20; i++) StaffPin.newSalt()};
    expect(salts.length, 20);
  });

  test('只接受 4 位数字', () {
    expect(StaffPin.isValidFormat('0427'), isTrue);
    expect(StaffPin.isValidFormat('123'), isFalse);
    expect(StaffPin.isValidFormat('12345'), isFalse);
    expect(StaffPin.isValidFormat('12a4'), isFalse);
    expect(StaffPin.isValidFormat(''), isFalse);
  });

  test('哈希不包含明文', () {
    final salt = StaffPin.newSalt();
    final hash = StaffPin.hash('0427', salt);
    expect(hash.contains('0427'), isFalse);
    expect(hash.length, 64);
  });
}
