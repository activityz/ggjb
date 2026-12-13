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

/// seam: 已入库后改验机 → 退回待二审、自动下架、历史交易不倒退。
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

  ItemDraft draft(String? id, {ItemStatus status = ItemStatus.inStock, String? note}) =>
      ItemDraft(
        id: id,
        title: '手机',
        category: '手机',
        status: status,
        buyPriceCents: 100000,
        note: note,
      );

  Future<Item> row(String id) async =>
      (await (db.select(db.items)..where((t) => t.id.equals(id))).getSingle());

  Future<String> stockedItem() async {
    final id = await repo.save(
      draft(null),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
    );
    return id;
  }

  test('改了结论 → 退回待二审，二审签名作废但内容保留', () async {
    final id = await stockedItem();
    expect((await row(id)).secondReviewer, '慈');

    final changed = allPass()..['touch'] = InspectionResult.fail;
    await repo.save(
      draft(id),
      const [],
      inspection: InspectionDraft(results: changed),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.pendingSecond);
    expect(item.secondReviewer, isNull);
    expect(
      (await inspections.resultsOf(id, InspectionStage.second)).length,
      15,
      reason: '二审草稿不能因为退回被清空',
    );
  });

  test('已上架商品改结论 → 自动回落「在库」', () async {
    final id = await stockedItem();
    await repo.markListed(id);
    expect((await row(id)).status, ItemStatus.listed);

    final changed = allPass()..['imei'] = InspectionResult.fail;
    await repo.save(
      draft(id, status: ItemStatus.listed),
      const [],
      inspection: InspectionDraft(results: changed),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await row(id);
    expect(item.status, ItemStatus.inStock);
    expect(item.intakeStage, IntakeStage.pendingSecond);
  });

  test('只改备注 → 状态不动、二审签名仍有效', () async {
    final id = await stockedItem();

    await repo.save(
      draft(id, note: '买家用着挺好'),
      const [],
    );

    final item = await row(id);
    expect(item.intakeStage, IntakeStage.stocked);
    expect(item.secondReviewer, '慈');
    expect(item.note, '买家用着挺好');
  });

  test('已卖出商品补录验机 → 不改入库状态', () async {
    final id = await stockedItem();
    await repo.markSold(id, sellPriceCents: 120000);

    await repo.save(
      draft(id, status: ItemStatus.sold),
      const [],
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '明', pin: '0427'),
    );

    final item = await row(id);
    expect(item.status, ItemStatus.sold);
    expect(item.intakeStage, IntakeStage.stocked);
  });
}
