import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/features/common/dict_field.dart';

/// seam: DictSheet 顶栏的「+」—— 不输关键字也能新增，提交后直接选中。
void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    // 先把库打开、让字典种子写完，再挂界面 —— 否则 provider 的流可能永远不吐第一帧
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  }

  Future<TextEditingController> pumpField(WidgetTester tester) async {
    final controller = TextEditingController();
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1.0;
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
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: DictField(
                controller: controller,
                label: '花在哪',
                kind: 'operating',
              ),
            ),
          ),
        ),
      ),
    );
    await settle(tester);
    return controller;
  }

  testWidgets('右上角「+」新增后写库并直接选中', (tester) async {
    final controller = await pumpField(tester);

    await tester.tap(find.byType(TextField));
    await settle(tester);
    expect(find.text('选花在哪'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await settle(tester);

    await tester.enterText(find.byType(TextField).last, '宽带费');
    await tester.tap(find.text('存下'));
    await settle(tester);

    expect(controller.text, '宽带费');

    final rows = await db.select(db.dictEntries).get();
    final added = rows.where((e) => e.label == '宽带费').toList();
    expect(added, hasLength(1));
    expect(added.single.builtIn, 0);
    expect(added.single.kind, 'operating');
    await close(tester);
  });

  testWidgets('空值不写库，弹窗不关', (tester) async {
    await pumpField(tester);

    await tester.tap(find.byType(TextField));
    await settle(tester);
    await tester.tap(find.byIcon(Icons.add));
    await settle(tester);

    await tester.tap(find.text('存下'));
    await settle(tester);

    expect(find.text('新增花在哪'), findsOneWidget);
    final rows = await db.select(db.dictEntries).get();
    expect(rows.where((e) => e.label == '宽带费'), isEmpty);
    await close(tester);
  });

  testWidgets('重名直接选中已有项，不写第二条', (tester) async {
    final controller = await pumpField(tester);

    await tester.tap(find.byType(TextField));
    await settle(tester);
    await tester.tap(find.byIcon(Icons.add));
    await settle(tester);

    await tester.enterText(find.byType(TextField).last, '房租');
    await tester.tap(find.text('存下'));
    await settle(tester);

    expect(controller.text, '房租');
    final rows = await db.select(db.dictEntries).get();
    expect(rows.where((e) => e.label == '房租' && e.kind == 'operating'), hasLength(1));
    await close(tester);
  });
}
