import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:sqlite3/sqlite3.dart';

/// seam: v10 → v11。商品六列默认值、两张新表、附件两列、内置三人无密码、重跑幂等。
void main() {
  late Directory dir;
  late String dbPath;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('ggjb_v11_');
    dbPath = '${dir.path}/ggjb.sqlite';
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  /// 先用当前代码建一份库（v11 形状），再把它削回 v10：
  /// 删两张新表、删 items 六列与 attachments 两列，最后把 user_version 写回 10。
  Future<void> seedAndDowngradeToV10() async {
    final db = AppDatabase(NativeDatabase(File(dbPath)));
    final now = DateTime(2026, 6, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'a1',
        title: '老机器',
        buyPriceCents: 100000,
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    await db.into(db.attachments).insert(
      AttachmentsCompanion.insert(
        id: 'img1',
        itemId: 'a1',
        role: AttachmentRole.buyShot,
        bytes: Uint8List.fromList([1, 2, 3]),
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    await db.close();

    final raw = sqlite3.open(dbPath);
    raw.execute('DROP TABLE IF EXISTS inspections');
    raw.execute('DROP TABLE IF EXISTS staff');
    for (final column in const [
      'stock_bucket',
      'intake_stage',
      'first_reviewer',
      'first_reviewed_at',
      'second_reviewer',
      'second_reviewed_at',
    ]) {
      _dropColumnIfExists(raw, 'items', column);
    }
    for (final column in const ['step_key', 'stage']) {
      _dropColumnIfExists(raw, 'attachments', column);
    }
    raw.execute('PRAGMA user_version = 10');
    raw.dispose();
  }

  Future<void> openMigrated() async {
    final db = AppDatabase(NativeDatabase(File(dbPath)));
    await db.customSelect('SELECT 1').get();
    await db.close();
  }

  test('v10 升级后：六列默认值、两张新表、附件两列、内置三人', () async {
    await seedAndDowngradeToV10();
    await openMigrated();

    final db = AppDatabase(NativeDatabase(File(dbPath)));
    await db.customSelect('SELECT 1').get();

    final item = await db.select(db.items).getSingle();
    expect(item.stockBucket, StockBucket.normal);
    expect(item.intakeStage, IntakeStage.stocked);
    expect(item.firstReviewer, isNull);
    expect(item.firstReviewedAt, isNull);
    expect(item.secondReviewer, isNull);
    expect(item.secondReviewedAt, isNull);

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.first, 11);

    final inspectionColumns = await db
        .customSelect('PRAGMA table_info(inspections)')
        .get();
    expect(
      inspectionColumns.map((r) => r.data['name']),
      containsAll(['id', 'item_id', 'step_key', 'stage', 'result']),
    );

    final attachmentColumns = await db
        .customSelect('PRAGMA table_info(attachments)')
        .get();
    expect(
      attachmentColumns.map((r) => r.data['name']),
      containsAll(['step_key', 'stage']),
    );

    final staff = await db.select(db.staff).get();
    expect(staff.map((s) => s.name), containsAll(['明', '慈', '浩']));
    expect(staff.every((s) => s.pinHash == null), isTrue);
    expect(staff.every((s) => s.pinSalt == null), isTrue);
    expect(staff.every((s) => s.builtIn == 1), isTrue);

    final attachment = await db.select(db.attachments).getSingle();
    expect(attachment.stepKey, isNull);
    expect(attachment.stage, isNull);

    await db.close();
  });

  test('重跑迁移幂等：版本号被打回去也不炸、不灌重复人员', () async {
    await seedAndDowngradeToV10();
    await openMigrated();

    final raw = sqlite3.open(dbPath);
    raw.execute('PRAGMA user_version = 10');
    raw.dispose();

    final db = AppDatabase(NativeDatabase(File(dbPath)));
    await db.customSelect('SELECT 1').get();

    expect(await db.select(db.staff).get(), hasLength(3));
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.first, 11);

    await db.close();
  });

  test('新建库也灌入三名人员', () async {
    final db = AppDatabase(NativeDatabase(File(dbPath)));
    await db.customSelect('SELECT 1').get();

    final staff = await db.select(db.staff).get();
    expect(staff.length, 3);
    expect(staff.map((s) => s.name).toSet(), {'明', '慈', '浩'});

    await db.close();
  });
}

void _dropColumnIfExists(Database raw, String table, String column) {
  final cols = raw.select('PRAGMA table_info($table)');
  if (cols.any((row) => row['name'] == column)) {
    raw.execute('ALTER TABLE $table DROP COLUMN $column');
  }
}
