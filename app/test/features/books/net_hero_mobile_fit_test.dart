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
import 'package:ggjb/domain/money.dart';
import 'package:ggjb/features/books/total_book_page.dart';

/// seam: 总类页净利大卡的主金额 —— 窄屏下缩字号，而不是打省略号。
///
/// 360dp、卡片内可用宽度 = 360 − 页面左右 16×2 − 卡片左右 20×2 = 288dp。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> pumpTotal(WidgetTester tester) async {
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
          home: TotalBookPage(onOpenBucket: (_) {}),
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

  testWidgets('360dp：十万元级净利完整显示，不省略', (tester) async {
    final at = DateTime(2026, 1, 1, 12);
    // 6 单，每单赚 2 万元 → 净利 12 万元
    for (var i = 0; i < 6; i++) {
      await db
          .into(db.items)
          .insert(
            ItemsCompanion.insert(
              id: 'c$i',
              title: '大额机 $i',
              buyPriceCents: 1000000,
              sellPriceCents: const Value(3000000),
              createdAt: at,
              updatedAt: at,
              deviceId: 'dev-test',
              status: const Value(ItemStatus.completed),
            ),
          );
    }

    await pumpTotal(tester);

    const net = 12000000; // 分
    expect(find.text(Money(net).toYuanString()), findsWidgets);
    expect(tester.takeException(), isNull);

    // 净利用 GradientText（发光层 + 主文字），两层的字号一致，取第一层即可
    final paragraph = tester.renderObject<RenderParagraph>(
      find
          .descendant(
            of: find.text(Money(net).toYuanString()).first,
            matching: find.byType(RichText),
          )
          .first,
    );
    expect(paragraph.didExceedMaxLines, isFalse, reason: '金额不许省略');
    expect(
      tester.getRect(find.text(Money(net).toYuanString()).first).width,
      lessThanOrEqualTo(288.5),
      reason: '金额宽度不得超过卡片可用宽度',
    );
    expect(
      paragraph.text.style!.fontSize,
      lessThan(38.0),
      reason: '位数多时必须缩字号，而不是硬挤',
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
