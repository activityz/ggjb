import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dao/attachment_dao.dart';
import '../data/dao/dict_dao.dart';
import '../data/dao/item_dao.dart';
import '../data/dao/inspection_dao.dart';
import '../data/dao/operating_dao.dart';
import '../data/dao/stat_dao.dart';
import '../data/dao/staff_dao.dart';
import '../sync/sync_controller.dart';
import '../data/db/app_database.dart';
import '../data/repo/item_repository.dart';
import '../domain/date_period.dart';
import '../domain/enums.dart';
import '../domain/profit.dart';
import '../features/item_detail/image_saver.dart';

/// 数据库实例。在 `main()` 里 override 成真实实例。
///
/// 全 App 只应存在一个 [AppDatabase]；SQLite 单写者模型下开两个连接
/// 会直接撞 SQLITE_BUSY。
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider 必须在 main() 中 override'),
);

/// 本机 id，用于同步冲突决胜。
final deviceIdProvider = Provider<String>(
  (ref) => throw UnimplementedError('deviceIdProvider 必须在 main() 中 override'),
);

final deviceNameProvider = Provider<String>(
  (ref) => throw UnimplementedError('deviceNameProvider 必须在 main() 中 override'),
);

/// 是否提供摄像头扫码入口。
///
/// `mobile_scanner` 的插件平台只有 android / ios / macos / web，**没有
/// Windows**。桌面端不展示入口，避免出现「按钮在但点了没反应」的假入口。
///
/// 用 provider 而不是在 widget 里直接判平台：widget 测试跑在桌面宿主上，
/// 写死平台会让「Android 上应有按钮」这条规格没法测；这里可以 override。
final scanAvailableProvider = Provider<bool>(
  (ref) => !kIsWeb && defaultTargetPlatform == TargetPlatform.android,
);

/// 本机设备行。设备名可改，所以走 DB 流让 UI 跟着变。
final localDeviceProvider = StreamProvider<LocalDevice>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.localDevices).watchSingle();
});

final itemDaoProvider = Provider<ItemDao>(
  (ref) => ItemDao(ref.watch(databaseProvider)),
);

final attachmentDaoProvider = Provider<AttachmentDao>(
  (ref) => AttachmentDao(ref.watch(databaseProvider)),
);

final inspectionDaoProvider = Provider<InspectionDao>(
  (ref) => InspectionDao(ref.watch(databaseProvider)),
);

final staffDaoProvider = Provider<StaffDao>(
  (ref) => StaffDao(ref.watch(databaseProvider)),
);

/// 人员列表（验机签名候选、人员管理页共用）。
final staffListProvider = StreamProvider<List<StaffData>>(
  (ref) => ref.watch(staffDaoProvider).watchAll(),
);

/// 一件商品两轮的验机结论。二审页只用自己那一轮，详情页两轮都要。
final itemInspectionsProvider = FutureProvider.family<
    Map<InspectionStage, Map<String, InspectionResult>>, String>((ref, id) async {
  ref.watch(syncTickProvider);
  final dao = ref.watch(inspectionDaoProvider);
  return {
    InspectionStage.first: await dao.resultsOf(id, InspectionStage.first),
    InspectionStage.second: await dao.resultsOf(id, InspectionStage.second),
  };
});

/// 一件商品两轮各自的附件元数据。
final itemInspectionAttachmentsProvider = FutureProvider.family<
    Map<InspectionStage, List<Attachment>>, String>((ref, id) async {
  ref.watch(syncTickProvider);
  final dao = ref.watch(inspectionDaoProvider);
  return {
    InspectionStage.first: await dao.attachmentsOf(id, InspectionStage.first),
    InspectionStage.second: await dao.attachmentsOf(id, InspectionStage.second),
  };
});

final itemRepositoryProvider = Provider<ItemRepository>(
  (ref) => ItemRepository(
    db: ref.watch(databaseProvider),
    itemDao: ref.watch(itemDaoProvider),
    attachmentDao: ref.watch(attachmentDaoProvider),
    deviceId: ref.watch(deviceIdProvider),
  ),
);

/// 列表筛选条件。必须实现 == / hashCode，否则 family 无法命中缓存，
/// 每次重建都会重新订阅数据库。
class ItemFilter {
  const ItemFilter({
    this.status,
    this.statuses,
    this.stage,
    this.keyword = '',
    this.dateField,
    this.range = DateRange.all,
    this.onlyLoss = false,
  });

