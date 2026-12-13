import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/dao/staff_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';

/// seam: 售卖准入 —— 只有「已入库 + 正常库」能上架 / 卖出。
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

  Future<String> create({StockBucket? bucket}) => repo.save(
    ItemDraft(
      title: '手机',
      category: '手机',
      status: ItemStatus.inStock,
      buyPriceCents: 100000,
      stockBucket: bucket,
    ),
    const [],
    inspection: InspectionDraft(results: allPass()),
    signature: const SignatureDraft(name: '明', pin: '0427'),
  );

  Future<String> stock({StockBucket? bucket}) async {
    final id = await create(bucket: bucket);
    await repo.submitSecondReview(
      id,
      inspection: InspectionDraft(results: allPass()),
      signature: const SignatureDraft(name: '慈', pin: '0427'),
      stockBucket: bucket,
    );
    return id;
  }

  test('待二审商品不能上架、不能卖出', () async {
    final id = await create();

    await expectLater(
      repo.markListed(id),
      throwsA(isA<IntakeException>()),
    );
    await expectLater(
      repo.markSold(id, sellPriceCents: 120000),
      throwsA(isA<IntakeException>()),
    );

    final item = await row(id);
    expect(item.status, ItemStatus.inStock);
    expect(item.intakeStage, IntakeStage.pendingSecond);
  });

  test('风险库商品不能上架、不能卖出', () async {
    final id = await stock(bucket: StockBucket.risk);
    expect((await row(id)).stockBucket, StockBucket.risk);

    await expectLater(
      repo.markListed(id),
      throwsA(isA<IntakeException>()),
    );
    await expectLater(
      repo.markSold(id, sellPriceCents: 120000),
      throwsA(isA<IntakeException>()),
    );
    expect((await row(id)).status, ItemStatus.inStock);
  });

  test('已入库正常库可以正常上架与卖出', () async {
    final id = await stock();

    await repo.markListed(id);
    expect((await row(id)).status, ItemStatus.listed);

    await repo.markSold(id, sellPriceCents: 120000);
    expect((await row(id)).status, ItemStatus.sold);
  });
}
