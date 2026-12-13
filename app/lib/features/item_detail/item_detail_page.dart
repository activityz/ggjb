import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/palette.dart';
import '../../app/providers.dart';
import '../../app/theme.dart';
import '../../data/dao/attachment_dao.dart';
import '../../data/dao/item_dao.dart';
import '../../data/db/app_database.dart';
import '../../domain/date_period.dart';
import '../../domain/dict_seeds.dart';
import '../../data/repo/item_repository.dart';
import '../../domain/enums.dart';
import '../../domain/inspection_steps.dart';
import '../../domain/intake_rules.dart';
import '../inspection/inspection_page.dart';
import '../inspection/attachment_viewer.dart';
import '../inspection/inspection_session.dart';
import '../inspection/rounds_diff_sheet.dart';
import '../inspection/signature_sheet.dart';
import '../../domain/image_pipeline.dart';
import '../../domain/merchant_warranty.dart';
import '../../domain/money.dart';
import '../../ui/glass_card.dart';
import '../../ui/gradient_text.dart';
import '../../ui/particles.dart';
import '../barcode/qr_dialog.dart';
import '../common/dict_field.dart';
import '../item_edit/item_edit_page.dart';
import '../warranty/warranty_card_dialog.dart';
import '../warranty/warranty_card_service.dart';
import 'image_saver.dart';