  final ItemStatus? status;

  /// 跨状态的一组筛选。看板上「已卖出 / 待收 / 未卖」点进来就是这里：
  /// 已卖出 = sold + completed，未卖 = inStock + listed。
  ///
  /// null 或空集 = 不按状态筛；和 [status] 同时给时以这里为准。
  final Set<ItemStatus>? statuses;

  /// 入库阶段筛选（待一审 / 待二审 / 已入库）。null = 不按阶段筛。
  ///
  /// 它和商品状态是两个维度：待二审的商品状态仍是「在库」，
  /// 二审人要找「轮到我处理的机器」只能靠这条。
  final IntakeStage? stage;

  final String keyword;

  /// 日期筛选按哪一列。null = 不按日期筛。
  final DateField? dateField;

  /// 日期区间。两端都可能为空（只填一头也算筛）。
  final DateRange range;

  /// 只看亏钱的单（单笔利润 < 0）。
  ///
  /// 由看板「了结亏损」下钻带入；列表页的筛选弹窗里没有这一项——
  /// 它是派生条件（要跨商品与费用算利润），不是日常会主动切的状态维度。
  final bool onlyLoss;

  /// 是否真的在按日期筛。UI 上用来显示「清除」按钮。
  bool get hasDateFilter => dateField != null && !range.isEmpty;

  /// 是否在按状态筛（单状态或一组）。空态文案用它判断「是不是筛空了」。
  bool get hasStatusFilter => status != null || statuses?.isNotEmpty == true;

  bool get hasStageFilter => stage != null;

  ItemFilter copyWith({
    ItemStatus? status,
    Set<ItemStatus>? statuses,
    IntakeStage? stage,
    String? keyword,
    bool clearStatus = false,
    bool clearStatuses = false,
    bool clearStage = false,
    DateField? dateField,
    DateRange? range,
    bool clearDate = false,
    bool? onlyLoss,
  }) => ItemFilter(
    status: clearStatus ? null : (status ?? this.status),
    statuses: clearStatuses ? null : (statuses ?? this.statuses),
    stage: clearStage ? null : (stage ?? this.stage),
    keyword: keyword ?? this.keyword,
    dateField: clearDate ? null : (dateField ?? this.dateField),
    range: clearDate ? DateRange.all : (range ?? this.range),
    onlyLoss: onlyLoss ?? this.onlyLoss,
  );

  @override
  bool operator ==(Object other) =>
      other is ItemFilter &&
      other.status == status &&
      other.stage == stage &&
      other.keyword == keyword &&
      other.dateField == dateField &&
      other.range == range &&
      other.onlyLoss == onlyLoss &&
      _sameStatuses(other.statuses, statuses);

  @override
  int get hashCode => Object.hash(
    status,
    stage,
    keyword,
    dateField,
    range,
    _statusesHash(statuses),
    onlyLoss,
  );
}

/// Set 的 == 走引用比较，family 会因此每次都重新订阅数据库。
/// 这里按内容比较 + 按枚举声明顺序算哈希，让 {sold, completed} 命中缓存。
bool _sameStatuses(Set<ItemStatus>? a, Set<ItemStatus>? b) {
  final leftEmpty = a == null || a.isEmpty;
  final rightEmpty = b == null || b.isEmpty;
  if (leftEmpty || rightEmpty) return leftEmpty == rightEmpty;
  if (a.length != b.length) return false;
  return a.containsAll(b);
}

int _statusesHash(Set<ItemStatus>? statuses) {
  if (statuses == null || statuses.isEmpty) return 0;
  return Object.hashAll(ItemStatus.values.where(statuses.contains));
}

/// 列表数据流。
final itemListProvider = StreamProvider.family<List<ItemListRow>, ItemFilter>((
  ref,
  filter,
) {
  final stream = ref
      .watch(itemRepositoryProvider)
      .watchList(
        status: filter.status,
        statuses: filter.statuses,
        stage: filter.stage,
        keyword: filter.keyword,
        dateField: filter.dateField,
        range: filter.range,
      );
  if (!filter.onlyLoss) return stream;

  // 亏损判据要跨商品表与费用表算单笔利润，SQL 里另写一套迟早会和
  // ProfitLine 漂移，所以在这里按同一份口径过滤。
  return stream.map(
    (rows) =>
        rows.where((row) => row.hasLoss).toList(growable: false),
  );
});

