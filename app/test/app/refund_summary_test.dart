import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/app/providers.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/enums.dart';

/// 商品级退款：只算当前状态为已退货的商品，历史退款不再单独保留。
void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();
  });

  tearDown(() async {
    await db.close();
  });

  test('退货后再上架，退款不再计入当前商品', () async {
    final now = DateTime.now();
    // 商品已经回到在库（重新上架），但退货记录还在
    await db
        .into(db.items)
        .insert(
          ItemsCompanion.insert(
            id: 'i1',
            title: '退货后上架',
            buyPriceCents: 500000,
            sellPriceCents: const Value(600000),
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev',
            status: const Value(ItemStatus.inStock),
          ),
        );
    await db
        .into(db.saleCycles)
        .insert(
          SaleCyclesCompanion.insert(
            id: 'r1',
            itemId: 'i1',
            seq: 1,
            status: const Value(CycleStatus.returned),
            refundCents: const Value(600000),
            sellPriceCents: const Value(600000),
            wasReceived: const Value(true),
            closedAt: Value(now),
            createdAt: now,
            updatedAt: now,
            deviceId: 'dev',
          ),
        );

    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        deviceIdProvider.overrideWithValue('dev'),
        deviceNameProvider.overrideWithValue('测试设备'),
      ],
    );
    addTearDown(container.dispose);

    final agg = await container.read(
      profitSummaryProvider(DashboardFilter.all).future,
    );
    expect(agg.refundTotalCents, 0);
    expect(agg.refundedProceedsCents, 0);
    expect(agg.returnCount, 0);
  });
}
