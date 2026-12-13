import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/dict_seeds.dart';
import '../../domain/enums.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// 全库唯一数据库入口。
///
/// 纪律：
/// - 整个 App 只持有一个 [AppDatabase] 实例（由 Riverpod 提供）。
/// - 写入一律走 [transaction]，SQLite 单写者模型下并发写会 SQLITE_BUSY。
/// - 任何金额字段都是「分」，不要在 DAO 层做除法。
@DriftDatabase(
  tables: [
    Items,
    Expenses,
    Attachments,
    SyncStates,
    LocalDevices,
    DictEntries,
    OperatingCosts,
    AfterSales,
    SaleCycles,
    Inspections,
    Staff,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'ggjb'));

  /// 版本历史：
  /// - v1 首版
  /// - v2 新增 `dict_entries` 字典表；`items` 增加 `storage` / `color`
  /// - v3 `sync_states` 增加配对凭证/地址/水位/自动同步四列；
  ///   `local_devices` 增加 `theme_mode`
  /// - v4 `items` 增加 `battery_health`（电池健康）、`list_price_cents`
  ///   （置换挂牌价）、`trade_in_cents`（旧机抵扣）；补 `buy_date` /
  ///   `sell_date` 索引供日期筛选与按月统计
  /// - v5 新增 `operating_costs`（摊不到单件的运营成本）；字典增加
  ///   `operating` 类别，并把「采货侠」「拍机堂」补进买入来源最前
  /// - v6 `items` 增加 `warranty_status`（无保修/在保/已过保，默认
  ///   `none`）、`warranty_start`、`warranty_end`；只在「在保」时写日期
  /// - v7 `items` 增加 `serial`（序列号文本）与 `merchant_warranty_start` /
  ///   `merchant_warranty_end`（**商家保修**起止）。v6 那三列的语义是
  ///   **厂家保修**，两套信息互不覆盖
  /// - v8 新增 `returns`（退货退款留痕）与 `after_sales`（售后成本）两张表；
  ///   只加表、不改已有列。迁移前会把库备份成 `.bak-v7-<时间戳>`
  /// - v9 新增 `sale_cycles`（成交轮次）；`expenses` / `after_sales` 增加
  ///   `cycle_id`；`returns` 迁入轮次后删除。迁移前备份 `.bak-v8-<时间戳>`
  /// - v10 商品级退货退款：`items` 增加 `refund_cents` / `refund_received` /
  ///   `returned_at` / `return_note`；退款从最新 `returned` 轮搬回商品。
  ///   `sale_cycles` 保留但不再读写。迁移前备份 `.bak-v9-<时间戳>`
  /// - v11 入库：`items` 增加 `stock_bucket`（默认 normal）、`intake_stage`
  ///   （默认 stocked）与两轮签名四列；`attachments` 增加 `step_key` / `stage`；
  ///   新增 `inspections`（带 stage）与 `staff`（人员 + 密码散列）。
  ///   迁移前备份 `.bak-v10-<时间戳>`
  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _createIndexes();
          await _seedDicts();
          await _seedStaff();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.createTable(dictEntries);
            await m.addColumn(items, items.storage);
            await m.addColumn(items, items.color);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_dict_kind ON dict_entries(kind)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_dict_parent ON dict_entries(parent_id)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_dict_updated_at ON dict_entries(updated_at)',
            );
            await _seedDicts();
          }
          if (from < 3) {
            await m.addColumn(syncStates, syncStates.peerToken);
            await m.addColumn(syncStates, syncStates.peerHost);
            await m.addColumn(syncStates, syncStates.peerPort);
            await m.addColumn(syncStates, syncStates.lastSyncAt);
            await m.addColumn(syncStates, syncStates.autoSync);
            await m.addColumn(localDevices, localDevices.themeMode);
          }
          if (from < 4) {
            // 三列全部 nullable，旧行升级后是 NULL = 「没填」，
            // 不需要也不应该做任何猜测性回填。
            await m.addColumn(items, items.batteryHealth);
            await m.addColumn(items, items.listPriceCents);
            await m.addColumn(items, items.tradeInCents);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_items_buy_date ON items(buy_date)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_items_sell_date ON items(sell_date)',
            );
          }
          if (from < 5) {
            await m.createTable(operatingCosts);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_operating_spent_at ON operating_costs(spent_at)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_operating_updated_at ON operating_costs(updated_at)',
            );
            // 不重跑 _seedDicts：那会把用户自己排过的顺序按常量顺序重写
            // （insertOrIgnore 不更新已有行，但新项会按常量序号插进来，混在一起就乱了）。
            // 这里只补「新版本才有的项」。
            await _seedV5Extras();
          }
          if (from < 6) {
            // 保修三列。warranty_status 带默认 'none'，SQLite 只改表结构、
            // 不重写旧行，旧机器读出来就是「无保修」；两个日期为 NULL = 没填。
            // 顺序必须与 tables.dart 声明顺序一致（列序参与同步兼容性校验）。
            //
            // 逐列判存再加：drift 只在迁移跑完之后才写 user_version，中途被杀
            // （断电、强退）会留下「列已加、版本号还是 5」的库，下次启动重跑
            // 同一段就会报 duplicate column name，用户看到的是打不开。判存一下
            // 让重跑变成幂等操作，顺序也自然保持（已存在的列本来就在末尾）。
            await _addColumnIfMissing(m, items, items.warrantyStatus);
            await _addColumnIfMissing(m, items, items.warrantyStart);
            await _addColumnIfMissing(m, items, items.warrantyEnd);
          }
          if (from < 8) {
            // v8 的 returns 不再建：v7 库里没有退货数据，v9 直接建轮次表。
            // after_sales 仍然要建，它是 v8 引入、v9 保留的表。
            await m.createTable(afterSales);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_after_sales_item_id ON after_sales(item_id)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_after_sales_updated_at ON after_sales(updated_at)',
            );
          }
          if (from < 7) {
            // 序列号 + 商家保修。三列全 nullable，旧行升级后是 NULL = 没填；
            // 升级前已经卖出去的机器没人记过商家保修，不做任何猜测性回填
            // （补填入口在详情页，见 change merchant-warranty-card 的 D11）。
            // 顺序必须与 tables.dart 声明顺序一致（列序参与同步兼容性校验）。
            await _addColumnIfMissing(m, items, items.serial);
            await _addColumnIfMissing(m, items, items.merchantWarrantyStart);
            await _addColumnIfMissing(m, items, items.merchantWarrantyEnd);
          }
          if (from < 9) {
            // 轮次表 + 费用/售后的轮次归属。先建表/加列，再搬旧退货，
            // 最后才能删 returns —— 中途失败时 user_version 不会推进，
            // 重跑时 INSERT OR IGNORE + 判存保证幂等。
            await m.createTable(saleCycles);
            await _addColumnIfMissing(m, expenses, expenses.cycleId);
            await _addColumnIfMissing(m, afterSales, afterSales.cycleId);
            await _migrateReturnsToCycles();
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_cycles_item_seq '
              'ON sale_cycles(item_id, seq)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_cycles_status '
              'ON sale_cycles(status)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_cycles_closed_at '
              'ON sale_cycles(closed_at)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_cycles_updated_at '
              'ON sale_cycles(updated_at)',
            );
          }
          if (from < 10) {
            // 商品级退货退款：退款从最新 returned 轮搬回 items。
            // sale_cycles 保留但不再读写（轮次模型退役）。
            await _addColumnIfMissing(m, items, items.refundCents);
            await _addColumnIfMissing(m, items, items.refundReceived);
            await _addColumnIfMissing(m, items, items.returnedAt);
            await _addColumnIfMissing(m, items, items.returnNote);
            await _migrateLatestReturnToItem();
          }
          if (from < 11) {
            // 入库：六列 + 附件两列 + 两张新表 + 内置三人。
            // 顺序必须与 tables.dart 声明顺序一致（列序参与同步兼容性校验）。
            await _addColumnIfMissing(m, items, items.stockBucket);
            await _addColumnIfMissing(m, items, items.intakeStage);
            await _addColumnIfMissing(m, items, items.firstReviewer);
            await _addColumnIfMissing(m, items, items.firstReviewedAt);
            await _addColumnIfMissing(m, items, items.secondReviewer);
            await _addColumnIfMissing(m, items, items.secondReviewedAt);

            await _addColumnIfMissing(m, attachments, attachments.stepKey);
            await _addColumnIfMissing(m, attachments, attachments.stage);

            await _createTableIfMissing(m, inspections);
            await _createTableIfMissing(m, staff);

            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_inspections_item_stage '
              'ON inspections(item_id, step_key, stage)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_inspections_updated_at '
              'ON inspections(updated_at)',
            );
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_staff_updated_at '
              'ON staff(updated_at)',
            );

            // 老数据全部是「已入库 + 正常库」；人员只补名字，不猜任何密码。
            await _seedStaff();
          }
        },
        beforeOpen: (details) async {
          // SQLite 默认不校验外键，必须每个连接显式打开。
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// 加列但允许该列已存在。
  ///
  /// 用于迁移段落重跑时的幂等：SQLite 不支持 `ADD COLUMN IF NOT EXISTS`，
  /// 而 drift 只在整段迁移成功后才推进 user_version，所以中断后重跑会撞
  /// `duplicate column name`——这会让升级失败、App 打不开库。
  Future<void> _addColumnIfMissing(
    Migrator m,
    TableInfo table,
    GeneratedColumn column,
  ) async {
    final existsTable = await customSelect(
      "SELECT name FROM sqlite_master WHERE type='table' AND name = ?",
      variables: [Variable(table.actualTableName)],
    ).get();
    if (existsTable.isEmpty) return;

    final info = await customSelect(
      'PRAGMA table_info(${table.actualTableName})',
    ).get();
    final exists = info.any((row) => row.data['name'] == column.name);
    if (!exists) {
      await m.addColumn(table, column);
    }
  }

  /// 建表但允许已存在。
  ///
  /// 与 [_addColumnIfMissing] 同理：迁移中途被杀（断电、强退）时 drift 不会推进
  /// user_version，下次启动会重跑同一段。重跑时再 `CREATE TABLE` 会报 already exists，
  /// 用户看到的就是「升级失败、打不开库」。
  Future<void> _createTableIfMissing(Migrator m, TableInfo table) async {
    final exists = await customSelect(
      "SELECT name FROM sqlite_master WHERE type='table' AND name = ?",
      variables: [Variable(table.actualTableName)],
    ).get();
    if (exists.isEmpty) {
      await m.createTable(table);
    }
  }

  /// v9 的最新 `returned` 轮 → v10 的商品级退款字段。
  ///
  /// 只搬「当前是已退货」的商品；历史轮的退款用户已明确不再单独保留。
  Future<void> _migrateLatestReturnToItem() async {
    final hasCycles = await customSelect(
      "SELECT name FROM sqlite_master WHERE type='table' AND name='sale_cycles'",
    ).get();
    if (hasCycles.isEmpty) return;
    await customStatement('''
      UPDATE items SET
        refund_cents = COALESCE((SELECT c.refund_cents FROM sale_cycles c
          WHERE c.item_id = items.id AND c.status = 'returned'
            AND c.deleted_at IS NULL ORDER BY c.seq DESC LIMIT 1),
          refund_cents),
        refund_received = COALESCE((SELECT c.was_received FROM sale_cycles c
          WHERE c.item_id = items.id AND c.status = 'returned'
            AND c.deleted_at IS NULL ORDER BY c.seq DESC LIMIT 1),
          refund_received),
        returned_at = COALESCE((SELECT c.closed_at FROM sale_cycles c
          WHERE c.item_id = items.id AND c.status = 'returned'
            AND c.deleted_at IS NULL ORDER BY c.seq DESC LIMIT 1),
          returned_at),
        return_note = COALESCE((SELECT c.note FROM sale_cycles c
          WHERE c.item_id = items.id AND c.status = 'returned'
            AND c.deleted_at IS NULL ORDER BY c.seq DESC LIMIT 1),
          return_note)
      WHERE status = 'returned'
    ''');
  }

  /// v8 的 `returns` 搬进 v9 的 `sale_cycles`，并给现存 sold/completed
  /// 商品补一条当前轮。
  ///
  /// 幂等：mid-迁移 中断后 user_version 不推进，重跑会再执行一次。
  /// 旧退货用原 id（INSERT OR IGNORE），当前轮用 `mig|cycle|<item>|<seq>`，
  /// 并用「同状态是否已有」判断，避免退过货又卖出的商品漏补。
  Future<void> _migrateReturnsToCycles() async {
    final hasReturns = await customSelect(
      "SELECT name FROM sqlite_master WHERE type='table' AND name='returns'",
    ).get();

    if (hasReturns.isNotEmpty) {
      final rows = await customSelect(
        'SELECT * FROM returns ORDER BY item_id, returned_at, id',
      ).get();
      final seqByItem = <String, int>{};
      for (final row in rows) {
        final d = row.data;
        final itemId = d['item_id'] as String;
        final seq = (seqByItem[itemId] ?? 0) + 1;
        seqByItem[itemId] = seq;

        final refund = (d['refund_cents'] as int?) ?? 0;
        // 有退款就说明钱到过账。旧界面允许「未到账 + 退款 > 0」这种矛盾
        // 组合，迁移时按事实修正为已到账，而不是把退款金额静默丢掉。
        final received = (d['was_received'] as int? ?? 0) == 1 || refund > 0;
        await customStatement(
          'INSERT OR IGNORE INTO sale_cycles '
          '(id, item_id, seq, status, sell_price_cents, sell_date, '
          ' refund_cents, was_received, closed_at, note, created_at, '
          ' updated_at, deleted_at, device_id) '
          'VALUES (?, ?, ?, ?, ?, NULL, ?, ?, ?, ?, ?, ?, ?, ?)',
          [
            d['id'],
            itemId,
            seq,
            'returned',
            d['sell_price_cents'],
            refund,
            received ? 1 : 0,
            d['returned_at'],
            d['note'],
            d['created_at'],
            d['updated_at'],
            d['deleted_at'],
            d['device_id'],
          ],
        );
      }
    }

    final items = await customSelect(
      "SELECT * FROM items WHERE status IN ('sold', 'completed')",
    ).get();
    for (final row in items) {
      final d = row.data;
      final itemId = d['id'] as String;
      final status = d['status'] as String;
      final exists = await customSelect(
        'SELECT 1 FROM sale_cycles WHERE item_id = ? AND status = ?',
        variables: [Variable(itemId), Variable(status)],
      ).get();
      if (exists.isNotEmpty) continue;

      final countRow = await customSelect(
        'SELECT COUNT(*) AS c FROM sale_cycles WHERE item_id = ?',
        variables: [Variable(itemId)],
      ).getSingle();
      final seq = ((countRow.data['c'] as int?) ?? 0) + 1;
      await customStatement(
        'INSERT OR IGNORE INTO sale_cycles '
        '(id, item_id, seq, status, sell_price_cents, sell_date, '
        ' refund_cents, was_received, closed_at, note, created_at, '
        ' updated_at, deleted_at, device_id) '
        'VALUES (?, ?, ?, ?, ?, ?, 0, 0, ?, NULL, ?, ?, ?, ?)',
        [
          'mig|cycle|$itemId|$seq',
          itemId,
          seq,
          status,
          d['sell_price_cents'],
          d['sell_date'],
          status == 'completed' ? d['sell_date'] : null,
          d['created_at'],
          d['updated_at'],
          d['deleted_at'],
          d['device_id'],
        ],
      );
    }

    // 报废商品也要补一条 scrapped 轮：否则看板只能拿 updated_at 猜报废日，
    // 用户改个备注就会把亏损挪到别的月份。
    final scrapped = await customSelect(
      "SELECT * FROM items WHERE status = 'scrapped'",
    ).get();
    for (final row in scrapped) {
      final d = row.data;
      final itemId = d['id'] as String;
      final exists = await customSelect(
        'SELECT 1 FROM sale_cycles WHERE item_id = ? AND status = ?',
        variables: [Variable(itemId), Variable('scrapped')],
      ).get();
      if (exists.isNotEmpty) continue;

      final countRow = await customSelect(
        'SELECT COUNT(*) AS c FROM sale_cycles WHERE item_id = ?',
        variables: [Variable(itemId)],
      ).getSingle();
      final seq = ((countRow.data['c'] as int?) ?? 0) + 1;
      await customStatement(
        'INSERT OR IGNORE INTO sale_cycles '
        '(id, item_id, seq, status, sell_price_cents, sell_date, '
        ' refund_cents, was_received, closed_at, note, created_at, '
        ' updated_at, deleted_at, device_id) '
        'VALUES (?, ?, ?, ?, NULL, NULL, 0, 0, ?, NULL, ?, ?, ?, ?)',
        [
          'mig|cycle|$itemId|$seq',
          itemId,
          seq,
          'scrapped',
          d['updated_at'],
          d['created_at'],
          d['updated_at'],
          d['deleted_at'],
          d['device_id'],
        ],
      );
    }

    await customStatement('DROP TABLE IF EXISTS returns');
  }

  Future<void> _createIndexes() async {
    // 同步按 updated_at 增量拉取，必须有索引。
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_items_updated_at ON items(updated_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_items_status ON items(status)',
    );
    // 日期筛选与按月销量都按这两列走区间扫描。
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_items_buy_date ON items(buy_date)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_items_sell_date ON items(sell_date)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_expenses_item_id ON expenses(item_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_expenses_updated_at ON expenses(updated_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_attachments_item_id ON attachments(item_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_attachments_updated_at ON attachments(updated_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_dict_kind ON dict_entries(kind)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_dict_parent ON dict_entries(parent_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_dict_updated_at ON dict_entries(updated_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_cycles_item_seq '
      'ON sale_cycles(item_id, seq)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_cycles_status ON sale_cycles(status)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_cycles_closed_at '
      'ON sale_cycles(closed_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_cycles_updated_at '
      'ON sale_cycles(updated_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_after_sales_item_id '
      'ON after_sales(item_id)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_after_sales_updated_at '
      'ON after_sales(updated_at)',
    );
    // 运营成本按日期筛（看板）与按 updated_at 增量同步。
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_operating_spent_at ON operating_costs(spent_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_operating_updated_at ON operating_costs(updated_at)',
    );
    // 验机：详情页按商品取两轮结论，同步按 updated_at 增量拉。
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_inspections_item_stage '
      'ON inspections(item_id, step_key, stage)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_inspections_updated_at '
      'ON inspections(updated_at)',
    );
    // 人员也参与同步。
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_staff_updated_at ON staff(updated_at)',
    );
  }

  /// 内置三人的灌入（新建库与 v11 迁移共用）。
  ///
  /// 只补名字、不带密码：密码必须由本人在设置页设置，任何默认值都等于送一个后门。
  /// 用确定性 id（`staff|明`）保证两端各自 seed 出来的是同一行，同步时不会翻倍。
  Future<void> _seedStaff() async {
    final now = DateTime.now();
    final rows = <StaffCompanion>[
      for (final (index, name) in const ['明', '慈', '浩'].indexed)
        StaffCompanion.insert(
          id: 'staff|$name',
          name: name,
          builtIn: const Value(1),
          // 序号写进创建时间：列表按「内置在前、创建顺序」排，
          // 否则中文按码点排会变成 慈 / 明 / 浩，与产品约定的顺序不一致。
          createdAt: now.add(Duration(seconds: index)),
          updatedAt: now.add(Duration(seconds: index)),
          deviceId: 'seed',
        ),
    ];
    await batch(
      (b) => b.insertAll(staff, rows, mode: InsertMode.insertOrIgnore),
    );
  }

  /// v5 增量补种：老库升级时只补「这一版才有的字典项」。
  ///
  /// 采货侠/拍机堂用负数排序号，直接排到来源列表最前，
  /// 又不会把用户已经调好的其他顺序整体推后。
  Future<void> _seedV5Extras() async {
    final now = DateTime.now();
    final rows = <DictEntriesCompanion>[];

    DictEntriesCompanion row({
      required String id,
      required String kind,
      required String label,
      required int sortOrder,
    }) {
      return DictEntriesCompanion.insert(
        id: id,
        kind: kind,
        label: label,
        sortOrder: Value(sortOrder),
        builtIn: const Value(1),
        createdAt: now,
        updatedAt: now,
        deviceId: 'seed',
      );
    }

    var index = 0;
    for (final label in DictSeeds.operating) {
      rows.add(
        row(
          id: 'seed|${DictSeeds.kindOperating}|$label',
          kind: DictSeeds.kindOperating,
          label: label,
          sortOrder: index++,
        ),
      );
    }

    var sourceRank = -2;
    for (final label in const ['采货侠', '拍机堂']) {
      rows.add(
        row(
          id: 'seed|${DictSeeds.kindSource}|$label',
          kind: DictSeeds.kindSource,
          label: label,
          sortOrder: sourceRank++,
        ),
      );
    }

    await batch(
      (b) => b.insertAll(
        dictEntries,
        rows,
        mode: InsertMode.insertOrIgnore,
      ),
    );
  }

  /// 内置字典灌入。
  ///
  /// id 用确定性字符串（`seed|brand|Apple`、`seed|model|Apple|iPhone 13`），
  /// 保证两台设备各自 seed 出来的行 id 相同 —— 同步合并时命中同一行，
  /// 不会把 15 个品牌变成 30 个。用 `insertOrIgnore` 保护重复执行。
  Future<void> _seedDicts() async {
    final now = DateTime.now();
    final rows = <DictEntriesCompanion>[];

    DictEntriesCompanion row({
      required String id,
      required String kind,
      required String label,
      String? parentId,
      required int sortOrder,
    }) {
      return DictEntriesCompanion.insert(
        id: id,
        kind: kind,
        label: label,
        parentId: Value(parentId),
        sortOrder: Value(sortOrder),
        builtIn: const Value(1),
        createdAt: now,
        updatedAt: now,
        deviceId: 'seed',
      );
    }

    // 品牌 + 机型
    var brandIndex = 0;
    for (final entry in DictSeeds.brandModels.entries) {
      final brandId = 'seed|brand|${entry.key}';
      rows.add(
        row(
          id: brandId,
          kind: DictSeeds.kindBrand,
          label: entry.key,
          sortOrder: brandIndex,
        ),
      );
      var modelIndex = 0;
      for (final model in entry.value) {
        rows.add(
          row(
            id: 'seed|model|${entry.key}|$model',
            kind: DictSeeds.kindModel,
            label: model,
            parentId: brandId,
            sortOrder: modelIndex,
          ),
        );
        modelIndex++;
      }
      brandIndex++;
    }

    // 无层级的 6 类：内存规格 / 颜色 / 分类 / 买入来源 / 卖出渠道 / 成色。
    // 统一遍历 DictSeeds.flatKinds，加新类别不用动这里。
    for (final group in DictSeeds.flatKinds) {
      var index = 0;
      for (final label in group.items) {
        rows.add(
          row(
            id: 'seed|${group.kind}|$label',
            kind: group.kind,
            label: label,
            sortOrder: index,
          ),
        );
        index++;
      }
    }

    await batch((b) {
      b.insertAll(dictEntries, rows, mode: InsertMode.insertOrIgnore);
    });
  }

  /// 整库快照（导出用）。SQLite 官方推荐方式，比复制文件安全。
  Future<void> vacuumInto(String absolutePath) async {
    await customStatement('VACUUM INTO ?', [absolutePath]);
  }

  /// 当前库文件路径。drift_flutter 的默认路径是内部实现细节，
  /// 唯一可靠的取法是问 SQLite 自己。
  Future<String?> currentFilePath() async {
    final rows = await customSelect('PRAGMA database_list').get();
    for (final row in rows) {
      if (row.data['name'] == 'main') {
        final file = row.data['file'];
        if (file is String && file.isNotEmpty) return file;
      }
    }
    return null;
  }
}
