import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/features/item_edit/item_edit_page.dart';
import 'package:drift/drift.dart' show Value;

/// seam: 编辑页 —— 手机品类必须 15 项齐全才允许保存；非手机直接入库。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> pump(WidgetTester tester, {String? itemId}) async {
    tester.view.physicalSize = const Size(1000, 2600);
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
          home: ItemEditPage(itemId: itemId),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 80));
    }
  }

  Future<void> close(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump(const Duration(milliseconds: 20));
  }

  Finder fieldOf(String label) => find
      .ancestor(of: find.text(label), matching: find.byType(TextField))
      .first;

  Future<void> type(WidgetTester tester, String label, String text) async {
    final field = fieldOf(label);
    await tester.scrollUntilVisible(
      field,
      160,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();
    await tester.enterText(field, text);
    await tester.pump();
  }

  Future<void> tapSave(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(TextButton, '保存'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('手机品类没验机：保存被拦，商品不落库', (tester) async {
    await pump(tester);
    await type(tester, '名称 *', 'iPhone 13');
    await type(tester, '买入价（元）*', '1200');
    await tapSave(tester);

    expect(find.textContaining('还有 15 项未填'), findsOneWidget);
    expect(await db.select(db.items).get(), isEmpty);

    await close(tester);
  });

  testWidgets('历史非手机商品编辑保存：不要求验机、不改分类', (tester) async {
    final at = DateTime(2026, 1, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'legacy',
        title: 'AirPods',
        category: const Value('耳机'),
        buyPriceCents: 30000,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev-test',
      ),
    );

    await pump(tester, itemId: 'legacy');
    await tapSave(tester);

    final row = (await (db.select(
      db.items,
    )..where((t) => t.id.equals('legacy'))).getSingle());
    expect(row.title, 'AirPods');
    expect(row.intakeStage, IntakeStage.stocked);
    expect(row.category, '耳机', reason: '分类固定显示，不能把老记录改成手机');

    await close(tester);
  });

  testWidgets('手机品类下出现「去验机」入口，点开是验机（一审）', (tester) async {
    await pump(tester);
    await type(tester, '名称 *', 'iPhone 13');
    await type(tester, '买入价（元）*', '1200');

    final entry = find.text('去验机');
    await tester.scrollUntilVisible(
      entry,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(entry, findsOneWidget);
    expect(find.textContaining('验机 15 项'), findsOneWidget);

    await tester.tap(entry);
    await tester.pumpAndSettle();
    expect(find.text('验机（一审）'), findsOneWidget);

    await close(tester);
  });
}
