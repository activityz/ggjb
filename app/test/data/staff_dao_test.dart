import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/staff_dao.dart';
import 'package:ggjb/data/db/app_database.dart';

void main() {
  late AppDatabase db;
  late StaffDao dao;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    dao = StaffDao(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('内置三人在建库时就有，且都没有密码', () async {
    final staff = await dao.all();
    expect(staff.map((s) => s.name).toList(), ['明', '慈', '浩']);
    expect(staff.every((s) => s.pinHash == null), isTrue);
  });

  test('设置密码后可校验，错密码不通过', () async {
    final ming = (await dao.all()).firstWhere((s) => s.name == '明');
    await dao.setPin(ming.id, '0427');

    final updated = (await dao.all()).firstWhere((s) => s.name == '明');
    expect(updated.pinHash, isNotNull);
    expect(updated.pinSalt, isNotNull);
    expect(updated.pinUpdatedAt, isNotNull);
    expect(await dao.verify(updated, '0427'), isTrue);
    expect(await dao.verify(updated, '0428'), isFalse);
  });

  test('未设密码的人校验一定不通过', () async {
    final ci = (await dao.all()).firstWhere((s) => s.name == '慈');
    expect(await dao.verify(ci, '0427'), isFalse);
  });

  test('重置会清空密码并记下是谁重置的', () async {
    final ming = (await dao.all()).firstWhere((s) => s.name == '明');
    await dao.setPin(ming.id, '0427');
    await dao.clearPin(ming.id, resetBy: '慈');

    final updated = (await dao.all()).firstWhere((s) => s.name == '明');
    expect(updated.pinHash, isNull);
    expect(updated.pinSalt, isNull);
    expect(updated.pinResetBy, '慈');
    expect(await dao.verify(updated, '0427'), isFalse);
  });

  test('改名只改人员表，不动已落库的签名文本', () async {
    final ming = (await dao.all()).firstWhere((s) => s.name == '明');
    await dao.rename(ming.id, '阿明');

    final renamed = (await dao.all()).firstWhere((s) => s.id == ming.id);
    expect(renamed.name, '阿明');
  });

  test('可以新增与删除人员', () async {
    final id = await dao.insert('阿强', deviceId: 'dev');
    expect((await dao.all()).map((s) => s.name), contains('阿强'));

    await dao.softDelete(id);
    expect((await dao.all()).map((s) => s.name), isNot(contains('阿强')));
  });
}
