import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/inspection_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';

void main() {
  late AppDatabase db;
  late InspectionDao dao;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    dao = InspectionDao(db);
    final now = DateTime(2026, 6, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'i1',
        title: '手机',
        buyPriceCents: 100000,
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  Map<String, InspectionResult> allPass() => {
    for (final step in inspectionSteps) step.key: InspectionResult.pass,
  };

  test('写入一审 15 项并读回', () async {
    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      allPass(),
      deviceId: 'dev',
      now: DateTime(2026, 6, 1, 13),
    );

    final first = await dao.resultsOf('i1', InspectionStage.first);
    expect(first.length, 15);
    expect(first['airtight'], InspectionResult.pass);
    expect(await dao.resultsOf('i1', InspectionStage.second), isEmpty);
  });

  test('同一轮重复写入只更新不累积', () async {
    final now = DateTime(2026, 6, 1, 13);
    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      allPass(),
      deviceId: 'dev',
      now: now,
    );
    final changed = allPass()..['touch'] = InspectionResult.fail;
    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      changed,
      deviceId: 'dev',
      now: now,
    );

    final rows = await db.select(db.inspections).get();
    expect(rows.length, 15);
    final first = await dao.resultsOf('i1', InspectionStage.first);
    expect(first['touch'], InspectionResult.fail);
  });

  test('两轮互不覆盖', () async {
    final now = DateTime(2026, 6, 1, 13);
    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      allPass(),
      deviceId: 'dev',
      now: now,
    );
    final second = allPass()..['airtight'] = InspectionResult.fail;
    await dao.replaceStage(
      'i1',
      InspectionStage.second,
      second,
      deviceId: 'dev',
      now: now,
    );

    expect(
      (await dao.resultsOf('i1', InspectionStage.first))['airtight'],
      InspectionResult.pass,
    );
    expect(
      (await dao.resultsOf('i1', InspectionStage.second))['airtight'],
      InspectionResult.fail,
    );
    expect(await db.select(db.inspections).get(), hasLength(30));
  });

  test('去掉一项后软删，再加回来是复活而不是新增', () async {
    final now = DateTime(2026, 6, 1, 13);
    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      allPass(),
      deviceId: 'dev',
      now: now,
    );

    final trimmed = allPass()..remove('imei');
    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      trimmed,
      deviceId: 'dev',
      now: now,
    );
    expect((await dao.resultsOf('i1', InspectionStage.first)).containsKey('imei'), isFalse);
    expect((await db.select(db.inspections).get()).length, 15,
        reason: '墓碑保留，行数不减少');

    await dao.replaceStage(
      'i1',
      InspectionStage.first,
      allPass(),
      deviceId: 'dev',
      now: now,
    );
    final active = await dao.resultsOf('i1', InspectionStage.first);
    expect(active.length, 15);
    expect(await db.select(db.inspections).get(), hasLength(15),
        reason: '复活同一行，不能插出重复记录');
  });

  test('附件按轮次分别统计', () async {
    final now = DateTime(2026, 6, 1, 13);
    Future<void> add(String id, InspectionStage stage) async {
      await db.into(db.attachments).insert(
        AttachmentsCompanion.insert(
          id: id,
          itemId: 'i1',
          role: AttachmentRole.inspection,
          stepKey: Value('touch'),
          stage: Value(stage),
          bytes: Uint8List.fromList([1]),
          createdAt: now,
          updatedAt: now,
          deviceId: 'dev',
        ),
      );
    }

    await add('f1', InspectionStage.first);
    await add('f2', InspectionStage.first);
    await add('s1', InspectionStage.second);

    final counts = await dao.attachmentCounts('i1');
    expect(counts['touch']?[InspectionStage.first], 2);
    expect(counts['touch']?[InspectionStage.second], 1);
  });
}
