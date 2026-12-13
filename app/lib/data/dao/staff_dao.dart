import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/staff_pin.dart';
import '../db/app_database.dart';

/// 人员与密码的读写。
///
/// 密码只以「盐 + 散列」形式落库；签名时用 [verify] 校验，任何地方都拿不到明文。
class StaffDao {
  StaffDao(this._db, {Uuid uuid = const Uuid()}) : _uuid = uuid;

  final AppDatabase _db;
  final Uuid _uuid;

  /// 列表顺序：内置的在前（明 / 慈 / 浩，按创建顺序），自己加的在后。
  Stream<List<StaffData>> watchAll() {
    return (_db.select(_db.staff)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.builtIn),
            (t) => OrderingTerm.asc(t.createdAt),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .watch();
  }

  Future<List<StaffData>> all() {
    return (_db.select(_db.staff)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.builtIn),
            (t) => OrderingTerm.asc(t.createdAt),
            (t) => OrderingTerm.asc(t.name),
          ]))
        .get();
  }

  /// 已设密码的人（签名候选）。
  Future<List<StaffData>> signers() async {
    final rows = await all();
    return rows.where((s) => s.pinHash != null && s.pinSalt != null).toList();
  }

  Future<StaffData?> byId(String id) =>
      (_db.select(_db.staff)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// 设置（或修改）密码。调用方负责先校验旧密码 —— DAO 不做业务判断。
  Future<void> setPin(String id, String pin, {DateTime? now}) async {
    final at = now ?? DateTime.now();
    final salt = StaffPin.newSalt();
    await (_db.update(_db.staff)..where((t) => t.id.equals(id))).write(
      StaffCompanion(
        pinSalt: Value(salt),
        pinHash: Value(StaffPin.hash(pin, salt)),
        pinUpdatedAt: Value(at),
        pinResetBy: const Value(null),
        updatedAt: Value(at),
      ),
    );
  }

  /// 重置（忘记密码）：清掉盐与散列，记下是谁重置的。
  Future<void> clearPin(String id, {required String resetBy, DateTime? now}) async {
    final at = now ?? DateTime.now();
    await (_db.update(_db.staff)..where((t) => t.id.equals(id))).write(
      StaffCompanion(
        pinSalt: const Value(null),
        pinHash: const Value(null),
        pinUpdatedAt: Value(at),
        pinResetBy: Value(resetBy),
        updatedAt: Value(at),
      ),
    );
  }

  /// 密码校验。未设密码的人一律不通过。
  Future<bool> verify(StaffData staff, String pin) async {
    final salt = staff.pinSalt;
    final hash = staff.pinHash;
    if (salt == null || hash == null) return false;
    return StaffPin.verify(pin, salt, hash);
  }

  /// 改名。签名里存的是名字文本快照，历史记录不会被回写。
  Future<void> rename(String id, String name, {DateTime? now}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) throw ArgumentError('人员名字不能为空');
    await (_db.update(_db.staff)..where((t) => t.id.equals(id))).write(
      StaffCompanion(
        name: Value(trimmed),
        updatedAt: Value(now ?? DateTime.now()),
      ),
    );
  }

  /// 新增人员（不带密码，需本人去设）。
  Future<String> insert(String name, {required String deviceId}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) throw ArgumentError('人员名字不能为空');
    final now = DateTime.now();
    final id = _uuid.v4();
    await _db.into(_db.staff).insert(
      StaffCompanion.insert(
        id: id,
        name: trimmed,
        createdAt: now,
        updatedAt: now,
        deviceId: deviceId,
      ),
    );
    return id;
  }

  /// 软删。历史签名里的名字文本与时间不受影响。
  Future<void> softDelete(String id, {DateTime? now}) async {
    final at = now ?? DateTime.now();
    await (_db.update(_db.staff)..where((t) => t.id.equals(id))).write(
      StaffCompanion(deletedAt: Value(at), updatedAt: Value(at)),
    );
  }
}
