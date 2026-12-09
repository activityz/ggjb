import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/money.dart';
import 'package:ggjb/features/item_detail/item_detail_page.dart';
import 'package:ggjb/features/refunds/refund_pages.dart';

/// seam: 有退货记录时，退货明细页必须把它列出来（卡片点进去不能是空页）。
void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  testWidgets('有退货记录时列出售价、退款与净留', (tester) async {
    final now = DateTime.now();
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: 'i1',
            title: '退货测试机',
            buyPriceCents: 500000,
            sellPriceCents: const Value(600000),
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev',
            status: const Value(ItemStatus.returned),
            refundCents: const Value(600000),
            refundReceived: const Value(true),
            returnedAt: Value(now),
          ),
        );
    await db
        .into(db.saleCycles)
        .insert(
          SaleCyclesCompanion.insert(
            id: 'r1',
            itemId: 'i1',
            seq: 1,
            status: const Value(CycleStatus.returned),
            refundCents: const Value(600000),
            sellPriceCents: const Value(600000),
            wasReceived: const Value(true),
            closedAt: Value(now),
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev',
          ),
        );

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
          home: const ReturnsPage(filter: DashboardFilter.all),
        ),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 120));
    }

    expect(find.text('退货测试机'), findsOneWidget);
    expect(find.text(Money(-600000).toYuanString()), findsWidgets);
    expect(find.textContaining('已收'), findsOneWidget);

    // 点条目进商品详情
    await tester.tap(find.text('退货测试机'));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 150));
    }
    expect(find.byType(ItemDetailPage), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
