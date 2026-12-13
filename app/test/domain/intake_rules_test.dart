import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:ggjb/domain/inspection_steps.dart';
import 'package:ggjb/domain/intake_rules.dart';

Map<String, InspectionResult> allPass() => {
  for (final step in inspectionSteps) step.key: InspectionResult.pass,
};

void main() {
  group('inspectionError', () {
    test('手机缺一项：给出条数与该项标题', () {
      final results = allPass()..remove('touch');
      final error = inspectionError(
        category: '手机',
        isNew: true,
        hasStored: false,
        results: results,
      );
      expect(error, isNotNull);
      expect(error, contains('还有 1 项未填'));
      expect(error, contains('屏幕触控'));
    });

    test('手机填满不报错', () {
      expect(
        inspectionError(
          category: '手机',
          isNew: true,
          hasStored: false,
          results: allPass(),
        ),
        isNull,
      );
    });

    test('非手机品类不要求', () {
      expect(
        inspectionError(
          category: '耳机',
          isNew: true,
          hasStored: false,
          results: const {},
        ),
        isNull,
      );
    });

    test('升级前老记录（没有记录）不拦', () {
      expect(
        inspectionError(
          category: '手机',
          isNew: false,
          hasStored: false,
          results: const {},
        ),
        isNull,
      );
    });

    test('已录过验机的记录被改成残缺要拦', () {
      final results = allPass()..remove('airtight');
      final error = inspectionError(
        category: '手机',
        isNew: false,
        hasStored: true,
        results: results,
      );
      expect(error, contains('气密性'));
    });
  });

  group('inspectionDiffs', () {
    test('两轮一致返回空', () {
      expect(inspectionDiffs(allPass(), allPass()), isEmpty);
    });

    test('差一项精确列出两轮的结论', () {
      final second = allPass()..['airtight'] = InspectionResult.fail;
      final diffs = inspectionDiffs(allPass(), second);
      expect(diffs.length, 1);
      expect(diffs.single.step.title, '气密性');
      expect(diffs.single.first, InspectionResult.pass);
      expect(diffs.single.second, InspectionResult.fail);
    });

    test('二审漏填一项也算不一致', () {
      final second = allPass()..remove('imei');
      final diffs = inspectionDiffs(allPass(), second);
      expect(diffs.single.step.title, '查 IMEI');
      expect(diffs.single.second, isNull);
    });
  });

  group('reviewerError', () {
    test('二审人与一审人相同要拦', () {
      expect(reviewerError('明', '明'), isNotNull);
    });

    test('不同人不拦', () {
      expect(reviewerError('明', '慈'), isNull);
    });

    test('没有一审人（老记录）不拦', () {
      expect(reviewerError(null, '慈'), isNull);
    });
  });

  group('defaultBucket 与二次确认文案', () {
    test('全通过 → 正常库', () {
      expect(defaultBucket(allPass()), StockBucket.normal);
    });

    test('任一项未通过 → 风险库', () {
      final results = allPass()..['airtight'] = InspectionResult.fail;
      expect(defaultBucket(results), StockBucket.risk);
    });

    test('没有结论 → 正常库', () {
      expect(defaultBucket(const {}), StockBucket.normal);
    });

    test('与结论不符时给出确认文案', () {
      expect(
        bucketMismatchNote(StockBucket.risk, allPass()),
        contains('全部通过'),
      );
      expect(
        bucketMismatchNote(StockBucket.risk, allPass()),
        contains('风险库'),
      );
      final withFail = allPass()..['touch'] = InspectionResult.fail;
      expect(
        bucketMismatchNote(StockBucket.normal, withFail),
        contains('未通过'),
      );
    });

    test('一致时不弹确认', () {
      expect(bucketMismatchNote(StockBucket.normal, allPass()), isNull);
    });
  });

  group('intakeStageAfter', () {
    test('已入库 + 在库 + 改了验机 → 退回待二审', () {
      expect(
        intakeStageAfter(
          stage: IntakeStage.stocked,
          inspectionChanged: true,
          status: ItemStatus.inStock,
        ),
        IntakeStage.pendingSecond,
      );
    });

    test('已入库 + 已上架 + 改了验机 → 退回待二审', () {
      expect(
        intakeStageAfter(
          stage: IntakeStage.stocked,
          inspectionChanged: true,
          status: ItemStatus.listed,
        ),
        IntakeStage.pendingSecond,
      );
    });

    test('已卖出商品补录不改状态', () {
      expect(
        intakeStageAfter(
          stage: IntakeStage.stocked,
          inspectionChanged: true,
          status: ItemStatus.sold,
        ),
        IntakeStage.stocked,
      );
    });

    test('只改备注不动状态', () {
      expect(
        intakeStageAfter(
          stage: IntakeStage.stocked,
          inspectionChanged: false,
          status: ItemStatus.inStock,
        ),
        IntakeStage.stocked,
      );
    });

    test('本来就在待二审不会跳回已入库', () {
      expect(
        intakeStageAfter(
          stage: IntakeStage.pendingSecond,
          inspectionChanged: true,
          status: ItemStatus.inStock,
        ),
        IntakeStage.pendingSecond,
      );
    });
  });
}
