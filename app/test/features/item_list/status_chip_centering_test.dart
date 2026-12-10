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

/// seam: 明细列表顶部的状态筛选条（用户口中的「tab 栏」）。
///
/// 抓得住：选中态把文字挤到一边（M3 FilterChip 默认在选中时插入对勾）。
/// 漏掉：真机字体下的亚像素差；这里用 1dp 容差，比像素级比对稳。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> openList(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360 * 3, 780 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final at = DateTime(2026, 1, 1, 12);
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: 'i1',
            title: '测试机',
            buyPriceCents: 100000,
            sellPriceCents: const Value(150000),
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
            status: const Value(ItemStatus.completed),
          ),
        );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          deviceIdProvider.overrideWithValue('test-device'),
          deviceNameProvider.overrideWithValue('测试设备'),
        ],
        child: MaterialApp(
          theme: buildAppTheme(
            Brightness.light,
          ).copyWith(splashFactory: NoSplash.splashFactory),
          home: const ItemListPage(initialFilter: ItemFilter()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 120));
    }
  }

  double horizontalOffset(WidgetTester tester, String label) {
    final text = tester.getRect(find.text(label).first);
    final chip = tester.getRect(
      find.ancestor(of: find.text(label).first, matching: find.byType(FilterChip))
          .first,
    );
    return (text.center.dx - chip.center.dx).abs();
  }

  testWidgets('选中与未选中的状态标签，文字都居中', (tester) async {
    await openList(tester);

    expect(horizontalOffset(tester, '全部'), lessThanOrEqualTo(1.0));
    expect(horizontalOffset(tester, '在库'), lessThanOrEqualTo(1.0));

    await tester.tap(find.text('在库'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(horizontalOffset(tester, '在库'), lessThanOrEqualTo(1.0));
    expect(horizontalOffset(tester, '全部'), lessThanOrEqualTo(1.0));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
