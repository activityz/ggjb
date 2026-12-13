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

/// seam: 列表页的「待一审 / 待二审」筛选。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> put(String id, String title, IntakeStage stage) async {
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

  testWidgets('筛「待二审」只剩待二审商品，取消后恢复', (tester) async {
    await put('a', '甲机', IntakeStage.pendingSecond);
    await put('b', '乙机', IntakeStage.stocked);

    await pump(tester);
    expect(find.text('甲机'), findsOneWidget);
    expect(find.text('乙机'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, '待二审'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('甲机'), findsOneWidget);
    expect(find.text('乙机'), findsNothing);

    await tester.tap(find.widgetWithText(FilterChip, '待二审'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('乙机'), findsOneWidget);

    await close(tester);
  });

  testWidgets('筛「待一审」只剩退回重验的商品', (tester) async {
    await put('a', '甲机', IntakeStage.pendingFirst);
    await put('b', '乙机', IntakeStage.pendingSecond);

    await pump(tester);

    await tester.tap(find.widgetWithText(FilterChip, '待一审'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('甲机'), findsOneWidget);
    expect(find.text('乙机'), findsNothing);

    await close(tester);
  });
}
