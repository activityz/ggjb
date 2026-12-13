import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';
import 'package:ggjb/features/item_detail/item_detail_page.dart';

/// seam: 详情页入库块 —— 库待定、两轮签名、两轮对照、验机视频不进图片区。
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> putPhone() async {
    final at = DateTime(2026, 6, 1, 12);
    await db.into(db.items).insert(
      ItemsCompanion.insert(
        id: 'p1',
        title: '测试手机',
        category: const Value('手机'),
        buyPriceCents: 100000,
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev',
        intakeStage: const Value(IntakeStage.pendingSecond),
        firstReviewer: const Value('明'),
        firstReviewedAt: Value(at),
      ),
    );
    for (final step in inspectionSteps) {
      await db.into(db.inspections).insert(
        InspectionsCompanion.insert(
          id: 'i-${step.key}',
          itemId: 'p1',
          stepKey: step.key,
          stage: InspectionStage.first,
          result: InspectionResult.pass,
          createdAt: at,
          updatedAt: at,
          deviceId: 'dev',
        ),
      );
    }
    await db.into(db.attachments).insert(
      AttachmentsCompanion.insert(
        id: 'v1',
        itemId: 'p1',
        role: AttachmentRole.inspection,
        stepKey: const Value('appearance'),
        stage: const Value(InspectionStage.first),
        mime: const Value('video/mp4'),
        bytes: Uint8List.fromList([1, 2, 3]),
        sizeBytes: const Value(3),
        createdAt: at,
        updatedAt: at,
        deviceId: 'dev',
      ),
    );
  }

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 3600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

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
          home: const ItemDetailPage(itemId: 'p1'),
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

  Future<void> close(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump(const Duration(milliseconds: 20));
  }

  testWidgets('待二审：库显示待定建议值、一审签名、去二审入口', (tester) async {
    await putPhone();
    await open(tester);

    expect(find.text('入库'), findsOneWidget);
    expect(find.textContaining('待定 · 建议 正常库'), findsOneWidget);
    expect(find.textContaining('明 ·'), findsOneWidget);
    expect(find.text('待二审'), findsWidgets);
    expect(find.text('去二审'), findsOneWidget);

    await close(tester);
  });

  testWidgets('验机视频不进图片区，两轮对照能显示项目', (tester) async {
    await putPhone();
    await open(tester);

    expect(
      find.textContaining('还没有图片'),
      findsOneWidget,
      reason: '视频附件不该混进图片网格',
    );
    expect(find.text('查外观'), findsWidgets);
    expect(find.text('一审结果'), findsOneWidget);
    expect(find.text('二审结果'), findsOneWidget);

    await close(tester);
  });

  testWidgets('已入库后一审、二审都能单独再改', (tester) async {
    await putPhone();
    final at = DateTime(2026, 6, 2, 9, 30, 15);
    await (db.update(db.items)..where((t) => t.id.equals('p1'))).write(
      ItemsCompanion(
        intakeStage: const Value(IntakeStage.stocked),
        secondReviewer: const Value('慈'),
        secondReviewedAt: Value(at),
      ),
    );
    await open(tester);

    expect(find.text('改一审'), findsOneWidget);
    expect(find.text('改二审'), findsOneWidget);
    expect(
      find.textContaining('09:30:15'),
      findsOneWidget,
      reason: '二审时间要精确到秒',
    );

    await close(tester);
  });
}
