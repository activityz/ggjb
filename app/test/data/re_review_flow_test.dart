import 'package:drift/drift.dart' show Value;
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

/// 回归：两次审核通过后，再次编辑并重签一审，必须还能做二审。
void main() {
  late AppDatabase db;
  late ItemRepository repo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = ItemRepository(
      db: db,
      itemDao: ItemDao(db),
      attachmentDao: AttachmentDao(db),
      deviceId: 'dev-test',
    );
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

  Future<Item> row(String id) async =>
      (await (db.select(db.items)..where((t) => t.id.equals(id))).getSingle());

  test('已入库 → 改结论重签一审 → 还能二审入库', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );
    expect((await row(id)).intakeStage, IntakeStage.stocked);

    // 编辑：改一项结论，重签一审
    final changed = allPass()..['touch'] = InspectionResult.fail;
    await repo.save(
      ItemDraft(
        id: id,
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: changed),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);

    // 二审按新的基准再验一遍
    final second = allPass()..['touch'] = InspectionResult.fail;
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: second),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );

    final after = await row(id);
    expect(after.intakeStage, IntakeStage.stocked);
    expect(after.secondReviewer, '慈');
    expect(after.stockBucket, StockBucket.risk);
  });

  test('二审页拿到的二审草稿不会被一审的变化悄悄改掉', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    final dao = InspectionDao(db);
    // 二审填了草稿但没提交（直接写库模拟）
    final draft = allPass()..['imei'] = InspectionResult.fail;
    await dao.replaceStage(
      id,
      InspectionStage.second,
      draft,
      deviceId: 'dev-test',
      now: DateTime.now(),
    );

    // 一审把另一项改了并重签
    final changed = allPass()..['touch'] = InspectionResult.fail;
    await repo.save(
      ItemDraft(
        id: id,
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: changed),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final secondDraft = await dao.resultsOf(id, InspectionStage.second);
    expect(secondDraft['imei'], InspectionResult.fail, reason: '二审草稿必须保留');
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);
  });

  test('已入库后单独改一审：退回待二审，二审签名作废、内容保留', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );

    await repo.submitFirstReview(
      id,
      inspection: InspectionDraft(
        results: allPass()..['touch'] = InspectionResult.fail,
      ),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.pendingSecond);
    expect(item.secondReviewer, isNull);
    final dao = InspectionDao(db);
    expect(
      (await dao.resultsOf(id, InspectionStage.second)).length,
      15,
      reason: '二审填过的内容不能丢',
    );
  });

  test('已入库后单独改二审且与一审一致：保持已入库', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );

    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '浩', pin: '0427'),
    );

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.stocked);
    expect(item.secondReviewer, '浩', reason: '二审签名刷新为最后一次签名的人');
  });

  test('已入库后单独改二审但改了结论：退回待二审', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );

    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(
          results: allPass()..['imei'] = InspectionResult.fail,
        ),
        signature: const SignatureDraft(name: '慈', pin: '0427'),
      ),
      throwsA(isA<ReviewMismatchException>()),
    );

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.pendingSecond);
    expect(item.secondReviewer, isNull);
  });

  test('待一审状态下重新签一审：回到待二审', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.backToFirstReview(id);
    expect((await row(id)).intakeStage, IntakeStage.pendingFirst);

    await repo.submitFirstReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);
  });

  test('已卖出商品补录一审：不改入库状态、保留二审签名', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );
    await repo.markSold(id, sellPriceCents: 120000);

    await repo.submitFirstReview(
      id,
      inspection: InspectionDraft(
        results: allPass()..['touch'] = InspectionResult.fail,
      ),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await row(id);
    expect(item.status, ItemStatus.sold);
    expect(item.intakeStage, IntakeStage.stocked, reason: '历史交易不倒退');
    expect(item.secondReviewer, '慈');
  });

  test('已卖出商品单独改二审且不一致：状态不变', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );
    await repo.markSold(id, sellPriceCents: 120000);

    await expectLater(
      repo.submitSecondReview(
        id,
        inspection: InspectionDraft(
          results: allPass()..['imei'] = InspectionResult.fail,
        ),
        signature: const SignatureDraft(name: '慈', pin: '0427'),
      ),
      throwsA(isA<ReviewMismatchException>()),
    );

    final item = await row(id);
    expect(item.status, ItemStatus.sold);
    expect(item.intakeStage, IntakeStage.stocked);
  });

  test('单独改一审时缺项会被拒绝', () async {
    final id = await repo.save(
      ItemDraft(
        title: '手机',
        category: '手机',
        status: ItemStatus.inStock,
        buyPriceCents: 100000,
      ),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    await expectLater(
      repo.submitFirstReview(
        id,
        inspection: InspectionDraft(results: allPass()..remove('imei')),
        signature: const SignatureDraft(name: '明', pin: '0427'),
      ),
      throwsA(isA<IntakeException>()),
    );
    expect((await row(id)).intakeStage, IntakeStage.pendingSecond);
  });

  test('没有一审记录的商品不能提交二审', () async {
    final at = DateTime(2026, 1, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'legacy',
        title: '老机器',
        category: const Value('手机'),
        buyPriceCents: 1000,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev-test',
      ),
    );

    await expectLater(
      repo.submitSecondReview(
        'legacy',
        inspection: InspectionDraft(results: allPass()),
        signature: const SignatureDraft(name: '慈', pin: '0427'),
      ),
      throwsA(isA<IntakeException>()),
    );
    expect((await row('legacy')).intakeStage, IntakeStage.stocked);
  });
}
