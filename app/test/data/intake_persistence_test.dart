import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/dao/staff_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';

void main() {
  late AppDatabase db;
  late ItemRepository repo;
  late StaffDao staff;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    staff = StaffDao(db);
    repo = ItemRepository(
      db: db,
      itemDao: ItemDao(db),
      attachmentDao: AttachmentDao(db),
      deviceId: 'dev-test',
    );
    for (final name in const ['明', '慈', '浩']) {
      final row = (await staff.all()).firstWhere((s) => s.name == name);
      await staff.setPin(row.id, '0427');
    }
  });

  tearDown(() async {
    await db.close();
  });

  Map<String, InspectionResult> allPass() => {
    for (final step in inspectionSteps) step.key: InspectionResult.pass,
  };

  ItemDraft phoneDraft({
    String? id,
    String category = '手机',
    ItemStatus status = ItemStatus.inStock,
    StockBucket? bucket,
    String? note,
  }) => ItemDraft(
    id: id,
    title: '手机',
    category: category,
    status: status,
    buyPriceCents: 100000,
    stockBucket: bucket,
    note: note,
  );

  test('一审保存：结论、附件与签名成套落库', () async {
    final id = await repo.save(
      phoneDraft(),
      const [],
      inspection: InspectionDraft(
        results: allPass(),
        files: [
          InspectionFileDraft(
            stepKey: 'appearance',
            name: '外观.jpg',
            mime: 'image/jpeg',
            bytes: Uint8List.fromList([1, 2, 3]),
            thumb: Uint8List.fromList([9]),
            width: 100,
            height: 200,
          ),
        ],
      ),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await (db.select(
      db.items,
    )..where((t) => t.id.equals(id))).getSingle();
    expect(item.intakeStage, IntakeStage.pendingSecond);
    expect(item.firstReviewer, '明');
    expect(item.firstReviewedAt, isNotNull);
    expect(item.stockBucket, StockBucket.normal);

    final rows = await db.select(db.inspections).get();
    expect(rows.length, 15);
    expect(
      rows.every((r) => r.stage == InspectionStage.first),
      isTrue,
    );

    final attachment = await db.select(db.attachments).getSingle();
    expect(attachment.stepKey, 'appearance');
    expect(attachment.stage, InspectionStage.first);
    expect(attachment.role, AttachmentRole.inspection);
  });

  test('非手机商品不要求验机，保存即已入库', () async {
    final id = await repo.save(phoneDraft(category: '耳机'), const []);
    final item = await (db.select(
      db.items,
    )..where((t) => t.id.equals(id))).getSingle();
    expect(item.intakeStage, IntakeStage.stocked);
    expect(item.firstReviewer, isNull);
    expect(await db.select(db.inspections).get(), isEmpty);
  });

  test('手机没有 15 项直接保存会被拒绝，且不落库', () async {
    await expectLater(
      repo.save(phoneDraft(), const []),
      throwsA(isA<IntakeException>()),
    );
    expect(await db.select(db.items).get(), isEmpty);
  });

  test('密码错：拒绝保存且不落库', () async {
    await expectLater(
      repo.save(
        phoneDraft(),
        const [],
        inspection: InspectionDraft(results: allPass()),
        signature: const SignatureDraft(name: '明', pin: '0000'),
      ),
      throwsA(isA<IntakeException>()),
    );
    expect(await db.select(db.items).get(), isEmpty);
  });

  test('二审通过后两轮记录都在，状态已入库', () async {
    final id = await repo.save(
      phoneDraft(),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );

    final item = await (db.select(
      db.items,
    )..where((t) => t.id.equals(id))).getSingle();
    expect(item.intakeStage, IntakeStage.stocked);
    expect(item.firstReviewer, '明');
    expect(item.secondReviewer, '慈');
    expect(item.stockBucket, StockBucket.normal);

    final rows = await db.select(db.inspections).get();
    expect(rows.length, 30);
    expect(
      rows.where((r) => r.stage == InspectionStage.second).length,
      15,
    );
  });

  test('编辑时不传 stockBucket 不会清空已有的库归属', () async {
    final id = await repo.save(
      phoneDraft(bucket: StockBucket.risk),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    await repo.save(
      phoneDraft(id: id),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await (db.select(
      db.items,
    )..where((t) => t.id.equals(id))).getSingle();
    expect(item.stockBucket, StockBucket.risk);
  });
}
