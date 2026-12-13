import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/features/item_detail/item_detail_page.dart';

/// seam: 升级前的老商品 —— 两轮签名都显示「未记录」，不能显示成「待二审」。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> putLegacy() async {
    final at = DateTime(2026, 6, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'p1',
        title: '老机器',
        category: const Value('手机'),
        buyPriceCents: 100000,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev',
      ),
    );
  }

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 3600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          deviceIdProvider.overrideWithValue('dev'),
          deviceNameProvider.overrideWithValue('测试设备'),
        ],
        child: MaterialApp(
          theme: buildAppTheme(
            Brightness.light,
          ).copyWith(splashFactory: NoSplash.splashFactory),
          home: const ItemDetailPage(itemId: 'p1'),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 120));
    }
    await tester.pump(const Duration(milliseconds: 600));
  }

  Future<void> close(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump(const Duration(milliseconds: 20));
  }

  testWidgets('老商品两栏都是未记录，不出现待二审', (tester) async {
    await putLegacy();
    await open(tester);

    expect(find.text('未记录'), findsNWidgets(2));
    expect(find.text('待二审'), findsNothing);
    expect(find.text('去二审'), findsNothing);
    expect(find.textContaining('已入库'), findsWidgets);

    await close(tester);
  });
}
