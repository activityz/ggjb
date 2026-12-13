import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';
import 'package:ggjb/features/inspection/inspection_page.dart';
import 'package:ggjb/features/inspection/inspection_session.dart';

/// seam: 验机页（不起数据库）。15 项标题、详情原文、单选状态、完成拦截。
void main() {
  Future<void> pumpPage(WidgetTester tester, InspectionSession session) async {
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    });
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(Brightness.light),
        home: InspectionPage(title: '验机', session: session),
      ),
    );
    await tester.pump();
  }

  testWidgets('第一屏能看到前几项，滚动后能看到最后一项', (tester) async {
    await pumpPage(tester, InspectionSession());

    expect(find.text('1. ${inspectionSteps.first.title}'), findsOneWidget);
    expect(find.text('2. ${inspectionSteps[1].title}'), findsOneWidget);

    for (var i = 0; i < 8; i++) {
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pump();
    }
    expect(find.text('15. ${inspectionSteps.last.title}'), findsOneWidget);
  });

  testWidgets('点详情弹出该项原文', (tester) async {
    await pumpPage(tester, InspectionSession());

    await tester.tap(find.text('详情').first);
    await tester.pumpAndSettle();

    expect(find.textContaining('看磕碰、划痕、屏幕边框'), findsOneWidget);
  });

  testWidgets('选「未通过」后进度与未通过数更新', (tester) async {
    final session = InspectionSession();
    await pumpPage(tester, session);

    await tester.tap(find.text('未通过').first);
    await tester.pump();

    expect(session.results['appearance'], InspectionResult.fail);
    expect(find.textContaining('已填 1/15'), findsOneWidget);
    expect(find.textContaining('未通过 1'), findsOneWidget);
  });

  testWidgets('没填完点完成只提示，不返回', (tester) async {
    await pumpPage(tester, InspectionSession());

    await tester.tap(find.text('完成'));
    await tester.pump();

    expect(find.textContaining('还有 15 项没填'), findsOneWidget);
    expect(find.text('验机'), findsOneWidget, reason: '页面还在');
  });

  testWidgets('填满后点完成会返回上一页', (tester) async {
    final session = InspectionSession(
      results: {
        for (final step in inspectionSteps) step.key: InspectionResult.pass,
      },
    );
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(Brightness.light),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<bool>(
                    builder: (_) =>
                        InspectionPage(title: '验机', session: session),
                  ),
                ),
                child: const Text('打开'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('完成'));
    await tester.pumpAndSettle();

    expect(find.text('打开'), findsOneWidget, reason: '已经回到上一页');
  });
}
