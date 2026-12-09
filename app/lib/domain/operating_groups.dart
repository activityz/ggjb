import '../data/db/app_database.dart';

/// 运营类页上的一个细项分组（只做展示聚合，不写库、不改分类字典）。
class OperatingGroup {
  const OperatingGroup({
    required this.label,
    required this.count,
    required this.amountCents,
  });

  final String label;
  final int count;
  final int amountCents;
}

/// 把运营成本按固定细项归组。
///
/// 归组规则写在代码里而不是库结构里：运营成本的 `kind` 本来就是字典文本，
/// 这里只是把「检测设备」「软件订阅」这类叫法映射到页面上固定的几栏。
/// 新增细项不需要改库，落在「其他」里，等这里补一行映射即可。
class OperatingGroups {
  const OperatingGroups._();

  /// 页面上的固定顺序。缺项不显示（金额为 0 的组不占一行）。
  static const List<String> labels = <String>[
    '房租',
    '水电',
    '推广',
    '包装耗材',
    '工具',
    '吃饭',
    '出行',
    '其他',
  ];

  /// 细项 → 分组。没列到的细项归「其他」。
  static const Map<String, String> _bucketOf = <String, String>{
    '房租': '房租',
    '水电': '水电',
    '推广': '推广',
    '包装耗材': '包装耗材',
    '检测设备': '工具',
    '工具': '工具',
    '吃饭': '吃饭',
    '加油': '出行',
    '高速费': '出行',
    '出行': '出行',
  };

  static String bucketOf(String kind) => _bucketOf[kind] ?? '其他';

  static List<OperatingGroup> of(Iterable<OperatingCost> rows) {
    final counts = <String, int>{};
    final amounts = <String, int>{};
    for (final row in rows) {
      final bucket = bucketOf(row.kind);
      counts[bucket] = (counts[bucket] ?? 0) + 1;
      amounts[bucket] = (amounts[bucket] ?? 0) + row.amountCents;
    }
    return [
      for (final label in labels)
        if ((counts[label] ?? 0) > 0)
          OperatingGroup(
            label: label,
            count: counts[label]!,
            amountCents: amounts[label]!,
          ),
    ];
  }

  static int totalCents(Iterable<OperatingCost> rows) =>
      rows.fold<int>(0, (sum, row) => sum + row.amountCents);
}