/// 商品详情：看盈亏、看图片、改状态。
class ItemDetailPage extends ConsumerStatefulWidget {
  const ItemDetailPage({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemDetailPage> createState() => _ItemDetailPageState();
}

class _ItemDetailPageState extends ConsumerState<ItemDetailPage> {
  bool _busy = false;
  bool _changed = false;
  bool _celebrate = false;

  /// 入库块里当前查看的是哪一轮（一审 / 二审分开看）。
  InspectionStage _roundShown = InspectionStage.first;

  static const _pipeline = ImagePipeline();

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(itemDetailProvider(widget.itemId));

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {},
      child: Scaffold(
        appBar: AppBar(
          title: const Text('商品详情'),
          actions: [
            IconButton(
              tooltip: '二维码',
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => QrDialog(
                  itemId: widget.itemId,
                  title: async.value?.item.title,
                ),
              ),
              icon: const Icon(Icons.qr_code_2),
            ),
            IconButton(
              tooltip: '编辑',
              onPressed: _busy ? null : _edit,
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: '删除',
              onPressed: _busy ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
            if (_changed)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('返回'),
                ),
              ),
          ],
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: context.palette.pageGradient,
                ),
                child: async.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text('读取失败：$err')),
                  data: (detail) {
                    if (detail == null) {
                      return const Center(child: Text('这条记录已被删除'));
                    }
                    return _body(detail);
                  },
                ),
              ),
            ),
            if (_celebrate)
              const Positioned.fill(
                child: IgnorePointer(child: ParticleBurst()),
              ),
          ],
        ),
      ),
    );
  }

  Widget _body(ItemWithExpenses detail) {
    final item = detail.item;
    final line = detail.toProfitLine();
    final profit = line.profitCents;
    final accent = profit == null
        ? context.palette.warning
        : moneyColor(profit, context.palette);

    // 整块内容包一层 SelectionArea：值（序列号、型号这些）要能长按/拖选复制，
    // 但不加任何复制按钮。没有逐项换成 SelectableText —— 那会自己实现长按选择，
    // 把长按从父级手势抢走（图片格子删除、商家保修补填都靠长按/点击）。
    return SelectionArea(
      child: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                item.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Chip(
              label: Text(
                displayStatusLabel(
                  item.status,
                  item.intakeStage,
                  item.stockBucket,
                ),
              ),
            ),
          ],
        ),
        // 置换单要一眼可辨：状态 Chip 回答「卖没卖」，这里回答「怎么卖的」。
        if (line.isTradeIn) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: context.palette.accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '置换成交',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: context.palette.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '旧机抵扣',
                style: TextStyle(
                  fontSize: 12.5,
                  color: context.palette.textSecondary,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                Money(line.tradeInCents).toYuanString(),
                style: TextStyle(
                  fontSize: 12.5,
                  color: context.palette.accent,
                  fontWeight: FontWeight.w600,
                  fontFeatures: kTabularFigures,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 16),

        _sectionTitle('入库'),
        _intakeCard(item),

        // 商品属性：凭什么认出这台机器。六项固定成行（没填就是「—」），
        // 不再把品牌型号内存颜色拼成一行灰字——那样既没有字段名，
        // 长型号还会把四个值挤成一团。
        _sectionTitle('商品属性'),
        GlassCard(
          radius: 14,
          blur: 12,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _attrRow('品牌', item.brand),
              _attrRow('型号', item.model),
              _attrRow('规格', item.storage),
              _attrRow('颜色', item.color),
              _attrRow('分类', item.category),
              _attrRow('序列号', item.serial),
            ],
          ),
        ),

        // 利润卡：口径完全来自 domain/profit.dart
        GlassCard(
              radius: 18,
              blur: 18,
              padding: const EdgeInsets.all(16),
              tint: accent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profit == null ? '还没卖出，暂无利润' : '这一单',
                    style: TextStyle(
                      color: context.palette.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  GradientText(
                    profit == null
                        ? Money(line.capitalOccupiedCents).toYuanString()
                        : Money(profit).toYuanString(),
                    gradient: profit == null
                        ? accentGradient(context.palette)
                        : moneyGradient(profit, context.palette),
                    glow: 12,
                    glowColor: accent,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      height: 1.05,
                      letterSpacing: -0.5,
                    ),
                  ),
                  if (profit == null)
                    Text(
                      '资金占用中',
                      style: TextStyle(
                        fontSize: 12,
                        color: context.palette.textSecondary,
                      ),
                    ),
                  const SizedBox(height: 14),
                  const Divider(height: 1),
                  const SizedBox(height: 14),
                  _kv('买入价', Money(item.buyPriceCents).toYuanString()),
                  _kv(
                    '卖出价',
                    item.sellPriceCents == null
                        ? '—'
                        : Money(item.sellPriceCents!).toYuanString(),
                  ),
                  _kv('费用合计', Money(line.expenseCents).toYuanString()),
                  _kv(
                    '总投入',
                    Money(line.totalCostCents).toYuanString(),
                    bold: true,
                  ),
                  if (item.status == ItemStatus.inStock ||
                      item.status == ItemStatus.listed)
                    _kv(
                      '在途成本',
                      Money(detail.costCents + detail.afterSaleCents)
                          .toYuanString(),
                    ),
                  if (item.status == ItemStatus.returned)
                    _kv('在途成本', Money(detail.costCents).toYuanString()),
                  if (line.marginRate != null)
                    _kv(
                      '利润率',
                      '${(line.marginRate! * 100).toStringAsFixed(1)}%',
                    ),
                ],
              ),
            )
            .animate()
            .fadeIn(duration: 420.ms, curve: Curves.easeOut)
            .slideY(begin: 0.06, duration: 480.ms, curve: Curves.easeOutCubic),
        const SizedBox(height: 16),
        _sectionTitle('手机成本'),
        GlassCard(
          radius: 14,
          blur: 12,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _kv('买入价', Money(item.buyPriceCents).toYuanString()),
              _kv('费用合计', Money(detail.expenseCents).toYuanString()),
              const Divider(height: 20),
              _kv(
                '成本合计',
                Money(detail.costCents).toYuanString(),
                bold: true,
              ),
            ],
          ),
        ),

        if (item.status == ItemStatus.returned ||
            item.status == ItemStatus.returnedToSeller) ...[
          const SizedBox(height: 16),
          _sectionTitle(
            item.status == ItemStatus.returnedToSeller ? '退卖家' : '退货',
          ),
          GlassCard(
            radius: 14,
            blur: 12,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _kv('退款金额', Money(item.refundCents).toYuanString()),
                _kv('退款到账', item.refundReceived ? '已到账' : '未到账'),
                _kv('退货日期', _dateText(item.returnedAt)),
                if ((item.returnNote ?? '').isNotEmpty)
                  _kv('退货备注', item.returnNote!),
              ],
            ),
          ),
        ],

        // 费用紧跟在利润卡后面：它是「利润为什么是这个数」的明细，
        // 属于财务主线；时间、渠道、成色是属性，往后排。
        const SizedBox(height: 16),
        _sectionTitle('费用明细'),
        GlassCard(
          radius: 14,
          blur: 12,
          padding: EdgeInsets.zero,
          child: detail.expenses.isEmpty
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Text(
                    '这一单没有额外费用。运费、手续费、维修这些记在编辑页，'
                    '记了就会从利润里扣掉。',
                    style: TextStyle(
                      color: context.palette.textSecondary,
                      height: 1.45,
                    ),
                  ),
                )
              : Column(
                  children: [
                    for (final e in detail.expenses)
                      ListTile(
                        dense: true,
                        leading: Icon(
                          e.side == ExpenseSide.buy
                              ? Icons.shopping_cart_outlined
                              : Icons.local_shipping_outlined,
                          size: 18,
                        ),
                        title: Text('${e.kind.label}（${e.side.label}）'),
                        trailing: Text(
                          Money(e.amountCents).toYuanString(),
                          style: const TextStyle(fontFeatures: kTabularFigures),
                        ),
                      ),
                  ],
                ),
        ),

        const SizedBox(height: 16),
        _sectionTitle('时间与渠道'),
        GlassCard(
          radius: 14,
          blur: 12,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _kv('买入日期', _dateText(item.buyDate)),
              _kv('买入来源', item.sourcePlatform ?? '—'),
              _kv('买入成色', item.conditionBought ?? '—'),
              if (item.batteryHealth != null)
                _kv('电池健康', '${item.batteryHealth}%'),
              // 保修：三态都要看得见。「无保修」也占一行 —— 否则读的人分不清
              // 「这台没录保修」和「这台其实是店保」。
              if (item.warrantyStatus == WarrantyStatus.active) ...[
                _kv('厂家保修开始', _dateText(item.warrantyStart)),
                _kv('厂家保修到期', _dateText(item.warrantyEnd)),
              ] else if (item.warrantyStatus == WarrantyStatus.expired)
                _kv('厂家保修', '已过保')
              else
                _kv('厂家保修', '无保修'),
              // 商家保修：卖出后才有的一段承诺区间。老数据没填过就留一个
              // 补填入口，而不是编一个日期或者干脆不显示。
              if (item.status.isRealized) ...[
                const Divider(height: 20),
                if (item.merchantWarrantyStart != null ||
                    item.merchantWarrantyEnd != null) ...[
                  _kv('商家保修开始', _dateText(item.merchantWarrantyStart)),
                  _kv('商家保修到期', _dateText(item.merchantWarrantyEnd)),
                ] else
                  InkWell(
                    onTap: _busy
                        ? null
                        : () => _fillMerchantWarranty(item.id),
                    child: _kv('商家保修', '未填写，点这里补 ›'),
                  ),
              ],
              if (item.sellDate != null) ...[
                const Divider(height: 20),
                _kv('卖出日期', _dateText(item.sellDate)),
                _kv('卖出渠道', item.sellPlatform ?? '—'),
                _kv('卖出成色', item.conditionSold ?? '—'),
                // 置换记录：只留痕，不进利润 —— 抵扣的旧机卖出时才结算。
                if (item.listPriceCents != null)
                  _kv('挂牌价', Money(item.listPriceCents!).toYuanString()),
              ],
            ],
          ),
        ),

        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _sectionTitle('图片'),
            TextButton.icon(
              onPressed: _busy ? null : _addImages,
              icon: const Icon(Icons.add_photo_alternate_outlined, size: 18),
              label: const Text('添加'),
            ),
          ],
        ),
        _imageGrid(),

        if (item.note != null && item.note!.isNotEmpty) ...[
          const SizedBox(height: 16),
          _sectionTitle('备注'),
          GlassCard(
            radius: 14,
            blur: 12,
            padding: const EdgeInsets.all(16),
            child: Text(
              item.note!,
              style: TextStyle(color: context.palette.textPrimary, height: 1.5),
            ),
          ),
        ],

        const SizedBox(height: 16),
        _sectionTitle('保修卡'),
        _warrantyCardSection(item),

        const SizedBox(height: 20),
        _sectionTitle('改状态'),
        if (item.intakeStage != IntakeStage.stocked)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '待二审：先把二审做完，才能上架或卖出。',
              style: TextStyle(
                fontSize: 12.5,
                color: context.palette.warning,
              ),
            ),
          )
        else if (item.stockBucket != StockBucket.normal)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '风险库 = 待退货给卖家：不能上架、不能卖出。点「退货给卖家」记录退回的钱，'
              '买进后花的运费 / 维修费会一起算进了结亏损。',
              style: TextStyle(fontSize: 12.5, color: context.palette.loss),
            ),
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // 货走了、钱在路上 —— 唯一该点的就是「钱到了」。
            if (item.status == ItemStatus.sold)
              FilledButton.tonalIcon(
                onPressed: _busy
                    ? null
                    : () => _setStatus(item.id, ItemStatus.completed, '已标记到账'),
                icon: const Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 18,
                ),
                label: const Text('标记已到账'),
              ),
            // 已到账也能直接退货：退款金额默认等于卖价，钱原路退回。
            if (item.status == ItemStatus.completed)
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _unmarkCompleted(item.id),
                icon: const Icon(Icons.undo, size: 18),
                label: const Text('退回已卖出'),
              ),
            if ((item.status == ItemStatus.inStock ||
                    item.status == ItemStatus.listed) &&
                item.intakeStage == IntakeStage.stocked &&
                item.stockBucket == StockBucket.normal)
              FilledButton.tonalIcon(
                onPressed: _busy ? null : () => _markSold(item.id),
                icon: const Icon(Icons.sell_outlined, size: 18),
                label: const Text('标记已卖出'),
              ),
            if (item.status == ItemStatus.inStock &&
                item.intakeStage == IntakeStage.stocked &&
                item.stockBucket == StockBucket.normal)
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => _setStatus(item.id, ItemStatus.listed, '已标记上架'),
                icon: const Icon(Icons.storefront_outlined, size: 18),
                label: const Text('标记已上架'),
              ),
            // 风险库 = 要退掉的机器：走退货给卖家，不卖。
            if (item.stockBucket == StockBucket.risk &&
                item.intakeStage == IntakeStage.stocked &&
                (item.status == ItemStatus.inStock ||
                    item.status == ItemStatus.listed))
              FilledButton.tonalIcon(
                onPressed: _busy ? null : () => _markReturnedToSeller(item),
                icon: const Icon(
                  Icons.assignment_return_outlined,
                  size: 18,
                ),
                label: const Text('退货给卖家'),
              ),
            if (item.status == ItemStatus.sold ||
                item.status == ItemStatus.completed)
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _markReturned(item),
                icon: const Icon(Icons.undo, size: 18),
                label: const Text('买家退货'),
              ),
            if (item.status == ItemStatus.sold ||
                item.status == ItemStatus.completed ||
                item.status == ItemStatus.returned)
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _addAfterSale(item),
                icon: const Icon(Icons.build_outlined, size: 18),
                label: const Text('记售后'),
              ),
            if (item.status != ItemStatus.scrapped &&
                item.status != ItemStatus.completed)
              OutlinedButton.icon(
                onPressed: _busy
                    ? null
                    : () => _setStatus(item.id, ItemStatus.scrapped, '已标记报废'),
                icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                label: const Text('报废'),
              ),
            if (item.status != ItemStatus.inStock &&
                item.status != ItemStatus.completed)
              TextButton.icon(
                onPressed: _busy
                    ? null
                    : () => _setStatus(item.id, ItemStatus.inStock, '已回到在库'),
                icon: const Icon(Icons.restore, size: 18),
                label: const Text('回到在库'),
              ),
          ],
        ),
        const SizedBox(height: 32),
      ],
      ),
    );
  }

  /// 保修卡区块：未卖出给说明，未生成给生成入口，已生成给查看与重置。
  Widget _warrantyCardSection(Item item) {
    final cardAsync = ref.watch(warrantyCardProvider(widget.itemId));
    return cardAsync.when(
      loading: () => const SizedBox(height: 60),
      error: (e, _) => Text('保修卡读取失败：$e'),
      data: (card) {
        if (!item.status.isRealized) {
          return Text(
            '标记已卖出后可以生成保修卡。',
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (card != null)
              GestureDetector(
                onTap: () => _openWarrantyCard(item),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.memory(
                    card.bytes,
                    height: 190,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            Row(
              children: [
                TextButton.icon(
                  onPressed: _busy ? null : () => _openWarrantyCard(item),
                  icon: Icon(
                    card == null
                        ? Icons.receipt_long
                        : Icons.visibility_outlined,
                    size: 18,
                  ),
                  label: Text(card == null ? '生成保修卡' : '查看保修卡'),
                ),
                if (card != null)
                  TextButton.icon(
                    onPressed: _busy ? null : _resetWarrantyCard,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('重置保修卡'),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  /// 打开保修卡弹窗：生成、查看、导出、重置都在里面，与列表页共用同一个。
  Future<void> _openWarrantyCard(Item item) async {
    await showDialog<void>(
      context: context,
      builder: (_) => WarrantyCardDialog(item: item),
    );
    if (!mounted) return;
    ref.invalidate(warrantyCardProvider(item.id));
  }

  Future<void> _resetWarrantyCard() async {
    final ok = await _confirm(
      '重置保修卡',
      '会删掉这张图；商家保修日期保留，可以改完再生成。',
    );
    if (!ok) return;
    await _run(() async {
      final db = ref.read(databaseProvider);
      await WarrantyCardService(
        db: db,
        attachments: AttachmentDao(db),
        deviceId: ref.read(deviceIdProvider),
      ).reset(widget.itemId);
      ref.invalidate(warrantyCardProvider(widget.itemId));
    }, '保修卡已重置');
  }

  Widget _imageGrid() {
    final attachmentsAsync = ref.watch(itemAttachmentsProvider(widget.itemId));
    return attachmentsAsync.when(
      loading: () => const SizedBox(height: 60),
      error: (e, _) => Text('图片读取失败：$e'),
      data: (all) {
        // 验机的视频 / 文件不属于「图片」区：混进来会显示成坏图。
        final list = all.where((m) => m.mime.startsWith('image/')).toList();
        if (list.isEmpty) {
          return Container(
            height: 90,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '还没有图片。买入截图、序列号铭牌都可以存这里。',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          );
        }

        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (i, meta) in list.indexed)
              GestureDetector(
                onLongPress: () => _deleteImage(meta.id),
                onTap: () => _viewImage(meta.id),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      // 首图与列表页缩略图共享元素：点进去时图片飞过去，不是整页黑一下。
                      child: i == 0
                          ? Hero(
                              tag: 'item-thumb-${widget.itemId}',
                              child: _ThumbView(attachmentId: meta.id),
                            )
                          : _ThumbView(attachmentId: meta.id),
                    ),
                    Positioned(
                      left: 4,
                      bottom: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: Text(
                          meta.role.label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  /// 入库块：库、两轮签名、两轮 15 项对照。
  Widget _intakeCard(Item item) {
    final roundsAsync = ref.watch(itemInspectionsProvider(widget.itemId));
    final filesAsync = ref.watch(
      itemInspectionAttachmentsProvider(widget.itemId),
    );
    return roundsAsync.when(
      loading: () => const SizedBox(height: 60),
      error: (e, _) => Text('验机读取失败：$e'),
      data: (rounds) {
        final filesByStage =
            filesAsync.value ?? const <InspectionStage, List<Attachment>>{};
        final first =
            rounds[InspectionStage.first] ?? const <String, InspectionResult>{};
        final second =
            rounds[InspectionStage.second] ?? const <String, InspectionResult>{};
        final shown = _roundShown == InspectionStage.first ? first : second;
        final shownFiles =
            filesByStage[_roundShown] ?? const <Attachment>[];
        final phone = isPhoneCategory(item.category);
        final pending = item.intakeStage.isPending;
        final derived = defaultBucket(first);
        final bucket = pending ? derived : item.stockBucket;
        final bucketColor = pending
            ? context.palette.warning
            : (bucket == StockBucket.risk
                  ? context.palette.loss
                  : context.palette.profit);
        final bucketText = pending ? '待定 · 建议 ${bucket.label}' : bucket.label;
        final emptyFirst = item.intakeStage == IntakeStage.pendingFirst
            ? '待一审重签'
            : '未记录';
        final emptySecond = item.intakeStage == IntakeStage.pendingSecond
            ? '待二审'
            : '未记录';

        return GlassCard(
          radius: 14,
          blur: 12,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    '库',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: context.palette.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    bucketText,
                    style: TextStyle(
                      color: bucketColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    item.intakeStage.label,
                    style: TextStyle(
                      fontSize: 12,
                      color: context.palette.textSecondary,
                    ),
                  ),
                ],
              ),
              const Divider(height: 20),
              _signatureRow(
                '一审',
                item.firstReviewer,
                item.firstReviewedAt,
                emptyText: emptyFirst,
              ),
              _signatureRow(
                '二审',
                item.secondReviewer,
                item.secondReviewedAt,
                emptyText: emptySecond,
              ),
              if (phone) ...[
                const Divider(height: 20),
                // 一审 / 二审分开看：两轮结论经常要逐项核对，并排挤在小屏上看不清。
                Row(
                  children: [
                    for (final stage in InspectionStage.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text('${stage.label}结果'),
                          selected: _roundShown == stage,
                          onSelected: (_) =>
                              setState(() => _roundShown = stage),
                        ),
                      ),
                    const Spacer(),
                    Text(
                      '${shown.length}/15',
                      style: TextStyle(
                        fontSize: 12,
                        color: context.palette.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                for (final step in inspectionSteps)
                  _roundRow(
                    step,
                    shown[step.key],
                    shownFiles.where((f) => f.stepKey == step.key).length,
                    onTap: () => _showStepFiles(item, step, shownFiles),
                  ),
              ],
              if (phone) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (item.intakeStage != IntakeStage.pendingFirst)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy
                              ? null
                              : () => _editFirstRound(item),
                          icon: const Icon(Icons.assignment_outlined, size: 18),
                          label: const Text('改一审'),
                        ),
                      ),
                    if (item.intakeStage == IntakeStage.pendingFirst)
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy
                              ? null
                              : () => _editFirstRound(item),
                          icon: const Icon(Icons.assignment_outlined, size: 18),
                          label: const Text('重新一审'),
                        ),
                      ),
                    if (item.intakeStage != IntakeStage.pendingFirst &&
                        first.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _busy
                              ? null
                              : () => _startSecondReview(item),
                          icon: const Icon(
                            Icons.fact_check_outlined,
                            size: 18,
                          ),
                          label: Text(
                            item.intakeStage == IntakeStage.pendingSecond
                                ? '去二审'
                                : '改二审',
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
              if (item.intakeStage == IntakeStage.pendingFirst) ...[
                const SizedBox(height: 10),
                Text(
                  '已退回一审：等一审重新验机并签名后，才能继续二审。',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: context.palette.warning,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _signatureRow(
    String label,
    String? name,
    DateTime? at, {
    required String emptyText,
  }) {
    final value = name == null
        ? emptyText
        : at == null
        ? name
        : '$name · ${_dateTimeText(at)}';
    return _kv(label, value);
  }

  /// 审核时间要精确到时分秒：同一天内两个人签的，日期一样看不出先后。
  String _dateTimeText(DateTime d) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)} '
        '${two(d.hour)}:${two(d.minute)}:${two(d.second)}';
  }

  Widget _roundRow(
    InspectionStep step,
    InspectionResult? result,
    int fileCount, {
    VoidCallback? onTap,
  }) {
    final color = result == null
        ? context.palette.textSecondary
        : result == InspectionResult.fail
        ? context.palette.loss
        : context.palette.profit;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(
              child: Text(
                step.title,
                style: TextStyle(
                  fontSize: 12.5,
                  color: context.palette.textPrimary,
                ),
              ),
            ),
            Text(
              result?.label ?? '未填',
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 54,
              child: Text(
                fileCount == 0 ? '—' : '$fileCount 附件',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 11.5,
                  color: context.palette.textSecondary,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 16,
              color: context.palette.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  /// 看某一轮某一步的附件：图片可看，视频 / 文件可导出。
  Future<void> _showStepFiles(
    Item item,
    InspectionStep step,
    List<Attachment> files,
  ) async {
    final mine = files.where((f) => f.stepKey == step.key).toList();
    final theme = Theme.of(context);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${step.title} · ${_roundShown.label}附件',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              if (mine.isEmpty)
                Text(
                  '这一轮这一步没有上传附件。',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                for (final file in mine)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      file.mime.startsWith('image/')
                          ? Icons.image_outlined
                          : file.mime.startsWith('video/')
                          ? Icons.videocam_outlined
                          : Icons.attach_file,
                      size: 20,
                    ),
                    title: Text(
                      '${_fileKindLabel(file.mime)} · '
                      '${(file.sizeBytes / 1024).round()}KB',
                    ),
                    trailing: const Icon(Icons.open_in_new, size: 16),
                    onTap: () => showStoredAttachmentPreview(
                      ctx,
                      ref,
                      attachmentId: file.id,
                      mime: file.mime,
                      sizeBytes: file.sizeBytes,
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  String _fileKindLabel(String mime) {
    if (mime.startsWith('image/')) return '图片';
    if (mime.startsWith('video/')) return '视频';
    return '文件';
  }

  Future<void> _startSecondReview(Item item) async {
    final dao = ref.read(inspectionDaoProvider);
    final stored = await dao.resultsOf(item.id, InspectionStage.second);
    final files = await dao.attachmentsOf(item.id, InspectionStage.second);
    if (!mounted) return;

    final session = InspectionSession(
      results: Map.of(stored),
      storedFiles: files,
    );

    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => InspectionPage(
          title: '二审',
          session: session,
          hint: item.intakeStage == IntakeStage.stocked
              ? '改二审：这里不显示一审的结论与附件。改完签名后必须与一审完全一致，'
                    '才能保持已入库；不一致会退回待二审。'
              : '独立再验一遍：这里不显示一审的结论与附件，15 项都自己看。'
                    '两轮结论完全一致才允许入库。',
          completeLabel: '提交二审',
          onSubmit: (ctx, s) => _submitSecondReview(ctx, item, s),
        ),
      ),
    );
    _refresh();
  }

  /// 单独改一审：只动一审的结论与附件，签一审人的名。
  Future<void> _editFirstRound(Item item) async {
    final dao = ref.read(inspectionDaoProvider);
    final stored = await dao.resultsOf(item.id, InspectionStage.first);
    final files = await dao.attachmentsOf(item.id, InspectionStage.first);
    if (!mounted) return;

    final session = InspectionSession(
      results: Map.of(stored),
      storedFiles: files,
    );

    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => InspectionPage(
          title: '改一审',
          session: session,
          hint: '改完保存需要一审签名。保存后商品退回待二审 —— 一审结论变了，'
              '上一轮二审背书的是旧结论；二审已填的内容会保留。',
          completeLabel: '保存一审',
          onSubmit: (ctx, s) => _submitFirstReview(ctx, item, s),
        ),
      ),
    );
    _refresh();
  }

  Future<void> _submitFirstReview(
    BuildContext ctx,
    Item item,
    InspectionSession session,
  ) async {
    final signature = await showSignatureSheet(
      ctx,
      title: '一审签名',
      hint: '选你自己，输入你自己设的 4 位密码。',
    );
    if (signature == null || !ctx.mounted) return;

    try {
      await ref
          .read(itemRepositoryProvider)
          .submitFirstReview(
            item.id,
            inspection: session.toDraft(),
            signature: signature,
          );
      ref.invalidate(itemInspectionsProvider);
      ref.invalidate(itemDetailProvider);
      if (ctx.mounted) Navigator.of(ctx).pop(true);
    } on IntakeException catch (e) {
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Future<void> _submitSecondReview(
    BuildContext ctx,
    Item item,
    InspectionSession session,
  ) async {
    final signature = await showSignatureSheet(
      ctx,
      title: '二审签名',
      forbiddenName: item.firstReviewer,
      hint: '二审人不能是一审人。',
    );
    if (signature == null || !ctx.mounted) return;

    final derived = defaultBucket(session.results);
    final bucket = await _chooseBucket(ctx, derived, session.results);
    if (bucket == null || !ctx.mounted) return;

    try {
      await ref
          .read(itemRepositoryProvider)
          .submitSecondReview(
            item.id,
            inspection: session.toDraft(),
            signature: signature,
            stockBucket: bucket,
          );
      ref.invalidate(itemInspectionsProvider);
      ref.invalidate(itemDetailProvider);
      if (ctx.mounted) Navigator.of(ctx).pop(true);
    } on ReviewMismatchException catch (e) {
      if (!ctx.mounted) return;
      final action = await showRoundsDiffSheet(ctx, e.diffs);
      if (action == RoundsDiffAction.backToFirst) {
        await ref.read(itemRepositoryProvider).backToFirstReview(item.id);
        ref.invalidate(itemInspectionsProvider);
        ref.invalidate(itemDetailProvider);
        if (ctx.mounted) Navigator.of(ctx).pop(true);
      }
    } on IntakeException catch (e) {
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Future<StockBucket?> _chooseBucket(
    BuildContext ctx,
    StockBucket derived,
    Map<String, InspectionResult> results,
  ) async {
    final picked = await showDialog<StockBucket>(
      context: ctx,
      builder: (dctx) => SimpleDialog(
        title: const Text('库归属'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dctx, StockBucket.normal),
            child: const Text('正常库（可上架、可卖）'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dctx, StockBucket.risk),
            child: const Text('风险库（不能上架、不能卖）'),
          ),
        ],
      ),
    );
    if (picked == null) return null;
    if (picked == derived) return picked;

    final note = bucketMismatchNote(picked, results);
    if (note == null || !ctx.mounted) return picked;
    final ok = await showDialog<bool>(
      context: ctx,
      builder: (dctx) => AlertDialog(
        title: const Text('确认'),
        content: Text(note),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dctx, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dctx, true),
            child: const Text('确定'),
          ),
        ],
      ),
    );
    // 取消 = 中止这次提交，不是「按建议值继续」——
    // 否则用户以为没提交，实际已经用默认库入库了。
    if (ok != true) return null;
    return picked;
  }

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );

  /// 属性行：左侧固定宽度字段名，右侧值（长值折行、右对齐）。
  ///
  /// 与 [_kv] 的区别是 `_kv` 用 `spaceBetween` 两端对齐，长值会把字段名挤走；
  /// 属性卡里的型号可能很长（`MacBook Pro 14 M3 Pro 18G 512G`），必须让值折行。
  Widget _attrRow(String label, String? value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 64,
          child: Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            (value == null || value.isEmpty) ? '—' : value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    ),
  );

  Widget _kv(String label, String value, {bool bold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    ),
  );

  static String _dateText(DateTime? d) => d == null
      ? '—'
      : '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  // ---- 动作 ----

  Future<void> _edit() async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => ItemEditPage(itemId: widget.itemId)),
    );
    if (saved == true) {
      _changed = true;
      _refresh();
    }
  }

  Future<void> _markSold(String itemId) async {
    final priceController = TextEditingController();
    final platformController = TextEditingController();
    final listController = TextEditingController();
    final tradeController = TextEditingController();
    final detail = await ref.read(itemRepositoryProvider).load(itemId);
    var sellDate = DateTime.now();
    // 商家保修：默认今天起保一年，弹窗里可改；已有值不覆盖。
    final today = DateTime.now();
    var merchantStart = DateTime(today.year, today.month, today.day);
    var merchantEnd = addOneYear(merchantStart);
    // 置换是「这次卖出顺带收了一台旧机」。默认折叠：
    // 大多数人就是普通卖货，不该一进来先看见两个用不上的输入框。
    var hasTradeIn = false;
    if (detail != null) {
      final item = detail.item;
      priceController.text = item.sellPriceCents == null
          ? ''
          : Money(item.sellPriceCents!).toPlainString();
      platformController.text = item.sellPlatform ?? '';
      if (item.listPriceCents != null) {
        listController.text = Money(item.listPriceCents!).toPlainString();
      }
      if (item.tradeInCents != null && item.tradeInCents! > 0) {
        tradeController.text = Money(item.tradeInCents!).toPlainString();
      }
      hasTradeIn =
          item.listPriceCents != null ||
          (item.tradeInCents != null && item.tradeInCents! > 0);
      sellDate = item.sellDate ?? sellDate;
      merchantStart = item.merchantWarrantyStart ?? merchantStart;
      merchantEnd = item.merchantWarrantyEnd ?? merchantEnd;
    }

    if (!mounted) return;
    // 卖出价一律必填：留空按 0 计等于把这单记成白送，
    // 利润直接变成负数，而用户以为只是「还没填」。
    String? priceError;
    String? platformError;
    String? listError;
    String? tradeError;
    String? merchantError;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('标记已卖出'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: priceController,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: '卖出价（元）*',
                    hintText: '实收多少填多少，真白送就填 0',
                    errorText: priceError,
                  ),
                ),
                const SizedBox(height: 12),
                // 渠道走字典：二手平台就那么几个，手打字几乎必然打出
                // 「闲鱼 / 闲 鱼 / Xianyu」三种写法，统计时全散开。
                DictField(
                  controller: platformController,
                  label: '卖出渠道 *',
                  kind: DictSeeds.kindPlatform,
                  hint: '点这里选，字典里可以自己加',
                ),
                if (platformError != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      platformError!,
                      style: TextStyle(
                        color: Theme.of(ctx).colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
                  ),
                InkWell(
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: sellDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setLocal(() => sellDate = picked);
                  },
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: '卖出日期 *'),
                    child: Row(
                      children: [
                        Expanded(child: Text(DateRange.formatDate(sellDate))),
                        const Icon(Icons.calendar_today_outlined, size: 16),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: merchantStart,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) {
                            setLocal(() => merchantStart = picked);
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: '商家保修开始',
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  DateRange.formatDate(merchantStart),
                                ),
                              ),
                              const Icon(Icons.calendar_today_outlined, size: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: merchantEnd,
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) {
                            setLocal(() => merchantEnd = picked);
                          }
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: '商家保修到期',
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(DateRange.formatDate(merchantEnd)),
                              ),
                              const Icon(Icons.calendar_today_outlined, size: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (merchantError != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      merchantError!,
                      style: TextStyle(
                        color: Theme.of(ctx).colorScheme.error,
                        fontSize: 12,
                      ),
                    ),
                  ),
                const SizedBox(height: 4),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: hasTradeIn,
                  title: const Text('这次收了一台旧机抵扣'),
                  subtitle: const Text('只记录，不冲抵这一单的利润'),
                  onChanged: (v) => setLocal(() => hasTradeIn = v),
                ),
                if (hasTradeIn) ...[
                  TextField(
                    controller: listController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: '挂牌价（元）*',
                      hintText: '原本要价多少，例 1000',
                      errorText: listError,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: tradeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: '旧机抵扣（元）*',
                      hintText: '买家旧机折了多少，例 600',
                      errorText: tradeError,
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                final raw = priceController.text.trim();
                final platform = platformController.text.trim();
                setLocal(() {
                  priceError = raw.isEmpty
                      ? '必须填卖出价'
                      : (Money.tryParseYuan(raw) == null ? '格式不对，填数字' : null);
                  platformError = platform.isEmpty ? '必须选卖出渠道' : null;

                  listError = null;
                  tradeError = null;
                  merchantError = merchantWarrantyError(
                    ItemStatus.sold,
                    merchantStart,
                    merchantEnd,
                  );
                  if (hasTradeIn) {
                    final listText = listController.text.trim();
                    final tradeText = tradeController.text.trim();
                    final list = Money.tryParseYuan(listText);
                    final trade = Money.tryParseYuan(tradeText);
                    if (listText.isEmpty) {
                      listError = '置换要填挂牌价';
                    } else if (list == null) {
                      listError = '格式不对，填数字';
                    }
                    if (tradeText.isEmpty) {
                      tradeError = '置换要填旧机抵扣';
                    } else if (trade == null) {
                      tradeError = '格式不对，填数字';
                    } else if (list != null && trade.cents > list.cents) {
                      tradeError = '抵扣不能大于挂牌价';
                    }
                  }
                });
                if (priceError != null ||
                    platformError != null ||
                    listError != null ||
                    tradeError != null ||
                    merchantError != null) {
                  return;
                }
                Navigator.pop(ctx, true);
              },
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );

    if (ok != true) return;
    final sell = Money.tryParseYuan(priceController.text);
    if (sell == null) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('卖出价格式不对')));
      }
      return;
    }
    final list = hasTradeIn ? Money.tryParseYuan(listController.text) : null;
    final trade = hasTradeIn ? Money.tryParseYuan(tradeController.text) : null;
    await _run(
      () => ref
          .read(itemRepositoryProvider)
          .markSold(
            itemId,
            sellPriceCents: sell.cents,
            sellDate: sellDate,
            sellPlatform: platformController.text.trim(),
            listPriceCents: list?.cents,
            tradeInCents: trade?.cents,
            merchantWarrantyStart: merchantStart,
            merchantWarrantyEnd: merchantEnd,
          ),
      '已标记售出',
    );
  }

  /// 补填商家保修（升级前已卖出的老记录）。
  ///
  /// 与「标记已卖出」分开走：那条路径会重写卖出价与状态，这里只补两个日期。
  Future<void> _fillMerchantWarranty(String itemId) async {
    final today = DateTime.now();
    var start = DateTime(today.year, today.month, today.day);
    var end = addOneYear(start);

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('补填商家保修'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: start,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) setLocal(() => start = picked);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: '商家保修开始'),
                  child: Text(DateRange.formatDate(start)),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: end,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) setLocal(() => end = picked);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: '商家保修到期'),
                  child: Text(DateRange.formatDate(end)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('确定'),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;
    await _run(
      () => ref
          .read(itemRepositoryProvider)
          .setMerchantWarranty(itemId, start: start, end: end),
      '商家保修已补填',
    );
  }

  Future<void> _addAfterSale(Item item) async {
    final draft = await showDialog<_AfterSaleDraft>(
      context: context,
      builder: (_) => const _AfterSaleDialog(),
    );
    if (draft == null || !mounted) return;
    await _run(
      () => ref
          .read(itemRepositoryProvider)
          .addAfterSale(
            itemId: item.id,
            kind: draft.kind,
            amountCents: draft.amountCents,
            happenedAt: draft.happenedAt,
            note: draft.note,
          ),
      '售后已记录',
    );
  }

  Future<void> _markReturned(Item item) async {
    final result = await showDialog<_ReturnResult>(
      context: context,
      builder: (_) => _ReturnDialog(
        sellPriceCents: item.sellPriceCents ?? 0,
        wasReceived: item.status == ItemStatus.completed,
      ),
    );
    if (result == null || !mounted) return;
    await _run(
      () => ref
          .read(itemRepositoryProvider)
          .markReturned(
            item.id,
            refundCents: result.refundCents,
            note: result.note,
            markReceived: result.markReceived,
          ),
      '已标记退货',
    );
  }

  Future<void> _setStatus(
    String itemId,
    ItemStatus status,
    String toast,
  ) async {
    await _run(() async {
      final repo = ref.read(itemRepositoryProvider);
      switch (status) {
        case ItemStatus.inStock:
          await repo.backToStock(itemId);
        case ItemStatus.listed:
          await repo.markListed(itemId);
        case ItemStatus.completed:
          await repo.markCompleted(itemId);
        case ItemStatus.scrapped:
          await repo.markScrapped(itemId);
        case ItemStatus.sold:
        case ItemStatus.returned:
        case ItemStatus.returnedToSeller:
          break;
      }
    }, toast);
    // 钱到账是这整个 App 里唯一值得庆祝的事件，只有它触发爆发。
    if (status == ItemStatus.completed) _fireBurst();
  }

  void _fireBurst() {
    if (!mounted) return;
    setState(() => _celebrate = true);
    Future<void>.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) setState(() => _celebrate = false);
    });
  }

  Future<void> _unmarkCompleted(String itemId) async {
    await _run(
      () => ref.read(itemRepositoryProvider).unmarkCompleted(itemId),
      '已退回「已卖出」',
    );
  }

  Future<void> _delete() async {
    final ok = await _confirm('删除这条记录', '记录会进回收站（软删除），同步时不会复活。');
    if (!ok) return;
    await _run(
      () => ref.read(itemRepositoryProvider).delete(widget.itemId),
      '已删除',
    );
    if (mounted) Navigator.of(context).pop(true);
  }

  /// 风险库机器退货给卖家：退回多少、钱到没到、备注。
  ///
  /// 退款是**卖家退给我们**的钱；亏损 = 退款 − 买入 − 费用 − 售后，
  /// 这笔亏损会计入看板的「了结亏损」，点进去就是这条记录。
  Future<void> _markReturnedToSeller(Item item) async {
    final price = TextEditingController(
      text: Money(item.buyPriceCents).toPlainString(),
    );
    final note = TextEditingController();
    var received = false;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('退货给卖家'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '买入价 ${Money(item.buyPriceCents).toYuanString()}；'
                '退款填卖家退回来的钱，费用会一起算进亏损。',
                style: const TextStyle(fontSize: 12, height: 1.5),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: price,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(labelText: '退款金额（元）'),
              ),
              CheckboxListTile(
                value: received,
                onChanged: (v) => setLocal(() => received = v ?? false),
                title: const Text('钱已到账'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
              ),
              TextField(
                controller: note,
                decoration: const InputDecoration(labelText: '备注（非必填）'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('确认退货'),
            ),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;

    final money = Money.tryParseYuan(price.text);
    if (money == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('退款金额填个数字')));
      return;
    }
    await _run(
      () => ref.read(itemRepositoryProvider).markReturnedToSeller(
        item.id,
        refundCents: money.cents,
        refundReceived: received,
        note: note.text.trim().isEmpty ? null : note.text.trim(),
      ),
      '已退货给卖家，这笔亏损已计入「了结亏损」',
    );
  }

  Future<void> _run(Future<void> Function() action, String toast) async {
    setState(() => _busy = true);
    try {
      await action();
      _changed = true;
      _refresh();
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(toast)));
      }
    } on IntakeException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(e.message)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('操作失败：$e')));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _refresh() {
    ref.invalidate(itemDetailProvider(widget.itemId));
    ref.invalidate(itemAttachmentsProvider(widget.itemId));
    ref.invalidate(itemInspectionsProvider);
    ref.invalidate(itemInspectionAttachmentsProvider);
    ref.invalidate(profitSummaryProvider);
    ref.invalidate(returnsProvider);
    ref.invalidate(afterSalesProvider);
    ref.invalidate(itemListProvider);
  }

  Future<bool> _confirm(String title, String body) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('确定'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  Future<void> _addImages() async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    setState(() => _busy = true);
    final repo = ref.read(itemRepositoryProvider);
    var added = 0;
    var failed = 0;

    for (final file in result.files) {
      final bytes = file.bytes;
      if (bytes == null) {
        failed++;
        continue;
      }
      try {
        final processed = await _pipeline.process(bytes);
        await repo.addImage(
          itemId: widget.itemId,
          role: AttachmentRole.buyShot,
          bytes: processed.bytes,
          thumb: processed.thumb,
          width: processed.width,
          height: processed.height,
        );
        added++;
      } catch (_) {
        failed++;
      }
    }

    if (!mounted) return;
    setState(() => _busy = false);
    _changed = true;
    _refresh();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            failed == 0 ? '已添加 $added 张图片' : '已添加 $added 张，$failed 张失败',
          ),
        ),
      );
  }

  Future<void> _deleteImage(String id, {bool confirmed = false}) async {
    if (!confirmed) {
      final ok = await _confirm('删除这张图片', '图片会从库里移除。');
      if (!ok) return;
    }
    await _run(() => ref.read(itemRepositoryProvider).deleteImage(id), '已删除图片');
  }

  Future<void> _viewImage(String id) async {
    final repo = ref.read(itemRepositoryProvider);
    final bytes = await repo.fullImage(id);
    // 零长度也当「没有图」：没有内容就不该给保存入口，免得存出一个空文件。
    if (!mounted || bytes == null || bytes.isEmpty) return;

    final metas = await repo.attachmentsOf(widget.itemId);
    String mime = 'image/png';
    for (final meta in metas) {
      if (meta.id == id) {
        mime = meta.mime;
        break;
      }
    }
    final detail = await ref.read(itemDetailProvider(widget.itemId).future);
    if (!mounted) return;
    final title = detail?.item.title ?? '图片';

    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.all(24),
        child: Stack(
          children: [
            InteractiveViewer(child: Image.memory(bytes)),
            Positioned(
              right: 4,
              top: 4,
              child: Row(
                children: [
                  // 删除放在最左：破坏性动作离手指最远的那一端。
                  _viewerAction(
                    icon: Icons.delete_outline,
                    label: '删除',
                    onPressed: () => _deleteImageFromViewer(ctx, id),
                  ),
                  const SizedBox(width: 4),
                  _viewerAction(
                    icon: Icons.download_outlined,
                    label: '保存',
                    onPressed: () =>
                        _saveImage(title: title, mime: mime, bytes: bytes),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 大图里那颗按钮：图片多为深色底，加个半透明底才看得清。
  Widget _viewerAction({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18, color: Colors.white),
        label: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 13),
        ),
      ),
    );
  }

  /// 在大图里删除：先确认，确认后先关弹窗再删 —— 图没了弹窗还开着会像没删掉。
  Future<void> _deleteImageFromViewer(BuildContext ctx, String id) async {
    final ok = await _confirm('删除这张图片', '图片会从库里移除。');
    if (!ok || !mounted) return;
    if (ctx.mounted) Navigator.of(ctx).pop();
    await _deleteImage(id, confirmed: true);
  }

  /// 把当前这张原图存到用户选的位置。
  ///
  /// 「选位置 + 写盘」在 `ImageSaver` 里，这里只负责按结果说话：
  /// 取消不吭声，失败说失败，成功说存哪了。
  Future<void> _saveImage({
    required String title,
    required String mime,
    required Uint8List bytes,
  }) async {
    final outcome = await ref
        .read(imageSaverProvider)
        .save(title: title, mime: mime, bytes: bytes);
    if (!mounted) return;
    switch (outcome) {
      case SaveOutcomeSaved(:final path):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text('已保存：$path')));
      case SaveOutcomeCancelled():
        break;
      case SaveOutcomeFailed(:final message):
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(message)));
    }
  }
}

