import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/features/books/total_book_page.dart';
import 'package:ggjb/features/dashboard/dashboard_page.dart';
import 'package:ggjb/features/item_list/item_list_page.dart';
import 'package:ggjb/features/operating/operating_cost_page.dart';

/// seam: 四个主页面在手机默认宽度（360×780）下渲染完整 —— 只断言「没有布局溢出」。
///
/// 抓得住：任何 RenderFlex 溢出（会被 takeException 收到）。
/// 漏掉：被 ClipRect 悄悄裁掉的视觉问题；像素级对齐不在这里管。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seed() async {
    final at = DateTime(2026, 1, 1, 12);
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: 'c1',
            title: 'iPhone 17 Pro Max 256G 深空黑',
            buyPriceCents: 1280000,
            sellPriceCents: const Value(1580000),
            sellDate: Value(at),
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
            status: const Value(ItemStatus.completed),
          ),
        );
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: 'a1',
            title: '华为 Mate 80 Pro 512G 曜石黑',
            buyPriceCents: 1180000,
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
            status: const Value(ItemStatus.inStock),
          ),
        );
    await db
        .into(db.operatingCosts)
        .insert(
          OperatingCostsCompanion.insert(
            id: 'op1',
            kind: '房租',
            amountCents: 456700,
            spentAt: at,
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
          ),
        );
  }

  Future<void> pumpPage(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(360 * 3, 780 * 3);
    tester.view.devicePixelRatio = 3;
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
          home: page,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 150));
    }
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  }

  testWidgets('总类页 360dp 无溢出', (tester) async {
    await seed();
    await pumpPage(tester, TotalBookPage(onOpenBucket: (_) {}));
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('手机类页 360dp 无溢出', (tester) async {
    await seed();
    await pumpPage(tester, const DashboardPage());
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('明细列表 360dp 无溢出', (tester) async {
    await seed();
    await pumpPage(tester, const ItemListPage(initialFilter: ItemFilter()));
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('运营类页 360dp 无溢出', (tester) async {
    await seed();
    await pumpPage(tester, const OperatingCostPage());
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });
}
