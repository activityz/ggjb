import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/dao/staff_dao.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/features/staff/staff_page.dart';

/// seam: 人员与密码页（真库）。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          deviceIdProvider.overrideWithValue('dev-test'),
        ],
        child: MaterialApp(
          theme: buildAppTheme(
            Brightness.light,
          ).copyWith(splashFactory: NoSplash.splashFactory),
          home: const StaffPage(),
        ),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 80));
    }
  }

  /// 在测试体内卸载 ProviderScope 并让 drift 的取消定时器跑完 ——
  /// 留到最后由框架卸载会报「Pending timers」。
  Future<void> close(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump(const Duration(milliseconds: 20));
  }

  testWidgets('内置三人在列表里，初始都是未设密码', (tester) async {
    await pump(tester);

    for (final name in const ['明', '慈', '浩']) {
      expect(find.text(name), findsWidgets);
    }
    expect(find.textContaining('未设密码'), findsNWidgets(3));

    await close(tester);
  });

  testWidgets('设置了密码的人显示已设密码', (tester) async {
    final dao = StaffDao(db);
    final ming = (await dao.all()).firstWhere((s) => s.name == '明');
    await dao.setPin(ming.id, '0427');

    await pump(tester);

    expect(find.textContaining('已设密码'), findsOneWidget);
    expect(find.textContaining('未设密码'), findsNWidgets(2));

    await close(tester);
  });
}