/// 看板的筛选条件：只看时间段。
///
/// 分类筛选已移除：看板是「一眼看到赚了多少」，不该先让人选分类。
/// 「按分类」区块仍然存在，那是展示维度，不是筛选。
///
/// 默认 `DateField.sell` + 空区间 = 「全部时间」，也就是没筛。
/// 之所以默认按**卖出日期**：看板讲的是「这段时间卖掉的货赚了多少」，
/// 和「每月卖出」图表同口径；换成买入日期就是另一种问题了。
class DashboardFilter {
  const DashboardFilter({
    this.dateField = DateField.sell,
    this.range = DateRange.all,
  });

  /// 不筛。
  static const DashboardFilter all = DashboardFilter();

  final DateField dateField;
  final DateRange range;

  bool get isAll => range.isEmpty;

  DashboardFilter copyWith({DateField? dateField, DateRange? range}) =>
      DashboardFilter(
        dateField: dateField ?? this.dateField,
        range: range ?? this.range,
      );

  @override
  bool operator ==(Object other) =>
      other is DashboardFilter &&
      other.dateField == dateField &&
      other.range == range;

  @override
  int get hashCode => Object.hash(dateField, range);
}

/// 看板汇总。带参数 = 只算筛选范围内的单子。
///
/// 顺带把同区间的运营成本查出来挂到 aggregate 上：总利润要减掉它（用户口径 A），
/// 但扣减发生在展示层（`netAfterOperatingCents`），不改 [ProfitSummary] 里
/// 「卖货挣了多少」那个数 —— 列表页和 Excel 导出的口径不能跟着变。
final profitSummaryProvider =
    FutureProvider.family<ProfitAggregate, DashboardFilter>((
      ref,
      filter,
    ) async {
      ref.watch(syncTickProvider);
      final agg = await ref
          .watch(itemRepositoryProvider)
          .aggregate(
            dateField: filter.range.isEmpty ? null : filter.dateField,
            range: filter.range,
          );
      final operating = await ref
          .watch(operatingDaoProvider)
          .watchTotalCents(
            from: filter.range.startInclusive,
            to: filter.range.endExclusive,
          )
          .first;

      // 售后卡与 AfterSalesPage 必须同口径：按售后记录的发生日期筛，
      // 而不是按轮次行（asset 行不受区间限制，会串月）。
      final db = ref.watch(databaseProvider);
      final afterQuery = db.select(db.afterSales)
        ..where((t) => t.deletedAt.isNull());
      final from = filter.range.startInclusive;
      final to = filter.range.endExclusive;
      if (from != null) {
        afterQuery.where((t) => t.happenedAt.isBiggerOrEqualValue(from));
      }
      if (to != null) {
        afterQuery.where((t) => t.happenedAt.isSmallerThanValue(to));
      }
      final afterRows = await afterQuery.get();
      var afterTotal = 0;
      var afterCount = 0;
      var afterInPnl = 0;
      var afterCapitalized = 0;
      for (final a in afterRows) {
        afterTotal += a.amountCents;
        afterCount++;
        if (a.cycleId == null) {
          afterCapitalized += a.amountCents;
        } else {
          afterInPnl += a.amountCents;
        }
      }

      return agg
          .withOperatingCost(operating)
          .withAfterSaleCash(
            totalCents: afterTotal,
            count: afterCount,
            inPnlCents: afterInPnl,
            capitalizedCents: afterCapitalized,
          );
    });

final statDaoProvider = Provider<StatDao>(
  (ref) => StatDao(ref.watch(databaseProvider)),
);

final operatingDaoProvider = Provider<OperatingDao>(
  (ref) => OperatingDao(ref.watch(databaseProvider)),
);

/// 运营成本列表（按时间段筛）。
final operatingCostsProvider =
    FutureProvider.family<List<OperatingCost>, DashboardFilter>((
      ref,
      filter,
    ) async {
      ref.watch(syncTickProvider);
      return ref
          .watch(operatingDaoProvider)
          .watch(
            from: filter.range.startInclusive,
            to: filter.range.endExclusive,
          )
          .first;
    });

