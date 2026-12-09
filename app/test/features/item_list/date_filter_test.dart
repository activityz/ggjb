import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/date_period.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/features/item_list/item_list_page.dart';

/// seam: 明细页的时间筛选 —— 「今天买的、还没卖」的单子必须能被筛到。
void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seedToday({String id = 'today'}) async {
    final now = DateTime.now();
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: id,
            title: '今天买的机器',
            buyPriceCents: 100000,
            buyDate: Value(now),
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev-test',
            status: const Value(ItemStatus.inStock),
          ),
        );
  }

  Future<void> pumpList(WidgetTester tester, ItemFilter filter) async {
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
          home: ItemListPage(initialFilter: filter),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 150));
    }
    await tester.pump(const Duration(milliseconds: 800));
  }

  testWidgets('按「买入或卖出」筛本月，今天买入的在库单能出现', (tester) async {
    await seedToday();
    await pumpList(
      tester,
      ItemFilter(
        dateField: DateField.both,
        range: DateRange.thisMonth(DateTime.now()),
      ),
    );

    expect(find.text('今天买的机器'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('只按卖出日期筛，今天买入未卖的单子不出现（对照）', (tester) async {
    await seedToday();
    await pumpList(
      tester,
      ItemFilter(
        dateField: DateField.sell,
        range: DateRange.thisMonth(DateTime.now()),
      ),
    );

    expect(find.text('今天买的机器'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
