import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/theme.dart';
import 'package:ggjb/features/inspection/inspection_page.dart';
import 'package:ggjb/features/inspection/inspection_session.dart';

/// seam: 二审页 —— 从空开始，不预填、不预看一审结论。
void main() {
  Future<void> pumpSecond(WidgetTester tester, InspectionSession session) async {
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
        home: InspectionPage(
          title: '二审',
          session: session,
          hint: '独立再验一遍：这里不显示一审的结论与附件，15 项都自己看。',
          completeLabel: '提交二审',
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('二审页从空开始：15 项都没选、看不到一审结论', (tester) async {
    final session = InspectionSession();
    await pumpSecond(tester, session);

    expect(find.text('二审'), findsOneWidget);
    expect(session.results, isEmpty);
    expect(
      find.byIcon(Icons.radio_button_checked),
      findsNothing,
      reason: '没有任何一项被预填',
    );
    expect(find.textContaining('不显示一审'), findsOneWidget);
  });

  testWidgets('没填满点提交二审只提示', (tester) async {
    await pumpSecond(tester, InspectionSession());

    await tester.tap(find.text('提交二审'));
    await tester.pump();

    expect(find.textContaining('还有 15 项没填'), findsOneWidget);
  });
}
