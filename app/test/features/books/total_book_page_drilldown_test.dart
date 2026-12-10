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
import 'package:ggjb/features/item_list/item_list_page.dart';

/// seam: 总类页净利大卡的三颗胶囊 —— 点得动，且落点与胶囊上的数字同口径。
///
/// 口径来源（不在测试里重算，直接读规格）：
/// - 已卖出 = sold + completed（`ProfitCalculator` 里 soldCount 只在这两个分支自增）
/// - 未卖出 = inStock + listed（activeCount 只在 ProfitKind.asset 自增）
/// - 运营 → 运营类页（onOpenBucket(2)）
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seed(
    String id,
    String title,
    ItemStatus status, {
    int buyCents = 100000,
    int? sellCents,
    DateTime? sellDate,
  }) async {
    final at = DateTime(2026, 1, 1, 12);
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: id,
            title: title,
            buyPriceCents: buyCents,
            sellPriceCents: Value(sellCents ?? (status.isRealized ? 120000 : null)),
            sellDate: Value(sellDate),
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
            status: Value(status),
          ),
        );
  }

  Future<void> seedOperating(int cents) async {
    final at = DateTime(2026, 3, 2, 10);
    await db
        .into(db.operatingCosts)
        .insert(
          OperatingCostsCompanion.insert(
            id: 'op1',
            kind: '房租',
            amountCents: cents,
            spentAt: at,
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
          ),
        );
  }

  Future<void> pumpTotal(WidgetTester tester, List<int> opened) async {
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

  Future<void> settleRoute(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 150));
    }
    await tester.pump(const Duration(milliseconds: 600));
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  }

  /// 2 单已卖出 + 1 单已到账 + 1 单在库 + 1 单已上架
  Future<void> seedMixed() async {
    await seed('s1', '卖出机一', ItemStatus.sold);
    await seed('s2', '卖出机二', ItemStatus.sold);
    await seed('c1', '到账机', ItemStatus.completed);
    await seed('a1', '在库机', ItemStatus.inStock);
    await seed('a2', '上架机', ItemStatus.listed);
  }

  testWidgets('点「已卖出」打开明细，只出已实现状态的三单', (tester) async {
    await seedMixed();
    await pumpTotal(tester, []);

    expect(find.text('已卖出 3'), findsOneWidget);
    await tester.tap(find.text('已卖出 3'));
    await settleRoute(tester);

    expect(find.byType(ItemListPage), findsOneWidget);
    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('已卖出')),
      findsOneWidget,
    );
    expect(find.text('卖出机一'), findsOneWidget);
    expect(find.text('卖出机二'), findsOneWidget);
    expect(find.text('到账机'), findsOneWidget);
    expect(find.text('在库机'), findsNothing);
    expect(find.text('上架机'), findsNothing);

    await unmount(tester);
  });

  testWidgets('点「未卖出」打开明细，只出在库与已上架', (tester) async {
    await seedMixed();
    await pumpTotal(tester, []);

    expect(find.text('未卖出 2'), findsOneWidget);
    await tester.tap(find.text('未卖出 2'));
    await settleRoute(tester);

    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('未卖出')),
      findsOneWidget,
    );
    expect(find.text('在库机'), findsOneWidget);
    expect(find.text('上架机'), findsOneWidget);
    expect(find.text('卖出机一'), findsNothing);
    expect(find.text('到账机'), findsNothing);

    await unmount(tester);
  });

  testWidgets('点「运营」切到运营类页，不另开明细页', (tester) async {
    await seed('c1', '到账机', ItemStatus.completed);
    await seedOperating(456700);
    final opened = <int>[];
    await pumpTotal(tester, opened);

    expect(find.text('运营 ${Money(456700).toYuanString()}'), findsOneWidget);
    await tester.tap(find.text('运营 ${Money(456700).toYuanString()}'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(opened, [2]);
    expect(find.byType(ItemListPage), findsNothing);

    await unmount(tester);
  });

  testWidgets('下钻沿用总类页的时间段', (tester) async {
    final now = DateTime.now();
    final thisMonth = DateTime(now.year, now.month, 2, 10);
    final lastMonth = DateTime(now.year, now.month - 1, 2, 10);
    await seed('cur', '本月机', ItemStatus.completed, sellDate: thisMonth);
    await seed('old', '上月机', ItemStatus.completed, sellDate: lastMonth);

    await pumpTotal(tester, []);

    // 全部时间：两单都算
    expect(find.text('已卖出 2'), findsOneWidget);

    // 切到本月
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
    expect(find.text('已卖出 1'), findsOneWidget);

    await tester.tap(find.text('已卖出 1'));
    await settleRoute(tester);

    expect(find.text('本月机'), findsOneWidget);
    expect(find.text('上月机'), findsNothing);

    await unmount(tester);
  });
}