/// 图片模块里的一个格子。
///
/// 三态必须分开表达，这是用户报的「一直转圈」的根因：
/// - `loading`：真的在查库 —— 才允许转圈
/// - `data(null)` / 空字节：**不是加载中**，是持久状态。回退读原图；
///   原图也空就显示「无预览」，绝不常驻转圈
/// - `error`：同样给「无预览」，不把堆栈甩给用户
class _ThumbView extends ConsumerWidget {
  const _ThumbView({required this.attachmentId});

  final String attachmentId;

  static const double _size = 84;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final thumbAsync = ref.watch(attachmentThumbProvider(attachmentId));

    return thumbAsync.when(
      loading: () => _spinner(context),
      error: (_, _) => _noPreview(context),
      data: (thumb) {
        if (thumb != null && thumb.isNotEmpty) return _image(thumb);
        // 缩略图缺失（保修卡旧数据、别处同步来的附件）→ 回退原图
        final fullAsync = ref.watch(attachmentBytesProvider(attachmentId));
        return fullAsync.when(
          loading: () => _spinner(context),
          error: (_, _) => _noPreview(context),
          data: (bytes) => bytes == null || bytes.isEmpty
              ? _noPreview(context)
              : _image(bytes),
        );
      },
    );
  }

  Widget _image(List<int> bytes) => Image.memory(
    Uint8List.fromList(bytes),
    width: _size,
    height: _size,
    fit: BoxFit.cover,
    gaplessPlayback: true,
  );

  Widget _spinner(BuildContext context) => Container(
    width: _size,
    height: _size,
    color: Theme.of(context).colorScheme.surfaceContainerHighest,
    child: const Center(
      child: SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );

  Widget _noPreview(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: _size,
      height: _size,
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.image_not_supported_outlined,
              size: 18,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(height: 2),
            Text(
              '无预览',
              style: TextStyle(fontSize: 8, color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

/// 退货弹窗：钱没到过账时退款恒 0；到账后退货才填退款金额。
class _ReturnResult {
  const _ReturnResult({
    required this.refundCents,
    required this.note,
    required this.markReceived,
  });

  final int refundCents;
  final String? note;
  final bool markReceived;
}

class _ReturnDialog extends StatefulWidget {
  const _ReturnDialog({
    required this.sellPriceCents,
    required this.wasReceived,
  });

  final int sellPriceCents;
  final bool wasReceived;

  @override
  State<_ReturnDialog> createState() => _ReturnDialogState();
}

class _ReturnDialogState extends State<_ReturnDialog> {
  late bool _received = true;
  late final TextEditingController _amount = TextEditingController(
    text: Money(widget.sellPriceCents).toPlainString(),
  );
  final _note = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    final note = _note.text.trim().isEmpty ? null : _note.text.trim();
    final parsed = Money.tryParseYuan(_amount.text);
    if (parsed == null) {
      setState(() => _error = '填一个金额');
      return;
    }
    if (parsed.cents < 0) {
      setState(() => _error = '不能是负数');
      return;
    }
    if (parsed.cents > widget.sellPriceCents) {
      setState(() => _error = '不能超过卖价');
      return;
    }
    Navigator.of(context).pop(
      _ReturnResult(
        refundCents: parsed.cents,
        note: note,
        markReceived: widget.wasReceived || _received,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxYuan = Money(widget.sellPriceCents).toPlainString();
    return AlertDialog(
      title: const Text('买家退货'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!widget.wasReceived)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _received,
                onChanged: (v) => setState(() => _received = v),
                title: const Text('这单的钱到过账'),
                subtitle: const Text('关掉表示退款是自掏腰包；默认按已收处理'),
              ),
            Text(
              '退款默认 ${Money(widget.sellPriceCents).toYuanString()}，可手动改小。'
              '${!widget.wasReceived && !_received ? ' 这单的钱没到过账，退款按自掏腰包计。' : ''}',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: '退款金额（元）*',
                hintText: '最多 $maxYuan',
                errorText: _error,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _note,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: '备注',
                hintText: '退货原因，可不填',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(onPressed: _submit, child: const Text('确认退货')),
      ],
    );
  }
}

/// 售后录入结果。
class _AfterSaleDraft {
  const _AfterSaleDraft({
    required this.kind,
    required this.amountCents,
    required this.happenedAt,
    this.note,
  });

  final String kind;
  final int amountCents;
  final DateTime happenedAt;
  final String? note;
}

/// 记一笔售后：类型（维修 / 赠送 / 其他）、金额、日期、备注。
class _AfterSaleDialog extends StatefulWidget {
  const _AfterSaleDialog();

  @override
  State<_AfterSaleDialog> createState() => _AfterSaleDialogState();
}

class _AfterSaleDialogState extends State<_AfterSaleDialog> {
  static const _kinds = ['维修', '赠送', '其他'];

  String _kind = _kinds.first;
  final _amount = TextEditingController();
  final _note = TextEditingController();
  DateTime _at = DateTime.now();
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    final parsed = Money.tryParseYuan(_amount.text);
    if (parsed == null || parsed.cents <= 0) {
      setState(() => _error = '填一个大于 0 的金额');
      return;
    }
    final note = _note.text.trim();
    Navigator.of(context).pop(
      _AfterSaleDraft(
        kind: _kind,
        amountCents: parsed.cents,
        happenedAt: _at,
        note: note.isEmpty ? null : note,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('记一笔售后'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              children: [
                for (final kind in _kinds)
                  ChoiceChip(
                    label: Text(kind),
                    selected: _kind == kind,
                    onSelected: (_) => setState(() => _kind = kind),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amount,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: '金额（元）*',
                hintText: '例：200',
                errorText: _error,
              ),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  initialDate: _at,
                  helpText: '售后发生在哪天',
                );
                if (picked != null) setState(() => _at = picked);
              },
              child: InputDecorator(
                decoration: const InputDecoration(labelText: '日期'),
                child: Row(
                  children: [
                    Expanded(child: Text(DateRange.formatDate(_at))),
                    const Icon(Icons.calendar_today_outlined, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _note,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: '备注',
                hintText: '修了什么 / 送了什么，可不填',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(onPressed: _submit, child: const Text('存下')),
      ],
    );
  }
}
