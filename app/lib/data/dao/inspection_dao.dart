import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/enums.dart';
import '../db/app_database.dart';

/// 验机结论与验机附件的读写。
///
/// 两轮（一审 / 二审）各自一套行，靠 `stage` 区分，互不覆盖。
class InspectionDao {
  InspectionDao(this._db, {Uuid uuid = const Uuid()}) : _uuid = uuid;

  final AppDatabase _db;
  final Uuid _uuid;

  /// 某一轮的 15 项结论（未删除的行）。
  Future<Map<String, InspectionResult>> resultsOf(
    String itemId,
    InspectionStage stage,
  ) async {
    final rows = await (_db.select(_db.inspections)..where(
          (t) =>
              t.itemId.equals(itemId) &
              t.stage.equalsValue(stage) &
              t.deletedAt.isNull(),
        ))
        .get();
    return {for (final row in rows) row.stepKey: row.result};
  }

  /// 用 [results] 全量替换某一轮：有则更新、无则插入、本轮不再出现的软删。
  ///
  /// 软删而不是物理删：墓碑要跟着同步走，否则对端会把删掉的项复活。
  Future<void> replaceStage(
    String itemId,
    InspectionStage stage,
    Map<String, InspectionResult> results, {
    required String deviceId,
    required DateTime now,
  }) async {
    await _db.transaction(() async {
      final condition =
          _db.inspections.itemId.equals(itemId) &
          _db.inspections.stage.equalsValue(stage) &
          (results.isEmpty
              ? const Constant<bool>(true)
              : _db.inspections.stepKey.isNotIn(results.keys.toList()));
      await (_db.update(_db.inspections)..where((_) => condition)).write(
        InspectionsCompanion(
          deletedAt: Value(now),
          updatedAt: Value(now),
        ),
      );

      for (final entry in results.entries) {
        final existing =
            await (_db.select(_db.inspections)..where(
                  (t) =>
                      t.itemId.equals(itemId) &
                      t.stage.equalsValue(stage) &
                      t.stepKey.equals(entry.key),
                ))
                .getSingleOrNull();
        if (existing == null) {
          await _db.into(_db.inspections).insert(
            InspectionsCompanion.insert(
              id: _uuid.v4(),
              itemId: itemId,
              stepKey: entry.key,
              stage: stage,
              result: entry.value,
              createdAt: now,
              updatedAt: now,
              deviceId: deviceId,
            ),
          );
        } else {
          await (_db.update(
            _db.inspections,
          )..where((t) => t.id.equals(existing.id))).write(
            InspectionsCompanion(
              result: Value(entry.value),
              deletedAt: const Value(null),
              updatedAt: Value(now),
            ),
          );
        }
      }
    });
  }

  /// 该商品是否已经有任何一行的验机记录（用来判断「老记录不强制补录」）。
  Future<bool> hasAny(String itemId) async {
    final rows = await (_db.select(_db.inspections)
          ..where((t) => t.itemId.equals(itemId) & t.deletedAt.isNull())
          ..limit(1))
        .get();
    return rows.isNotEmpty;
  }

  /// 每项每轮的附件数量：`{步骤键: {轮次: 数量}}`。
  Future<Map<String, Map<InspectionStage, int>>> attachmentCounts(
    String itemId,
  ) async {
    final rows = await (_db.selectOnly(_db.attachments)
          ..addColumns([_db.attachments.stepKey, _db.attachments.stage])
          ..where(
            _db.attachments.itemId.equals(itemId) &
                _db.attachments.stepKey.isNotNull() &
                _db.attachments.deletedAt.isNull(),
          ))
        .get();

    final counts = <String, Map<InspectionStage, int>>{};
    for (final row in rows) {
      final stepKey = row.read(_db.attachments.stepKey);
      final stage = row.readWithConverter(_db.attachments.stage);
      if (stepKey == null || stage == null) continue;
      counts
          .putIfAbsent(stepKey, () => <InspectionStage, int>{})
          .update(stage, (v) => v + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  /// 某一轮的附件元数据（详情页展示、二审独审时不展示一审的）。
  Future<List<Attachment>> attachmentsOf(
    String itemId,
    InspectionStage stage,
  ) {
    return (_db.select(_db.attachments)..where(
          (t) =>
              t.itemId.equals(itemId) &
              t.stage.equalsValue(stage) &
              t.deletedAt.isNull(),
        ))
        .get();
  }
}
