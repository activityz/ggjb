import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/domain/inspection_steps.dart';

void main() {
  test('15 项且 key 唯一、顺序固定', () {
    expect(inspectionSteps.length, 15);
    expect(inspectionSteps.map((s) => s.key).toSet().length, 15);
    expect(inspectionSteps.first.key, 'appearance');
    expect(inspectionSteps.last.key, 'mainboard');
  });

  test('第 2 项「关于本机」详情含型号与地区编码原文', () {
    final step = inspectionSteps[1];
    expect(step.title, '关于本机');
    expect(step.detail, contains('M=零售机'));
    expect(step.detail, contains('CH=国行'));
    expect(step.detail, contains('电池健康度'));
  });

  test('第 13 项「气密性」详情含两种测法与免责句', () {
    final step = inspectionSteps[12];
    expect(step.title, '气密性');
    expect(step.detail, contains('指针缓慢下落算正常'));
    expect(step.detail, contains('轻轻吹气'));
    expect(step.detail, contains('不能作为唯一依据'));
  });

  test('简写标题不堆叠正文', () {
    for (final step in inspectionSteps) {
      expect(step.title.length, lessThanOrEqualTo(8), reason: step.title);
      expect(step.title.contains('\n'), isFalse);
    }
  });

  test('单文件上限 50MB', () {
    expect(maxInspectionFileBytes, 50 * 1024 * 1024);
  });

  test('stepByKey 命中与未命中', () {
    expect(stepByKey('airtight')?.title, '气密性');
    expect(stepByKey('nope'), isNull);
  });
}
