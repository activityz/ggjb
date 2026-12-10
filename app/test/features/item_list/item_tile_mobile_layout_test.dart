import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/features/item_list/item_list_page.dart';

/// seam: ItemListPage 的条目金额行 —— 360dp 下「本金 / 占用」必须整段留在屏内。
///
/// 抓得住：金额行在窄屏的横向溢出（RenderFlex overflow 会被 takeException 收到）。
/// 漏掉：换成真机字体后的亚像素差异（测试字体比真字体宽，只会更严，不会漏报）。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> put({
    String id = 'i1',
    String title = '在库机',
    required ItemStatus status,
    int buyCents = 100000,
    int? sellCents,
    int? expenseCents,
  }) async {
    final at = DateTime(2026, 1, 1, 12);
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: id,
            title: title,
            buyPriceCents: buyCents,
            sellPriceCents: Value(sellCents),
            createdAt: at,
            updatedAt: at,
            deviceId: 'dev-test',
            status: Value(status),
          ),
        );
    if (expenseCents != null) {
      await db
          .into(db.expenses)
          .insert(
            ExpensesCompanion.insert(
              id: 'e-$id',
              itemId: id,
              kind: ExpenseKind.packaging,
              side: ExpenseSide.buy,
              amountCents: expenseCents,
              createdAt: at,
              updatedAt: at,
              deviceId: 'dev-test',
            ),
          );
    }
  }

  Future<void> openList(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360 * 3, 780 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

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
    await tester.pump(const Duration(milliseconds: 600));
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  }

  testWidgets('360dp：在库单的本金与占用都不出屏', (tester) async {
    await put(status: ItemStatus.inStock, buyCents: 1280000, expenseCents: 69900);
    await openList(tester);

    expect(tester.takeException(), isNull, reason: '金额行不得溢出');

    final capital = find.textContaining('本金', findRichText: true);
    final occupied = find.textContaining('占用');
    expect(capital, findsWidgets, reason: '在途单必须显示本金');
    expect(occupied, findsWidgets, reason: '在途单必须显示占用金额');

    expect(tester.getRect(capital.first).right, lessThanOrEqualTo(360.0));
    expect(tester.getRect(occupied.first).right, lessThanOrEqualTo(360.0));

    await unmount(tester);
  });

  testWidgets('360dp：十万元级金额换行后仍完整且不省略', (tester) async {
    await put(status: ItemStatus.inStock, buyCents: 12800000, expenseCents: 699900);
    await put(
      id: 'i2',
      title: '置换机',
      status: ItemStatus.completed,
      buyCents: 12800000,
      sellCents: 13800000,
    );
    await openList(tester);

    expect(tester.takeException(), isNull, reason: '大额金额不得溢出');

    final occupied = find.textContaining('占用');
    expect(occupied, findsWidgets);
    expect(tester.getRect(occupied.first).right, lessThanOrEqualTo(360.0));
    expect(
      tester.getRect(find.textContaining('本金', findRichText: true).first).right,
      lessThanOrEqualTo(360.0),
    );
    // 右侧金额没有被压缩成截断文本
    final paragraph = tester.renderObject<RenderParagraph>(
      find
          .descendant(
            of: occupied.first,
            matching: find.byType(RichText),
          )
          .first,
    );
    expect(paragraph.didExceedMaxLines, isFalse);

    await unmount(tester);
  });
}
