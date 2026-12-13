import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/features/item_list/item_list_page.dart';

/// seam: 列表页的入库标识（待一审 / 待二审 / 风险库）。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> put(
    String id,
    String title, {
    IntakeStage stage = IntakeStage.stocked,
    StockBucket bucket = StockBucket.normal,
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
        intakeStage: Value(stage),
        stockBucket: Value(bucket),
      ),
    );
  }

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          deviceIdProvider.overrideWithValue('dev-test'),
          deviceNameProvider.overrideWithValue('测试设备'),
        ],
        child: MaterialApp(
          theme: buildAppTheme(
            Brightness.light,
          ).copyWith(splashFactory: NoSplash.splashFactory),
          home: const ItemListPage(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump();
  }

  Future<void> close(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump(const Duration(milliseconds: 20));
  }

  testWidgets('待二审与风险库各有标识，正常库没有', (tester) async {
    await put('a', '甲机', stage: IntakeStage.pendingSecond);
    await put('b', '乙机');
    await put('c', '丙机', bucket: StockBucket.risk);

    await pump(tester);

    // 筛选条上只有「待二审」这一颗 chip，所以 2 = chip + 甲的标识。
    expect(find.text('待二审'), findsNWidgets(2));
    expect(find.text('风险库'), findsOneWidget);
    expect(find.text('待一审'), findsOneWidget, reason: '只有筛选 chip');

    await close(tester);
  });

  testWidgets('已入库的风险库才显示风险库标，待状态不显示', (tester) async {
    await put(
      'a',
      '待审的风险机',
      stage: IntakeStage.pendingSecond,
      bucket: StockBucket.risk,
    );

    await pump(tester);

    expect(find.text('风险库'), findsNothing);
    expect(find.text('待二审'), findsNWidgets(2));

    await close(tester);
  });
}
