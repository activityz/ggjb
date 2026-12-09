import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/operating_groups.dart';

OperatingCost _row(String kind, int cents, {String id = 'x'}) => OperatingCost(
  id: id,
  spentAt: DateTime(2026, 12, 1),
  kind: kind,
  amountCents: cents,
  note: null,
  createdAt: DateTime(2026, 12, 1),
  updatedAt: DateTime(2026, 12, 1),
  deletedAt: null,
  deviceId: 'dev',
);

void main() {
  test('运营成本按细项归组，未知细项落入其他', () {
    final groups = OperatingGroups.of([
      _row('房租', 100000, id: '1'),
      _row('水电', 20000, id: '2'),
      _row('推广', 30000, id: '3'),
      _row('检测设备', 40000, id: '4'),
      _row('加油', 12000, id: '5'),
      _row('高速费', 8000, id: '6'),
      _row('吃饭', 60000, id: '7'),
      _row('包装耗材', 5000, id: '8'),
      _row('软件订阅', 9900, id: '9'),
      _row('某个新细项', 1000, id: '10'),
    ]);

    final byLabel = {
      for (final g in groups) g.label: g,
    };

    expect(byLabel['房租']!.amountCents, 100000);
    expect(byLabel['水电']!.amountCents, 20000);
    expect(byLabel['推广']!.amountCents, 30000);
    expect(byLabel['工具']!.amountCents, 40000);
    expect(byLabel['出行']!.amountCents, 20000);
    expect(byLabel['吃饭']!.amountCents, 60000);
    expect(byLabel['包装耗材']!.amountCents, 5000);
    // 软件订阅 + 未知细项都归「其他」
    expect(byLabel['其他']!.amountCents, 10900);
    expect(byLabel['其他']!.count, 2);
  });

  test('分组小计之和等于合计', () {
    final rows = [
      _row('房租', 100000, id: '1'),
      _row('推广', 30000, id: '2'),
      _row('吃饭', 60000, id: '3'),
      _row('未知', 700, id: '4'),
    ];
    final groups = OperatingGroups.of(rows);
    final total = groups.fold<int>(0, (sum, g) => sum + g.amountCents);
    expect(total, 190700);
    expect(OperatingGroups.totalCents(rows), 190700);
  });

  test('空列表得到空分组', () {
    expect(OperatingGroups.of(const []), isEmpty);
  });
}
