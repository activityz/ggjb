import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/features/dashboard/dashboard_page.dart';

/// seam: 看板「退卖家」卡 —— 必须显示真实单数与退款，而不是恒 0。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 120));
    }
    await tester.pump(const Duration(milliseconds: 600));
  }

  testWidgets('退卖家卡显示 1 单 · 退款 ¥900', (tester) async {
    final now = DateTime(2026, 12, 13, 12);
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: 'r1',
            title: '风险机',
            buyPriceCents: 100000,
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev-test',
            status: const Value(ItemStatus.returnedToSeller),
            stockBucket: const Value(StockBucket.risk),
            intakeStage: const Value(IntakeStage.stocked),
            refundCents: const Value(90000),
            refundReceived: const Value(true),
            returnedAt: Value(now),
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
          home: const DashboardPage(),
        ),
      ),
    );
    await settle(tester);

    // 卡片在页面下方，先滚到能看见为止。
    for (var i = 0; i < 16; i++) {
      if (find.text('1 单 · 退款 ¥900').evaluate().isNotEmpty) break;
      await tester.drag(find.byType(ListView).first, const Offset(0, -300));
      await tester.pump();
    }
    await settle(tester);

    expect(find.text('1 单 · 退款 ¥900'), findsOneWidget);
    expect(find.text('-¥100'), findsWidgets, reason: '退卖家损益 -¥100');
  });
}