/// 运营成本区间合计（分）。看板「总利润」下面那行小字用它。
final operatingTotalProvider = FutureProvider.family<int, DashboardFilter>((
  ref,
  filter,
) async {
  ref.watch(syncTickProvider);
  return ref
      .watch(operatingDaoProvider)
      .watchTotalCents(
        from: filter.range.startInclusive,
        to: filter.range.endExclusive,
      )
      .first;
});

/// 按分类聚合。口径与看板一致，都从 [ProfitLine] 走。
final categoryStatsProvider =
    FutureProvider.family<List<GroupStat>, DashboardFilter>((
      ref,
      filter,
    ) async {
      ref.watch(syncTickProvider);
      return ref
          .watch(statDaoProvider)
          .byCategory(
            dateField: filter.range.isEmpty ? null : filter.dateField,
            range: filter.range,
          );
    });

/// 按卖出渠道聚合。
final platformStatsProvider =
    FutureProvider.family<List<GroupStat>, DashboardFilter>((
      ref,
      filter,
    ) async {
      ref.watch(syncTickProvider);
      return ref
          .watch(statDaoProvider)
          .bySellPlatform(
            dateField: filter.range.isEmpty ? null : filter.dateField,
            range: filter.range,
          );
    });

/// 近 12 个月每月卖出几台。看板「按月卖出」区块用。
///
/// 跟着 [syncTickProvider] 一起刷新，否则同步拉下来的新单子不出现在图表里
/// ——看板其他数字都是 FutureProvider，同步后是手工 invalidate 的，这里复用同一套。
///
/// 也接受看板的筛选：区间为空就是全部账（仍然是近 12 个月），
/// 有区间就只数区间内的单子。
final monthlySoldProvider =
    FutureProvider.family<List<MonthlySoldCount>, DashboardFilter>((
      ref,
      filter,
    ) async {
      ref.watch(syncTickProvider);
      return ref
          .watch(statDaoProvider)
          .monthlySoldCounts(range: filter.range.isEmpty ? null : filter.range);
    });

/// 单件商品详情。
final itemDetailProvider = FutureProvider.family<ItemWithExpenses?, String>((
  ref,
  id,
) async {
  return ref.watch(itemRepositoryProvider).load(id);
});

/// 单件商品的全部利润行（详情页展示利润率用）。
final itemProfitLineProvider = FutureProvider.family<ProfitLine?, String>((
  ref,
  id,
) async {
  final detail = await ref.watch(itemDetailProvider(id).future);
  return detail?.toProfitLine();
});

/// 某件商品的附件元数据列表。
final itemAttachmentsProvider =
    FutureProvider.family<List<AttachmentMeta>, String>((ref, id) async {
      return ref.watch(itemRepositoryProvider).attachmentsOf(id);
    });

/// 附件缩略图字节。
final attachmentThumbProvider = FutureProvider.family<List<int>?, String>((
  ref,
  id,
) async {
  return ref.watch(itemRepositoryProvider).thumbImage(id);
});

/// 附件原图字节。
final attachmentBytesProvider = FutureProvider.family<List<int>?, String>((
  ref,
  id,
) async {
  return ref.watch(itemRepositoryProvider).fullImage(id);
});

/// 把图片存到用户选的位置。生产环境用系统「另存为」，测试里覆盖成假实现。
final imageSaverProvider = Provider<ImageSaver>((ref) => ImageSaver());

final dictDaoProvider = Provider<DictDao>(
  (ref) => DictDao(ref.watch(databaseProvider)),
);

/// 全量字典（字典管理页用）。
final allDictProvider = StreamProvider<List<DictEntry>>(
  (ref) => ref.watch(dictDaoProvider).watchAll(),
);

/// 字典查询条件。用 record 做 family 键 —— record 自带 == / hashCode，
/// 相同参数会命中同一份缓存，不会反复重新订阅数据库。
///
/// [parentLabel] 只对机型有意义：机型挂在品牌下，而商品表存的是品牌文本，
/// 所以按 label 反查父项 id 再过滤（见 `DictDao.watchKindUnderLabel`）。
typedef DictQuery = ({String kind, String? parentLabel, String? parentKind});

/// 某一类字典项的实时列表。
final dictEntriesProvider = StreamProvider.family<List<DictEntry>, DictQuery>((
  ref,
  query,
) {
  final dao = ref.watch(dictDaoProvider);
  final label = query.parentLabel;
  if (label != null && label.isNotEmpty && query.parentKind != null) {
    return dao.watchKindUnderLabel(
      query.kind,
      parentKind: query.parentKind!,
      parentLabel: label,
    );
  }
  return dao.watchKind(query.kind);
});

