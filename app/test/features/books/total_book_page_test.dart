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
import 'package:ggjb/features/books/total_book_page.dart';

/// seam: TotalBookPage —— 三行总账的金额与下钻目标。
/// 夹具：一台已到账（10 万买、12 万卖）+ 一台在库（6 万买）+ 房租 50 元。
/// 期望：手机毛利 200 元、运营支出 50 元、净利 150 元、在库占用 600 元。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seedItem(
    String id,
    ItemStatus status,
    int buyCents, {
    int? sellCents,
  }) async {
    final now = DateTime(2026, 3, 1, 12);
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: id,
            title: '测试机 $id',
            buyPriceCents: buyCents,
            sellPriceCents: Value(sellCents),
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev-test',
            status: Value(status),
          ),
        );
  }

  Future<void> seedDated(
    String id,
    int buyCents,
    int sellCents,
    DateTime date,
  ) async {
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: id,
            title: '测试机 $id',
            buyPriceCents: buyCents,
            sellPriceCents: Value(sellCents),
            buyDate: Value(date),
            sellDate: Value(date),
            createdAt: date,
            updatedAt: date,
            deviceId: 'dev-test',
            status: const Value(ItemStatus.completed),
          ),
        );
  }

  Future<void> seedOperating() async {
    final at = DateTime(2026, 3, 2, 10);
    await db
        .into(db.operatingCosts)
        .insert(
          OperatingCostsCompanion.insert(
            id: 'op1',
            kind: '房租',
            amountCents: 5000,
            spentAt: at,
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
          ),
        );
  }

  Future<void> pumpTotal(
    WidgetTester tester,
    List<int> opened,
  ) async {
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
          home: TotalBookPage(onOpenBucket: opened.add),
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

  testWidgets('三块总账的数字与在库脚注', (tester) async {
    await seedItem('a', ItemStatus.completed, 100000, sellCents: 120000);
    await seedItem('b', ItemStatus.inStock, 60000);
    await seedOperating();

    await pumpTotal(tester, []);

    expect(find.text('手机毛利'), findsOneWidget);
    expect(find.text('运营支出'), findsOneWidget);
    expect(find.text('净利'), findsOneWidget);
    expect(find.text(Money(20000).toYuanString()), findsOneWidget);
    expect(find.text(Money(-5000).toYuanString()), findsOneWidget);
    // 净利用 GradientText（发光层 + 主文字），同一个数字会出现两个 Text
    expect(find.text(Money(15000).toYuanString()), findsWidgets);
    expect(
      find.text('在库 1 台 · 占用 ${Money(60000).toYuanString()}，不算费用'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('切到本月后三块金额按区间重算', (tester) async {
    final now = DateTime.now();
    final thisMonth = DateTime(now.year, now.month, 2, 10);
    final lastMonth = DateTime(now.year, now.month - 1, 2, 10);
    // 本月这单赚 200 元，上月那单赚 300 元
    await seedDated('cur', 100000, 120000, thisMonth);
    await seedDated('old', 100000, 130000, lastMonth);

    await pumpTotal(tester, []);

    // 默认全部时间：毛利 / 净利都是 500 元
    expect(find.text(Money(50000).toYuanString()), findsWidgets);

    // 打开筛选 → 本月 → 应用
    await tester.tap(find.text('全部时间').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('本月'));
    await tester.pump();
    await tester.tap(find.text('应用'));
    await tester.pump();
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 150));
    }

    expect(find.text(Money(20000).toYuanString()), findsWidgets);
    expect(find.text(Money(50000).toYuanString()), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('点手机毛利与运营支出分别请求切到第 1、2 本账', (tester) async {
    await seedItem('a', ItemStatus.completed, 100000, sellCents: 120000);
    await seedOperating();
    final opened = <int>[];

    await pumpTotal(tester, opened);

    await tester.tap(find.text('手机毛利'));
    await tester.pump();
    expect(opened, [1]);

    await tester.tap(find.text('运营支出'));
    await tester.pump();
    expect(opened, [1, 2]);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
