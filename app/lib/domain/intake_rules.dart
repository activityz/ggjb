/// 入库规则：15 项必填、两轮一致、二审人不能是一审人、库的推导与状态流转。
///
/// 全部是纯函数：状态机与「一致性」是最难用肉眼验的部分，必须能脱离界面测。
library;

import 'enums.dart';
import 'inspection_steps.dart';

/// 需要走验机的品类（字典里的「手机」）。
bool isPhoneCategory(String? category) => category?.trim() == phoneCategory;

/// 两轮之间不一致的一项。
class InspectionDiff {
  const InspectionDiff({
    required this.step,
    required this.first,
    required this.second,
  });

  final InspectionStep step;

  /// 一审的结论；null = 一审漏填（老数据）。
  final InspectionResult? first;

  /// 二审的结论；null = 二审漏填。
  final InspectionResult? second;

  String get firstLabel => first?.label ?? '未填';
  String get secondLabel => second?.label ?? '未填';

  @override
  String toString() => '${step.title}：一审 $firstLabel / 二审 $secondLabel';
}

/// 逐项比对两轮结论。顺序跟随 [inspectionSteps]，方便界面原样展示。
List<InspectionDiff> inspectionDiffs(
  Map<String, InspectionResult> first,
  Map<String, InspectionResult> second,
) {
  final diffs = <InspectionDiff>[];
  for (final step in inspectionSteps) {
    final a = first[step.key];
    final b = second[step.key];
    if (a != b) {
      diffs.add(InspectionDiff(step: step, first: a, second: b));
    }
  }
  return diffs;
}

/// 验机是否齐全。
///
/// - 非手机品类：永远不要求。
/// - 新建（[isNew]）：必须 15 项全填。
/// - 编辑已存在记录：[hasStored] 为真才要求（已录过的不能被改成残缺）；
///   升级前从没录过的老记录不拦，只提示可补录。
String? inspectionError({
  required String? category,
  required bool isNew,
  required bool hasStored,
  required Map<String, InspectionResult> results,
}) {
  if (!isPhoneCategory(category)) return null;
  final required = isNew || hasStored;
  if (!required) return null;

  final missing = <InspectionStep>[
    for (final step in inspectionSteps)
      if (results[step.key] == null) step,
  ];
  if (missing.isEmpty) return null;

  final more = missing.length > 1 ? ' 等' : '';
  return '还有 ${missing.length} 项未填：${missing.first.title}$more';
}

/// 二审人不能与一审人相同；一审人为空（升级前的老记录）时不校验。
String? reviewerError(String? firstReviewer, String candidate) {
  final first = firstReviewer?.trim();
  if (first == null || first.isEmpty) return null;
  if (first == candidate.trim()) return '二审人不能与一审人相同';
  return null;
}

/// 签名前的人与密码校验（纯函数，界面只管把错误显示出来）。
String? signatureError({
  required String? signer,
  required bool hasPin,
  required bool pinMatches,
}) {
  final name = signer?.trim();
  if (name == null || name.isEmpty) return '请选择签名人';
  if (!hasPin) return '$name 还没设置密码，先到「设置 → 人员与密码」设置';
  if (!pinMatches) return '密码不对';
  return null;
}

/// 库的推导：任一项未通过 → 风险库；否则正常库（没有结论也按正常库处理）。
StockBucket defaultBucket(Map<String, InspectionResult> results) {
  for (final step in inspectionSteps) {
    if (results[step.key] == InspectionResult.fail) return StockBucket.risk;
  }
  return StockBucket.normal;
}

/// 人工选库与结论推导不一致时的二次确认文案；一致返回 null。
String? bucketMismatchNote(
  StockBucket bucket,
  Map<String, InspectionResult> results,
) {
  final derived = defaultBucket(results);
  if (bucket == derived) return null;

  if (bucket == StockBucket.risk) {
    return '当前机器验机全部通过，是否添加到风险库？';
  }
  final fails = results.values
      .where((r) => r == InspectionResult.fail)
      .length;
  return '当前机器有 $fails 项未通过，是否添加到正常库？';
}

/// 保存后应该处于哪个入库状态。
///
/// 只有「已入库 + 在库/已上架 + 验机被改动」才退回待二审；
/// 已卖出/已退货/已报废的历史记录不倒退，待状态本身也不跳变。
IntakeStage intakeStageAfter({
  required IntakeStage stage,
  required bool inspectionChanged,
  required ItemStatus status,
}) {
  if (!inspectionChanged) return stage;
  if (stage != IntakeStage.stocked) return stage;
  final inTransit =
      status == ItemStatus.inStock || status == ItemStatus.listed;
  if (!inTransit) return stage;
  return IntakeStage.pendingSecond;
}

/// 已填项数（进度条用）。
int filledCount(Map<String, InspectionResult> results) {
  var count = 0;
  for (final step in inspectionSteps) {
    if (results[step.key] != null) count++;
  }
  return count;
}

/// 未通过项数。
int failCount(Map<String, InspectionResult> results) {
  var count = 0;
  for (final step in inspectionSteps) {
    if (results[step.key] == InspectionResult.fail) count++;
  }
  return count;
}

/// 列表 / 详情上显示的状态文案。
///
/// 还没走完一审二审的商品，底层状态虽然是「在库」（货确实在店里），
/// 但对用户来说它还没入库 —— 显示「未入库」，避免和已入库的机器混在一起。
/// 「在库」这个说法只留给**已入库 + 正常库**：风险库的机器不能上架不能卖，
/// 叫「在库」会让人以为随时能出，所以同样显示「未入库」。
String displayStatusLabel(
  ItemStatus status,
  IntakeStage stage,
  StockBucket bucket,
) {
  if (stage.isPending) return '未入库';
  final saleable = status == ItemStatus.inStock || status == ItemStatus.listed;
  if (saleable && bucket == StockBucket.risk) return '未入库';
  return status.label;
}
