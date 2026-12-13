import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ggjb/data/db/app_database.dart';
import 'package:ggjb/domain/app_paths.dart';
import 'package:ggjb/domain/enums.dart';
import 'package:sqlite3/sqlite3.dart';

/// seam: v8 → v9 迁移。旧 returns 迁成轮次、sold/completed 补当前轮、
/// 矛盾退款修正为已到账；旧费用/售后 cycle_id 为空；备份带 v8 标记。
void main() {
  late Directory dir;
  late String dbPath;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('ggjb_v9_');
    dbPath = '${dir.path}/ggjb.sqlite';
  });

  tearDown(() async {
    if (await dir.exists()) await dir.delete(recursive: true);
  });

  Future<void> seedAndDowngradeToV8() async {
    final db = AppDatabase(NativeDatabase(File(dbPath)));
    final now = DateTime(2026, 3, 1, 12);
    final sellDate = DateTime(2026, 3, 4);

    Future<void> item(
      String id,
      String title,
      ItemStatus status,
      int buy, {
      int? sell,
    }) async {
      await db.into(db.items).insert(
        ItemsCompanion.insert(
          id: id,
          title: title,
          buyPriceCents: buy,
          sellPriceCents: Value(sell),
          sellDate: Value(sell == null ? null : sellDate),
          createdAt: now,
          updatedAt: now,
          deviceId: 'dev',
          status: Value(status),
        ),
      );
    }

    await item('stock', '在库机', ItemStatus.inStock, 100000);
    await item('sold', '卖出机', ItemStatus.sold, 200000, sell: 250000);
    await item('done', '到账机', ItemStatus.completed, 300000, sell: 360000);
    await item('ret', '退货机', ItemStatus.returned, 400000, sell: 450000);
    await item('scr', '报废机', ItemStatus.scrapped, 250000);

    await db.into(db.expenses).insert(
      ExpensesCompanion.insert(
        id: 'e1',
        itemId: 'stock',
        kind: ExpenseKind.shipping,
        side: ExpenseSide.buy,
        amountCents: 500,
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    await db.into(db.expenses).insert(
      ExpensesCompanion.insert(
        id: 'e2',
        itemId: 'ret',
        kind: ExpenseKind.sellFee,
        side: ExpenseSide.sell,
        amountCents: 1500,
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    await db.into(db.afterSales).insert(
      AfterSalesCompanion.insert(
        id: 'a1',
        itemId: 'ret',
        kind: '维修',
        amountCents: 2000,
        happenedAt: now,
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    await db.into(db.operatingCosts).insert(
      OperatingCostsCompanion.insert(
        id: 'o1',
        spentAt: now,
        kind: '房租',
        amountCents: 1000,
        createdAt: now,
        updatedAt: now,
        deviceId: 'dev',
      ),
    );
    await db.close();

    // 把库退化成 v8 的形状：删 v9 的表/列，补回 v8 的 returns。
    final raw = sqlite3.open(dbPath);
    raw.execute('DROP TABLE IF EXISTS sale_cycles');
    _dropColumnIfExists(raw, 'expenses', 'cycle_id');
    _dropColumnIfExists(raw, 'after_sales', 'cycle_id');
    raw.execute('''
      CREATE TABLE IF NOT EXISTS returns (
        id TEXT NOT NULL PRIMARY KEY,
        item_id TEXT NOT NULL,
        refund_cents INTEGER NOT NULL,
        sell_price_cents INTEGER NULL,
        was_received INTEGER NOT NULL DEFAULT 0,
        returned_at INTEGER NOT NULL,
        note TEXT NULL,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        deleted_at INTEGER NULL,
        device_id TEXT NOT NULL
      )
    ''');
    final secs = DateTime(2026, 3, 5, 12).millisecondsSinceEpoch ~/ 1000;
    raw.execute(
      'INSERT OR REPLACE INTO returns '
      '(id, item_id, refund_cents, sell_price_cents, was_received, '
      ' returned_at, note, created_at, updated_at, deleted_at, device_id) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NULL, ?)',
      ['r1', 'ret', 450000, 450000, 0, secs, '买家退货', secs, secs, 'dev'],
    );
    raw.execute('PRAGMA user_version = 8');
    raw.dispose();
  }

  test('v8 库升级后：旧退货变轮次、当前轮补齐、费用归空', () async {
    await seedAndDowngradeToV8();

    final db = AppDatabase(NativeDatabase(File(dbPath)));
    // 触发迁移
    await db.customSelect('SELECT 1').get();

    final cycles = await db.customSelect('SELECT * FROM sale_cycles').get();
    expect(cycles, hasLength(4));

    Map<String, Object?> byItem(String id) =>
        cycles.firstWhere((r) => r.data['item_id'] == id).data;

    final ret = byItem('ret');
    expect(ret['status'], 'returned');
    expect(ret['refund_cents'], 450000);
    expect(ret['sell_price_cents'], 450000);
    expect(
      ret['was_received'],
      1,
      reason: 'refund>0 说明钱到过账，旧的矛盾数据必须修正',
    );
    expect(ret['seq'], 1);
    expect(ret['note'], '买家退货');

    final sold = byItem('sold');
    expect(sold['status'], 'sold');
    expect(sold['sell_price_cents'], 250000);
    expect(sold['seq'], 1);

    final done = byItem('done');
    expect(done['status'], 'completed');
    expect(done['sell_price_cents'], 360000);

    final scr = byItem('scr');
    expect(scr['status'], 'scrapped', reason: '报废商品也要补报废轮');
    expect(scr['seq'], 1);
    expect(scr['closed_at'], isNotNull, reason: '报废日要落库，不能靠 updatedAt 猜');

    // 旧 returns 表必须移除，避免两套真相。
    final left = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type='table' AND name='returns'",
        )
        .get();
    expect(left, isEmpty);

    // 旧费用/售后全部归商品底价，金额一行不动。
    final expenseRows = await db.customSelect('SELECT * FROM expenses').get();
    expect(expenseRows, hasLength(2));
    for (final row in expenseRows) {
      expect(row.data['cycle_id'], isNull);
    }
    final afterSaleRows = await db
        .customSelect('SELECT * FROM after_sales')
        .get();
    expect(afterSaleRows.single.data['cycle_id'], isNull);
    expect(afterSaleRows.single.data['amount_cents'], 2000);

    // 商品与运营成本原样。
    expect(await db.select(db.items).get(), hasLength(5));
    expect((await db.select(db.operatingCosts).get()).single.amountCents, 1000);

    // 版本已推进。
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.data.values.first, 11);

    await db.close();
  });

  test('v11 库不再自备份', () async {
    final db = AppDatabase(NativeDatabase(File(dbPath)));
    await db.customSelect('SELECT 1').get();
    await db.close();

    final backup = await AppPaths.backupBeforeUpgrade(sourcePath: dbPath);
    expect(backup, isNull, reason: 'USER_VERSION=11 的库不该再备份成 .bak-v10-*');
    expect(await File('$dbPath.v11-backup').exists(), isFalse);
  });

  test('升级前备份只做一次，文件名带 v8 标记', () async {
    await seedAndDowngradeToV8();

    final backup = await AppPaths.backupBeforeUpgrade(sourcePath: dbPath);
    expect(backup, isNotNull);
    expect(await backup!.exists(), isTrue);
    expect(backup.path, contains('.bak-v8-'));
    expect(await File('$dbPath.v11-backup').exists(), isTrue);

    // 第二次调用：已有标记，不重复备份
    final second = await AppPaths.backupBeforeUpgrade(sourcePath: dbPath);
    expect(second, isNull);
  });
}

void _dropColumnIfExists(Database raw, String table, String column) {
  final cols = raw.select('PRAGMA table_info($table)');
  if (cols.any((row) => row['name'] == column)) {
    raw.execute('ALTER TABLE $table DROP COLUMN $column');
  }
}
