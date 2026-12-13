import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/inspection_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/dao/staff_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';
import 'package:ggjb/domain/intake_rules.dart';

void main() {
  late AppDatabase db;
  late ItemRepository repo;
  late InspectionDao inspections;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = ItemRepository(
      db: db,
      itemDao: ItemDao(db),
      attachmentDao: AttachmentDao(db),
      deviceId: 'dev-test',
    );
    inspections = InspectionDao(db);
    final staff = StaffDao(db);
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

  ItemDraft phone({String? id, StockBucket? bucket}) => ItemDraft(
    id: id,
    title: '手机',
    category: '手机',
    status: ItemStatus.inStock,
    buyPriceCents: 100000,
    stockBucket: bucket,
  );

  Future<String> createPending() => repo.save(
    phone(),
    const [],
    inspection: InspectionDraft(results: allPass()),
    signature: const SignatureDraft(name: '明', pin: '0427'),
  );

  Future<Item> row(String id) async =>
      (await (db.select(db.items)..where((t) => t.id.equals(id))).getSingle());

  test('两轮一致 → 已入库', () async {
    final id = await createPending();
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );
    expect((await row(id)).intakeStage, IntakeStage.stocked);
  });

  test('差一项 → 抛 ReviewMismatch、状态不变、但二审草稿已保存', () async {
    final id = await createPending();
    final second = allPass()..['airtight'] = InspectionResult.fail;

    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(results: second),
        signature: const SignatureDraft(name: '慈', pin: '0427'),
      ),
      throwsA(
        isA<ReviewMismatchException>().having(
          (e) => e.diffs.single.step.title,
          '差异项',
          '气密性',
        ),
      ),
    );

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.pendingSecond);
    expect(item.secondReviewer, isNull, reason: '不一致不能签成');

    final draft = await inspections.resultsOf(id, InspectionStage.second);
    expect(draft['airtight'], InspectionResult.fail, reason: '二阶草稿要保留');
    expect(draft.length, 15);
  });

  test('二审人与一审人相同 → 拒绝', () async {
    final id = await createPending();
    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(results: allPass()),
        signature: const SignatureDraft(name: '明', pin: '0427'),
      ),
      throwsA(isA<IntakeException>()),
    );
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);
  });

  test('二审密码错 → 拒绝且状态不变', () async {
    final id = await createPending();
    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(results: allPass()),
        signature: const SignatureDraft(name: '慈', pin: '9999'),
      ),
      throwsA(isA<IntakeException>()),
    );
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);
  });

  test('不一致但二审把库带成风险库，也要先一致才入库', () async {
    final id = await createPending();
    final second = allPass()..['touch'] = InspectionResult.fail;
    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(results: second),
        signature: const SignatureDraft(name: '慈', pin: '0427'),
        stockBucket: StockBucket.risk,
      ),
      throwsA(isA<ReviewMismatchException>()),
    );
    expect((await row(id)).stockBucket, StockBucket.normal);
  });

  test('退回一审：状态待一审、二审内容保留、二审签名为空', () async {
    final id = await createPending();
    final second = allPass()..['airtight'] = InspectionResult.fail;
    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(results: second),
        signature: const SignatureDraft(name: '慈', pin: '0427'),
      ),
      throwsA(isA<ReviewMismatchException>()),
    );

    await repo.backToFirstReview(id);

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.pendingFirst);
    expect(item.secondReviewer, isNull);
    final draft = await inspections.resultsOf(id, InspectionStage.second);
    expect(draft.length, 15);
    expect(draft['airtight'], InspectionResult.fail);

    // 一审重新签名后回到待二审，二审草稿仍在
    await repo.save(
      phone(id: id),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);
    expect(
      (await inspections.resultsOf(id, InspectionStage.second)).length,
      15,
    );
  });

  test('两轮结论决定库：都判未通过 → 风险库', () async {
    final id = await repo.save(
      phone(),
      const [],
      inspection: InspectionDraft(
        results: allPass()..['airtight'] = InspectionResult.fail,
      ),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(
        results: allPass()..['airtight'] = InspectionResult.fail,
      ),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );
    expect((await row(id)).stockBucket, StockBucket.risk);
  });

  test('二审可把库改成与结论不符的值（界面负责二次确认，这里只落库）', () async {
    final id = await createPending();
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
      stockBucket: StockBucket.risk,
    );
    final item = await row(id);
    expect(item.intakeStage, IntakeStage.stocked);
    expect(item.stockBucket, StockBucket.risk);
    expect(defaultBucket(allPass()), StockBucket.normal);
  });
}