/// 主题偏好。默认亮色（`LocalDevices.themeMode` 的列默认值就是 `light`）。
///
/// 走 DB 流而不是纯内存：改完必须重启还在。
final themeModeProvider = StreamProvider<ThemeMode>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.localDevices).watchSingle().map(_parseThemeMode);
});

ThemeMode _parseThemeMode(LocalDevice row) {
  switch (row.themeMode) {
    case 'dark':
      return ThemeMode.dark;
    case 'system':
      return ThemeMode.system;
    default:
      return ThemeMode.light;
  }
}

/// 所有已配对的对端（同步状态流）。
final peersProvider = StreamProvider<List<SyncState>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.syncStates).watch();
});

/// 每次同步成功 +1。
///
/// 为什么需要它：drift 的 stream 查询能自己发现表被改（`markTablesUpdated`），
/// 但 `FutureProvider` 里那些「算出来」的东西 —— 报表汇总、文件体积、分组统计
/// —— 不会。它们 watch 这个计数器，同步一成功就自动重算。
///
/// 用 `Notifier` 而不是 `StateProvider`：riverpod 3.x 已经把 `StateProvider`
/// 挪进 legacy 包，`Notifier` 才是这一代的正统写法。
class SyncTickNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

final syncTickProvider = NotifierProvider<SyncTickNotifier, int>(
  SyncTickNotifier.new,
);

/// 全局同步调度器：启动同步一次、任何本地写入后防抖同步、定时兜底拉取。
///
/// 用普通 `Provider` 包 `ChangeNotifier` —— riverpod 3.x 把
/// `ChangeNotifierProvider` 挪进了 legacy 包，而 `ListenableBuilder`
/// 是 Flutter 自带的，直接组合更省事。
final syncControllerProvider = Provider<SyncController>((ref) {
  final controller = SyncController(ref);
  ref.onDispose(controller.dispose);
  return controller;
});

/// 当前已退货的商品（按退货日期筛）。
final returnsProvider =
    FutureProvider.family<List<Item>, DashboardFilter>((ref, filter) async {
      ref.watch(syncTickProvider);
      final db = ref.watch(databaseProvider);
      final q = db.select(db.items)
        ..where(
          (t) =>
              t.deletedAt.isNull() &
              t.status.equalsValue(ItemStatus.returned),
        );
      final from = filter.range.startInclusive;
      final to = filter.range.endExclusive;
      if (from != null) q.where((t) => t.returnedAt.isBiggerOrEqualValue(from));
      if (to != null) q.where((t) => t.returnedAt.isSmallerThanValue(to));
      q.orderBy([(t) => OrderingTerm.desc(t.returnedAt)]);
      return q.get();
    });

/// 售后记录（按发生日期筛）。
final afterSalesProvider =
    FutureProvider.family<List<AfterSale>, DashboardFilter>((ref, filter) async {
      ref.watch(syncTickProvider);
      final db = ref.watch(databaseProvider);
      final q = db.select(db.afterSales)..where((t) => t.deletedAt.isNull());
      final from = filter.range.startInclusive;
      final to = filter.range.endExclusive;
      if (from != null) q.where((t) => t.happenedAt.isBiggerOrEqualValue(from));
      if (to != null) q.where((t) => t.happenedAt.isSmallerThanValue(to));
      q.orderBy([(t) => OrderingTerm.desc(t.happenedAt)]);
      return q.get();
    });

/// 一组商品 id → 标题，给退货/售后明细列表显示用。
///
/// 参数是「排序后用逗号拼起来的 id 串」而不是 Set：Riverpod 的 family 用 `==`
/// 做 key，Set 每次重建都是新对象，会变成每帧新建一个 provider（页面空转）。
final itemTitlesProvider =
    FutureProvider.family<Map<String, String>, String>((ref, idsKey) async {
      final ids = idsKey.isEmpty
          ? const <String>[]
          : idsKey.split(',');
      if (ids.isEmpty) return const {};
      final db = ref.watch(databaseProvider);
      final rows = await (db.select(
        db.items,
      )..where((t) => t.id.isIn(ids))).get();
      return {for (final row in rows) row.id: row.title};
    });
