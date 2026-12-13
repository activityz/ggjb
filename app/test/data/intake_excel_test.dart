import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/dao/attachment_dao.dart';
import 'package:ggjb/data/dao/item_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/data/exchange/excel_export.dart';
import 'package:ggjb/data/exchange/excel_import.dart';
import 'package:ggjb/data/repo/item_repository.dart';
import 'package:ggjb/domain/enums.dart';

/// seam: Excel 的「库 / 入库状态 / 一审人 / 二审人」四列。
void main() {
  late AppDatabase src;
  late AppDatabase dst;

  setUp(() {
    src = AppDatabase(NativeDatabase.memory());
    dst = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await src.close();
    await dst.close();
  });

  Future<void> putItem(
    AppDatabase db,
    String id, {
    required String title,
    StockBucket bucket = StockBucket.normal,
    IntakeStage stage = IntakeStage.stocked,
    String? firstReviewer,
    String? secondReviewer,
  }) async {
    final at = DateTime(2026, 1, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: id,
        title: title,
        buyPriceCents: 100000,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev',
        stockBucket: Value(bucket),
        intakeStage: Value(stage),
        firstReviewer: Value(firstReviewer),
        secondReviewer: Value(secondReviewer),
      ),
    );
  }

  ItemRepository repoOf(AppDatabase db) => ItemRepository(
    db: db,
    itemDao: ItemDao(db),
    attachmentDao: AttachmentDao(db),
    deviceId: 'dev-dst',
  );

  /// 手搓一份只有表头 + 一行的商品表，用来模拟「没有四列的旧文件」。
  Uint8List buildSheet(List<String> headers, List<List<String>> rows) {
    final excel = Excel.createExcel();
    final sheet = excel['商品'];
    sheet.appendRow(headers.map<CellValue?>((h) => TextCellValue(h)).toList());
    for (final row in rows) {
      sheet.appendRow(row.map<CellValue?>((v) => TextCellValue(v)).toList());
    }
    final bytes = excel.save();
    return Uint8List.fromList(bytes!);
  }

  test('四列往返：库、入库状态、两轮签名都能还原', () async {
    await putItem(
      src,
      'a',
      title: '风险机',
      bucket: StockBucket.risk,
      stage: IntakeStage.pendingSecond,
      firstReviewer: '明',
    );

    final bytes = await ExcelExportService(src).buildBytes();
    final service = ExcelImportService(db: dst, repository: repoOf(dst));
    final preview = await service.parse(Uint8List.fromList(bytes));
    expect(preview.errors, isEmpty);
    await service.apply(preview);

    final row = await (dst.select(
      dst.items,
    )..where((t) => t.id.equals('a'))).getSingle();
    expect(row.stockBucket, StockBucket.risk);
    expect(row.intakeStage, IntakeStage.pendingSecond);
    expect(row.firstReviewer, '明');
    expect(row.secondReviewer, isNull);
  });

  test('旧文件没有这四列：保留库内已有的风险库与入库状态', () async {
    await putItem(
      dst,
      'a',
      title: '旧机器',
      bucket: StockBucket.risk,
      stage: IntakeStage.pendingSecond,
      firstReviewer: '明',
    );

    final bytes = buildSheet(
      ['id', '名称', '买入价'],
      [
        ['a', '旧机器', '1000'],
      ],
    );
    final service = ExcelImportService(db: dst, repository: repoOf(dst));
    final preview = await service.parse(bytes);
    expect(preview.errors, isEmpty, reason: '缺列不能报错');
    await service.apply(preview);

    final row = await (dst.select(
      dst.items,
    )..where((t) => t.id.equals('a'))).getSingle();
    expect(row.stockBucket, StockBucket.risk, reason: '旧文件不能把风险库洗成正常库');
    expect(row.intakeStage, IntakeStage.pendingSecond);
    expect(row.firstReviewer, '明');
  });

  test('库列写了认不出的值：报行级错误，不写入', () async {
    final bytes = buildSheet(
      ['id', '名称', '买入价', '库'],
      [
        ['a', '新机器', '1000', '仓库A'],
      ],
    );
    final service = ExcelImportService(db: dst, repository: repoOf(dst));
    final preview = await service.parse(bytes);

    expect(preview.ok, isFalse);
    expect(
      preview.errors.map((e) => e.message).join('|'),
      contains('库'),
    );
  });

  test('入库状态列也认英文取值', () async {
    final bytes = buildSheet(
      ['id', '名称', '买入价', '库', '入库状态'],
      [
        ['a', '新机器', '1000', 'risk', 'pending_first'],
      ],
    );
    final service = ExcelImportService(db: dst, repository: repoOf(dst));
    final preview = await service.parse(bytes);
    expect(preview.errors, isEmpty);
    await service.apply(preview);

    final row = await (dst.select(
      dst.items,
    )..where((t) => t.id.equals('a'))).getSingle();
    expect(row.stockBucket, StockBucket.risk);
    expect(row.intakeStage, IntakeStage.pendingFirst);
  });
}
