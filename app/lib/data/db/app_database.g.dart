// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ItemsTable extends Items with TableInfo<$ItemsTable, Item> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storageMeta = const VerificationMeta(
    'storage',
  );
  @override
  late final GeneratedColumn<String> storage = GeneratedColumn<String>(
    'storage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conditionBoughtMeta = const VerificationMeta(
    'conditionBought',
  );
  @override
  late final GeneratedColumn<String> conditionBought = GeneratedColumn<String>(
    'condition_bought',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conditionSoldMeta = const VerificationMeta(
    'conditionSold',
  );
  @override
  late final GeneratedColumn<String> conditionSold = GeneratedColumn<String>(
    'condition_sold',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ItemStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(ItemStatus.inStock.dbValue),
      ).withConverter<ItemStatus>($ItemsTable.$converterstatus);
  static const VerificationMeta _sourcePlatformMeta = const VerificationMeta(
    'sourcePlatform',
  );
  @override
  late final GeneratedColumn<String> sourcePlatform = GeneratedColumn<String>(
    'source_platform',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buyDateMeta = const VerificationMeta(
    'buyDate',
  );
  @override
  late final GeneratedColumn<DateTime> buyDate = GeneratedColumn<DateTime>(
    'buy_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buyPriceCentsMeta = const VerificationMeta(
    'buyPriceCents',
  );
  @override
  late final GeneratedColumn<int> buyPriceCents = GeneratedColumn<int>(
    'buy_price_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sellDateMeta = const VerificationMeta(
    'sellDate',
  );
  @override
  late final GeneratedColumn<DateTime> sellDate = GeneratedColumn<DateTime>(
    'sell_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sellPriceCentsMeta = const VerificationMeta(
    'sellPriceCents',
  );
  @override
  late final GeneratedColumn<int> sellPriceCents = GeneratedColumn<int>(
    'sell_price_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sellPlatformMeta = const VerificationMeta(
    'sellPlatform',
  );
  @override
  late final GeneratedColumn<String> sellPlatform = GeneratedColumn<String>(
    'sell_platform',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lotIdMeta = const VerificationMeta('lotId');
  @override
  late final GeneratedColumn<String> lotId = GeneratedColumn<String>(
    'lot_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batteryHealthMeta = const VerificationMeta(
    'batteryHealth',
  );
  @override
  late final GeneratedColumn<int> batteryHealth = GeneratedColumn<int>(
    'battery_health',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _listPriceCentsMeta = const VerificationMeta(
    'listPriceCents',
  );
  @override
  late final GeneratedColumn<int> listPriceCents = GeneratedColumn<int>(
    'list_price_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tradeInCentsMeta = const VerificationMeta(
    'tradeInCents',
  );
  @override
  late final GeneratedColumn<int> tradeInCents = GeneratedColumn<int>(
    'trade_in_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WarrantyStatus, String>
  warrantyStatus = GeneratedColumn<String>(
    'warranty_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  ).withConverter<WarrantyStatus>($ItemsTable.$converterwarrantyStatus);
  static const VerificationMeta _warrantyStartMeta = const VerificationMeta(
    'warrantyStart',
  );
  @override
  late final GeneratedColumn<DateTime> warrantyStart =
      GeneratedColumn<DateTime>(
        'warranty_start',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _warrantyEndMeta = const VerificationMeta(
    'warrantyEnd',
  );
  @override
  late final GeneratedColumn<DateTime> warrantyEnd = GeneratedColumn<DateTime>(
    'warranty_end',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serialMeta = const VerificationMeta('serial');
  @override
  late final GeneratedColumn<String> serial = GeneratedColumn<String>(
    'serial',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _merchantWarrantyStartMeta =
      const VerificationMeta('merchantWarrantyStart');
  @override
  late final GeneratedColumn<DateTime> merchantWarrantyStart =
      GeneratedColumn<DateTime>(
        'merchant_warranty_start',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _merchantWarrantyEndMeta =
      const VerificationMeta('merchantWarrantyEnd');
  @override
  late final GeneratedColumn<DateTime> merchantWarrantyEnd =
      GeneratedColumn<DateTime>(
        'merchant_warranty_end',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _refundCentsMeta = const VerificationMeta(
    'refundCents',
  );
  @override
  late final GeneratedColumn<int> refundCents = GeneratedColumn<int>(
    'refund_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _refundReceivedMeta = const VerificationMeta(
    'refundReceived',
  );
  @override
  late final GeneratedColumn<bool> refundReceived = GeneratedColumn<bool>(
    'refund_received',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("refund_received" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _returnedAtMeta = const VerificationMeta(
    'returnedAt',
  );
  @override
  late final GeneratedColumn<DateTime> returnedAt = GeneratedColumn<DateTime>(
    'returned_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _returnNoteMeta = const VerificationMeta(
    'returnNote',
  );
  @override
  late final GeneratedColumn<String> returnNote = GeneratedColumn<String>(
    'return_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<StockBucket, String> stockBucket =
      GeneratedColumn<String>(
        'stock_bucket',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('normal'),
      ).withConverter<StockBucket>($ItemsTable.$converterstockBucket);
  @override
  late final GeneratedColumnWithTypeConverter<IntakeStage, String> intakeStage =
      GeneratedColumn<String>(
        'intake_stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('stocked'),
      ).withConverter<IntakeStage>($ItemsTable.$converterintakeStage);
  static const VerificationMeta _firstReviewerMeta = const VerificationMeta(
    'firstReviewer',
  );
  @override
  late final GeneratedColumn<String> firstReviewer = GeneratedColumn<String>(
    'first_reviewer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firstReviewedAtMeta = const VerificationMeta(
    'firstReviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> firstReviewedAt =
      GeneratedColumn<DateTime>(
        'first_reviewed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _secondReviewerMeta = const VerificationMeta(
    'secondReviewer',
  );
  @override
  late final GeneratedColumn<String> secondReviewer = GeneratedColumn<String>(
    'second_reviewer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _secondReviewedAtMeta = const VerificationMeta(
    'secondReviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> secondReviewedAt =
      GeneratedColumn<DateTime>(
        'second_reviewed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    brand,
    model,
    storage,
    color,
    conditionBought,
    conditionSold,
    status,
    sourcePlatform,
    buyDate,
    buyPriceCents,
    sellDate,
    sellPriceCents,
    sellPlatform,
    lotId,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    batteryHealth,
    listPriceCents,
    tradeInCents,
    warrantyStatus,
    warrantyStart,
    warrantyEnd,
    serial,
    merchantWarrantyStart,
    merchantWarrantyEnd,
    refundCents,
    refundReceived,
    returnedAt,
    returnNote,
    stockBucket,
    intakeStage,
    firstReviewer,
    firstReviewedAt,
    secondReviewer,
    secondReviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items';
  @override
  VerificationContext validateIntegrity(
    Insertable<Item> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('storage')) {
      context.handle(
        _storageMeta,
        storage.isAcceptableOrUnknown(data['storage']!, _storageMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('condition_bought')) {
      context.handle(
        _conditionBoughtMeta,
        conditionBought.isAcceptableOrUnknown(
          data['condition_bought']!,
          _conditionBoughtMeta,
        ),
      );
    }
    if (data.containsKey('condition_sold')) {
      context.handle(
        _conditionSoldMeta,
        conditionSold.isAcceptableOrUnknown(
          data['condition_sold']!,
          _conditionSoldMeta,
        ),
      );
    }
    if (data.containsKey('source_platform')) {
      context.handle(
        _sourcePlatformMeta,
        sourcePlatform.isAcceptableOrUnknown(
          data['source_platform']!,
          _sourcePlatformMeta,
        ),
      );
    }
    if (data.containsKey('buy_date')) {
      context.handle(
        _buyDateMeta,
        buyDate.isAcceptableOrUnknown(data['buy_date']!, _buyDateMeta),
      );
    }
    if (data.containsKey('buy_price_cents')) {
      context.handle(
        _buyPriceCentsMeta,
        buyPriceCents.isAcceptableOrUnknown(
          data['buy_price_cents']!,
          _buyPriceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_buyPriceCentsMeta);
    }
    if (data.containsKey('sell_date')) {
      context.handle(
        _sellDateMeta,
        sellDate.isAcceptableOrUnknown(data['sell_date']!, _sellDateMeta),
      );
    }
    if (data.containsKey('sell_price_cents')) {
      context.handle(
        _sellPriceCentsMeta,
        sellPriceCents.isAcceptableOrUnknown(
          data['sell_price_cents']!,
          _sellPriceCentsMeta,
        ),
      );
    }
    if (data.containsKey('sell_platform')) {
      context.handle(
        _sellPlatformMeta,
        sellPlatform.isAcceptableOrUnknown(
          data['sell_platform']!,
          _sellPlatformMeta,
        ),
      );
    }
    if (data.containsKey('lot_id')) {
      context.handle(
        _lotIdMeta,
        lotId.isAcceptableOrUnknown(data['lot_id']!, _lotIdMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('battery_health')) {
      context.handle(
        _batteryHealthMeta,
        batteryHealth.isAcceptableOrUnknown(
          data['battery_health']!,
          _batteryHealthMeta,
        ),
      );
    }
    if (data.containsKey('list_price_cents')) {
      context.handle(
        _listPriceCentsMeta,
        listPriceCents.isAcceptableOrUnknown(
          data['list_price_cents']!,
          _listPriceCentsMeta,
        ),
      );
    }
    if (data.containsKey('trade_in_cents')) {
      context.handle(
        _tradeInCentsMeta,
        tradeInCents.isAcceptableOrUnknown(
          data['trade_in_cents']!,
          _tradeInCentsMeta,
        ),
      );
    }
    if (data.containsKey('warranty_start')) {
      context.handle(
        _warrantyStartMeta,
        warrantyStart.isAcceptableOrUnknown(
          data['warranty_start']!,
          _warrantyStartMeta,
        ),
      );
    }
    if (data.containsKey('warranty_end')) {
      context.handle(
        _warrantyEndMeta,
        warrantyEnd.isAcceptableOrUnknown(
          data['warranty_end']!,
          _warrantyEndMeta,
        ),
      );
    }
    if (data.containsKey('serial')) {
      context.handle(
        _serialMeta,
        serial.isAcceptableOrUnknown(data['serial']!, _serialMeta),
      );
    }
    if (data.containsKey('merchant_warranty_start')) {
      context.handle(
        _merchantWarrantyStartMeta,
        merchantWarrantyStart.isAcceptableOrUnknown(
          data['merchant_warranty_start']!,
          _merchantWarrantyStartMeta,
        ),
      );
    }
    if (data.containsKey('merchant_warranty_end')) {
      context.handle(
        _merchantWarrantyEndMeta,
        merchantWarrantyEnd.isAcceptableOrUnknown(
          data['merchant_warranty_end']!,
          _merchantWarrantyEndMeta,
        ),
      );
    }
    if (data.containsKey('refund_cents')) {
      context.handle(
        _refundCentsMeta,
        refundCents.isAcceptableOrUnknown(
          data['refund_cents']!,
          _refundCentsMeta,
        ),
      );
    }
    if (data.containsKey('refund_received')) {
      context.handle(
        _refundReceivedMeta,
        refundReceived.isAcceptableOrUnknown(
          data['refund_received']!,
          _refundReceivedMeta,
        ),
      );
    }
    if (data.containsKey('returned_at')) {
      context.handle(
        _returnedAtMeta,
        returnedAt.isAcceptableOrUnknown(data['returned_at']!, _returnedAtMeta),
      );
    }
    if (data.containsKey('return_note')) {
      context.handle(
        _returnNoteMeta,
        returnNote.isAcceptableOrUnknown(data['return_note']!, _returnNoteMeta),
      );
    }
    if (data.containsKey('first_reviewer')) {
      context.handle(
        _firstReviewerMeta,
        firstReviewer.isAcceptableOrUnknown(
          data['first_reviewer']!,
          _firstReviewerMeta,
        ),
      );
    }
    if (data.containsKey('first_reviewed_at')) {
      context.handle(
        _firstReviewedAtMeta,
        firstReviewedAt.isAcceptableOrUnknown(
          data['first_reviewed_at']!,
          _firstReviewedAtMeta,
        ),
      );
    }
    if (data.containsKey('second_reviewer')) {
      context.handle(
        _secondReviewerMeta,
        secondReviewer.isAcceptableOrUnknown(
          data['second_reviewer']!,
          _secondReviewerMeta,
        ),
      );
    }
    if (data.containsKey('second_reviewed_at')) {
      context.handle(
        _secondReviewedAtMeta,
        secondReviewedAt.isAcceptableOrUnknown(
          data['second_reviewed_at']!,
          _secondReviewedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Item map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Item(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      storage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}storage'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      conditionBought: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition_bought'],
      ),
      conditionSold: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition_sold'],
      ),
      status: $ItemsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      sourcePlatform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_platform'],
      ),
      buyDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}buy_date'],
      ),
      buyPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}buy_price_cents'],
      )!,
      sellDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sell_date'],
      ),
      sellPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sell_price_cents'],
      ),
      sellPlatform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sell_platform'],
      ),
      lotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lot_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      batteryHealth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_health'],
      ),
      listPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}list_price_cents'],
      ),
      tradeInCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trade_in_cents'],
      ),
      warrantyStatus: $ItemsTable.$converterwarrantyStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}warranty_status'],
        )!,
      ),
      warrantyStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}warranty_start'],
      ),
      warrantyEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}warranty_end'],
      ),
      serial: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serial'],
      ),
      merchantWarrantyStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}merchant_warranty_start'],
      ),
      merchantWarrantyEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}merchant_warranty_end'],
      ),
      refundCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refund_cents'],
      )!,
      refundReceived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}refund_received'],
      )!,
      returnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}returned_at'],
      ),
      returnNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_note'],
      ),
      stockBucket: $ItemsTable.$converterstockBucket.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stock_bucket'],
        )!,
      ),
      intakeStage: $ItemsTable.$converterintakeStage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}intake_stage'],
        )!,
      ),
      firstReviewer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_reviewer'],
      ),
      firstReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}first_reviewed_at'],
      ),
      secondReviewer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}second_reviewer'],
      ),
      secondReviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}second_reviewed_at'],
      ),
    );
  }

  @override
  $ItemsTable createAlias(String alias) {
    return $ItemsTable(attachedDatabase, alias);
  }

  static TypeConverter<ItemStatus, String> $converterstatus =
      const ItemStatusConverter();
  static TypeConverter<WarrantyStatus, String> $converterwarrantyStatus =
      const WarrantyStatusConverter();
  static TypeConverter<StockBucket, String> $converterstockBucket =
      const StockBucketConverter();
  static TypeConverter<IntakeStage, String> $converterintakeStage =
      const IntakeStageConverter();
}

class Item extends DataClass implements Insertable<Item> {
  final String id;
  final String title;
  final String? category;
  final String? brand;
  final String? model;

  /// 内存规格（如 `12+256`），来自字典 `dict_entries.kind = 'storage'`。
  final String? storage;

  /// 颜色，来自字典 `dict_entries.kind = 'color'`。
  final String? color;

  /// 买入时成色描述，自由文本（如「95新」「有划痕」）。
  final String? conditionBought;

  /// 卖出时成色描述。
  final String? conditionSold;
  final ItemStatus status;

  /// 买入来源：闲鱼/转转/朋友/线下店……
  final String? sourcePlatform;
  final DateTime? buyDate;
  final int buyPriceCents;
  final DateTime? sellDate;
  final int? sellPriceCents;
  final String? sellPlatform;

  /// 打包买卖时，同批商品共享一个 lotId；单独交易为 null。
  final String? lotId;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;

  /// 电池健康百分比（0–100 整数）。null = 没测或没填。
  ///
  /// 用整数而不是「95新」这类文本：以后要按它排序、算均值、看衰减曲线，
  /// 文本没法比大小。
  final int? batteryHealth;

  /// 置换时的挂牌价（分）。例：挂牌 1000、旧机抵 600、实收 400。
  ///
  /// [sellPriceCents] 存的是**实收**（参与利润），这里只做记录，
  /// 两者之差就是抵扣额。挂牌价为空表示普通交易。
  final int? listPriceCents;

  /// 置换时买家旧机折的价（分）。
  ///
  /// **当前不参与利润计算**：旧机的价值要等它作为新商品再卖出去才结算，
  /// 否则同一笔 600 元会被算两次。只单独展示。
  final int? tradeInCents;

  /// 保修状态：无保修 / 在保 / 已过保。
  ///
  /// 不用布尔：旧机器要能区分「不知道」和「确定过保」。
  /// 带常量默认值，而不是可空：`ALTER TABLE ADD COLUMN` 带字面量默认值时
  /// SQLite 不会重写旧行，旧库升级后旧行读出来就是「无保修」，与新建库一致；
  /// 若做成可空，列类型就变成 `WarrantyStatus?`，调用端处处要判 null。
  final WarrantyStatus warrantyStatus;

  /// 保修开始日（只存日期，时分为零）。只在「在保」时有值。
  final DateTime? warrantyStart;

  /// 保修到期日。只在「在保」时有值。
  final DateTime? warrantyEnd;

  /// 序列号文本。非必填、不唯一。
  ///
  /// 与 `attachments.role = 'serial'` 的铭牌照片并存：照片是证据，
  /// 文本是可查、可印在保修卡上的凭据。不建唯一索引——同一串号会被
  /// 先录错后修正，拆机件也可能重号，唯一约束只会把用户卡在保存上。
  final String? serial;

  /// 商家保修开始日（本店承诺的区间起点）。
  final DateTime? merchantWarrantyStart;

  /// 商家保修到期日。与开始日一起构成给买家的承诺区间。
  final DateTime? merchantWarrantyEnd;

  /// 当前这一次退货实际退出去的钱（分）。只有 returned 状态有意义。
  final int refundCents;

  /// 退货时钱是否到过账。
  final bool refundReceived;

  /// 退货日期（只有 returned 状态有意义）。
  final DateTime? returnedAt;

  /// 退货备注。
  final String? returnNote;

  /// 库归属：正常库 / 风险库。只有「已入库 + 正常库」才允许上架与卖出。
  ///
  /// 带常量默认值而不是可空：老库升级后旧行读出来就是正常库，与新建库一致；
  /// 做成可空会让读端到处判 null，而「没有库」在业务上不存在。
  final StockBucket stockBucket;

  /// 入库阶段：待一审 / 待二审 / 已入库。
  ///
  /// 老数据一律 `stocked` —— 它们本来就在库存里，不能被新规则倒退回待审。
  final IntakeStage intakeStage;

  /// 一审签名人与时间（签名存名字文本快照，人员改名不回写历史）。
  final String? firstReviewer;
  final DateTime? firstReviewedAt;

  /// 二审签名人与时间。二审通过且两轮一致时才有值。
  ///
  /// 二审的**结论**可以比签名更早存在（草稿、退回重验后待改）：
  /// 是否「已签」只看这一列有没有值，作废签名时不清内容。
  final String? secondReviewer;
  final DateTime? secondReviewedAt;
  const Item({
    required this.id,
    required this.title,
    this.category,
    this.brand,
    this.model,
    this.storage,
    this.color,
    this.conditionBought,
    this.conditionSold,
    required this.status,
    this.sourcePlatform,
    this.buyDate,
    required this.buyPriceCents,
    this.sellDate,
    this.sellPriceCents,
    this.sellPlatform,
    this.lotId,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    this.batteryHealth,
    this.listPriceCents,
    this.tradeInCents,
    required this.warrantyStatus,
    this.warrantyStart,
    this.warrantyEnd,
    this.serial,
    this.merchantWarrantyStart,
    this.merchantWarrantyEnd,
    required this.refundCents,
    required this.refundReceived,
    this.returnedAt,
    this.returnNote,
    required this.stockBucket,
    required this.intakeStage,
    this.firstReviewer,
    this.firstReviewedAt,
    this.secondReviewer,
    this.secondReviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || storage != null) {
      map['storage'] = Variable<String>(storage);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || conditionBought != null) {
      map['condition_bought'] = Variable<String>(conditionBought);
    }
    if (!nullToAbsent || conditionSold != null) {
      map['condition_sold'] = Variable<String>(conditionSold);
    }
    {
      map['status'] = Variable<String>(
        $ItemsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || sourcePlatform != null) {
      map['source_platform'] = Variable<String>(sourcePlatform);
    }
    if (!nullToAbsent || buyDate != null) {
      map['buy_date'] = Variable<DateTime>(buyDate);
    }
    map['buy_price_cents'] = Variable<int>(buyPriceCents);
    if (!nullToAbsent || sellDate != null) {
      map['sell_date'] = Variable<DateTime>(sellDate);
    }
    if (!nullToAbsent || sellPriceCents != null) {
      map['sell_price_cents'] = Variable<int>(sellPriceCents);
    }
    if (!nullToAbsent || sellPlatform != null) {
      map['sell_platform'] = Variable<String>(sellPlatform);
    }
    if (!nullToAbsent || lotId != null) {
      map['lot_id'] = Variable<String>(lotId);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    if (!nullToAbsent || batteryHealth != null) {
      map['battery_health'] = Variable<int>(batteryHealth);
    }
    if (!nullToAbsent || listPriceCents != null) {
      map['list_price_cents'] = Variable<int>(listPriceCents);
    }
    if (!nullToAbsent || tradeInCents != null) {
      map['trade_in_cents'] = Variable<int>(tradeInCents);
    }
    {
      map['warranty_status'] = Variable<String>(
        $ItemsTable.$converterwarrantyStatus.toSql(warrantyStatus),
      );
    }
    if (!nullToAbsent || warrantyStart != null) {
      map['warranty_start'] = Variable<DateTime>(warrantyStart);
    }
    if (!nullToAbsent || warrantyEnd != null) {
      map['warranty_end'] = Variable<DateTime>(warrantyEnd);
    }
    if (!nullToAbsent || serial != null) {
      map['serial'] = Variable<String>(serial);
    }
    if (!nullToAbsent || merchantWarrantyStart != null) {
      map['merchant_warranty_start'] = Variable<DateTime>(
        merchantWarrantyStart,
      );
    }
    if (!nullToAbsent || merchantWarrantyEnd != null) {
      map['merchant_warranty_end'] = Variable<DateTime>(merchantWarrantyEnd);
    }
    map['refund_cents'] = Variable<int>(refundCents);
    map['refund_received'] = Variable<bool>(refundReceived);
    if (!nullToAbsent || returnedAt != null) {
      map['returned_at'] = Variable<DateTime>(returnedAt);
    }
    if (!nullToAbsent || returnNote != null) {
      map['return_note'] = Variable<String>(returnNote);
    }
    {
      map['stock_bucket'] = Variable<String>(
        $ItemsTable.$converterstockBucket.toSql(stockBucket),
      );
    }
    {
      map['intake_stage'] = Variable<String>(
        $ItemsTable.$converterintakeStage.toSql(intakeStage),
      );
    }
    if (!nullToAbsent || firstReviewer != null) {
      map['first_reviewer'] = Variable<String>(firstReviewer);
    }
    if (!nullToAbsent || firstReviewedAt != null) {
      map['first_reviewed_at'] = Variable<DateTime>(firstReviewedAt);
    }
    if (!nullToAbsent || secondReviewer != null) {
      map['second_reviewer'] = Variable<String>(secondReviewer);
    }
    if (!nullToAbsent || secondReviewedAt != null) {
      map['second_reviewed_at'] = Variable<DateTime>(secondReviewedAt);
    }
    return map;
  }

  ItemsCompanion toCompanion(bool nullToAbsent) {
    return ItemsCompanion(
      id: Value(id),
      title: Value(title),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      storage: storage == null && nullToAbsent
          ? const Value.absent()
          : Value(storage),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      conditionBought: conditionBought == null && nullToAbsent
          ? const Value.absent()
          : Value(conditionBought),
      conditionSold: conditionSold == null && nullToAbsent
          ? const Value.absent()
          : Value(conditionSold),
      status: Value(status),
      sourcePlatform: sourcePlatform == null && nullToAbsent
          ? const Value.absent()
          : Value(sourcePlatform),
      buyDate: buyDate == null && nullToAbsent
          ? const Value.absent()
          : Value(buyDate),
      buyPriceCents: Value(buyPriceCents),
      sellDate: sellDate == null && nullToAbsent
          ? const Value.absent()
          : Value(sellDate),
      sellPriceCents: sellPriceCents == null && nullToAbsent
          ? const Value.absent()
          : Value(sellPriceCents),
      sellPlatform: sellPlatform == null && nullToAbsent
          ? const Value.absent()
          : Value(sellPlatform),
      lotId: lotId == null && nullToAbsent
          ? const Value.absent()
          : Value(lotId),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      batteryHealth: batteryHealth == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryHealth),
      listPriceCents: listPriceCents == null && nullToAbsent
          ? const Value.absent()
          : Value(listPriceCents),
      tradeInCents: tradeInCents == null && nullToAbsent
          ? const Value.absent()
          : Value(tradeInCents),
      warrantyStatus: Value(warrantyStatus),
      warrantyStart: warrantyStart == null && nullToAbsent
          ? const Value.absent()
          : Value(warrantyStart),
      warrantyEnd: warrantyEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(warrantyEnd),
      serial: serial == null && nullToAbsent
          ? const Value.absent()
          : Value(serial),
      merchantWarrantyStart: merchantWarrantyStart == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantWarrantyStart),
      merchantWarrantyEnd: merchantWarrantyEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantWarrantyEnd),
      refundCents: Value(refundCents),
      refundReceived: Value(refundReceived),
      returnedAt: returnedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(returnedAt),
      returnNote: returnNote == null && nullToAbsent
          ? const Value.absent()
          : Value(returnNote),
      stockBucket: Value(stockBucket),
      intakeStage: Value(intakeStage),
      firstReviewer: firstReviewer == null && nullToAbsent
          ? const Value.absent()
          : Value(firstReviewer),
      firstReviewedAt: firstReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(firstReviewedAt),
      secondReviewer: secondReviewer == null && nullToAbsent
          ? const Value.absent()
          : Value(secondReviewer),
      secondReviewedAt: secondReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(secondReviewedAt),
    );
  }

  factory Item.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Item(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String?>(json['category']),
      brand: serializer.fromJson<String?>(json['brand']),
      model: serializer.fromJson<String?>(json['model']),
      storage: serializer.fromJson<String?>(json['storage']),
      color: serializer.fromJson<String?>(json['color']),
      conditionBought: serializer.fromJson<String?>(json['conditionBought']),
      conditionSold: serializer.fromJson<String?>(json['conditionSold']),
      status: serializer.fromJson<ItemStatus>(json['status']),
      sourcePlatform: serializer.fromJson<String?>(json['sourcePlatform']),
      buyDate: serializer.fromJson<DateTime?>(json['buyDate']),
      buyPriceCents: serializer.fromJson<int>(json['buyPriceCents']),
      sellDate: serializer.fromJson<DateTime?>(json['sellDate']),
      sellPriceCents: serializer.fromJson<int?>(json['sellPriceCents']),
      sellPlatform: serializer.fromJson<String?>(json['sellPlatform']),
      lotId: serializer.fromJson<String?>(json['lotId']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      batteryHealth: serializer.fromJson<int?>(json['batteryHealth']),
      listPriceCents: serializer.fromJson<int?>(json['listPriceCents']),
      tradeInCents: serializer.fromJson<int?>(json['tradeInCents']),
      warrantyStatus: serializer.fromJson<WarrantyStatus>(
        json['warrantyStatus'],
      ),
      warrantyStart: serializer.fromJson<DateTime?>(json['warrantyStart']),
      warrantyEnd: serializer.fromJson<DateTime?>(json['warrantyEnd']),
      serial: serializer.fromJson<String?>(json['serial']),
      merchantWarrantyStart: serializer.fromJson<DateTime?>(
        json['merchantWarrantyStart'],
      ),
      merchantWarrantyEnd: serializer.fromJson<DateTime?>(
        json['merchantWarrantyEnd'],
      ),
      refundCents: serializer.fromJson<int>(json['refundCents']),
      refundReceived: serializer.fromJson<bool>(json['refundReceived']),
      returnedAt: serializer.fromJson<DateTime?>(json['returnedAt']),
      returnNote: serializer.fromJson<String?>(json['returnNote']),
      stockBucket: serializer.fromJson<StockBucket>(json['stockBucket']),
      intakeStage: serializer.fromJson<IntakeStage>(json['intakeStage']),
      firstReviewer: serializer.fromJson<String?>(json['firstReviewer']),
      firstReviewedAt: serializer.fromJson<DateTime?>(json['firstReviewedAt']),
      secondReviewer: serializer.fromJson<String?>(json['secondReviewer']),
      secondReviewedAt: serializer.fromJson<DateTime?>(
        json['secondReviewedAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String?>(category),
      'brand': serializer.toJson<String?>(brand),
      'model': serializer.toJson<String?>(model),
      'storage': serializer.toJson<String?>(storage),
      'color': serializer.toJson<String?>(color),
      'conditionBought': serializer.toJson<String?>(conditionBought),
      'conditionSold': serializer.toJson<String?>(conditionSold),
      'status': serializer.toJson<ItemStatus>(status),
      'sourcePlatform': serializer.toJson<String?>(sourcePlatform),
      'buyDate': serializer.toJson<DateTime?>(buyDate),
      'buyPriceCents': serializer.toJson<int>(buyPriceCents),
      'sellDate': serializer.toJson<DateTime?>(sellDate),
      'sellPriceCents': serializer.toJson<int?>(sellPriceCents),
      'sellPlatform': serializer.toJson<String?>(sellPlatform),
      'lotId': serializer.toJson<String?>(lotId),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'batteryHealth': serializer.toJson<int?>(batteryHealth),
      'listPriceCents': serializer.toJson<int?>(listPriceCents),
      'tradeInCents': serializer.toJson<int?>(tradeInCents),
      'warrantyStatus': serializer.toJson<WarrantyStatus>(warrantyStatus),
      'warrantyStart': serializer.toJson<DateTime?>(warrantyStart),
      'warrantyEnd': serializer.toJson<DateTime?>(warrantyEnd),
      'serial': serializer.toJson<String?>(serial),
      'merchantWarrantyStart': serializer.toJson<DateTime?>(
        merchantWarrantyStart,
      ),
      'merchantWarrantyEnd': serializer.toJson<DateTime?>(merchantWarrantyEnd),
      'refundCents': serializer.toJson<int>(refundCents),
      'refundReceived': serializer.toJson<bool>(refundReceived),
      'returnedAt': serializer.toJson<DateTime?>(returnedAt),
      'returnNote': serializer.toJson<String?>(returnNote),
      'stockBucket': serializer.toJson<StockBucket>(stockBucket),
      'intakeStage': serializer.toJson<IntakeStage>(intakeStage),
      'firstReviewer': serializer.toJson<String?>(firstReviewer),
      'firstReviewedAt': serializer.toJson<DateTime?>(firstReviewedAt),
      'secondReviewer': serializer.toJson<String?>(secondReviewer),
      'secondReviewedAt': serializer.toJson<DateTime?>(secondReviewedAt),
    };
  }

  Item copyWith({
    String? id,
    String? title,
    Value<String?> category = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<String?> storage = const Value.absent(),
    Value<String?> color = const Value.absent(),
    Value<String?> conditionBought = const Value.absent(),
    Value<String?> conditionSold = const Value.absent(),
    ItemStatus? status,
    Value<String?> sourcePlatform = const Value.absent(),
    Value<DateTime?> buyDate = const Value.absent(),
    int? buyPriceCents,
    Value<DateTime?> sellDate = const Value.absent(),
    Value<int?> sellPriceCents = const Value.absent(),
    Value<String?> sellPlatform = const Value.absent(),
    Value<String?> lotId = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
    Value<int?> batteryHealth = const Value.absent(),
    Value<int?> listPriceCents = const Value.absent(),
    Value<int?> tradeInCents = const Value.absent(),
    WarrantyStatus? warrantyStatus,
    Value<DateTime?> warrantyStart = const Value.absent(),
    Value<DateTime?> warrantyEnd = const Value.absent(),
    Value<String?> serial = const Value.absent(),
    Value<DateTime?> merchantWarrantyStart = const Value.absent(),
    Value<DateTime?> merchantWarrantyEnd = const Value.absent(),
    int? refundCents,
    bool? refundReceived,
    Value<DateTime?> returnedAt = const Value.absent(),
    Value<String?> returnNote = const Value.absent(),
    StockBucket? stockBucket,
    IntakeStage? intakeStage,
    Value<String?> firstReviewer = const Value.absent(),
    Value<DateTime?> firstReviewedAt = const Value.absent(),
    Value<String?> secondReviewer = const Value.absent(),
    Value<DateTime?> secondReviewedAt = const Value.absent(),
  }) => Item(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category.present ? category.value : this.category,
    brand: brand.present ? brand.value : this.brand,
    model: model.present ? model.value : this.model,
    storage: storage.present ? storage.value : this.storage,
    color: color.present ? color.value : this.color,
    conditionBought: conditionBought.present
        ? conditionBought.value
        : this.conditionBought,
    conditionSold: conditionSold.present
        ? conditionSold.value
        : this.conditionSold,
    status: status ?? this.status,
    sourcePlatform: sourcePlatform.present
        ? sourcePlatform.value
        : this.sourcePlatform,
    buyDate: buyDate.present ? buyDate.value : this.buyDate,
    buyPriceCents: buyPriceCents ?? this.buyPriceCents,
    sellDate: sellDate.present ? sellDate.value : this.sellDate,
    sellPriceCents: sellPriceCents.present
        ? sellPriceCents.value
        : this.sellPriceCents,
    sellPlatform: sellPlatform.present ? sellPlatform.value : this.sellPlatform,
    lotId: lotId.present ? lotId.value : this.lotId,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    batteryHealth: batteryHealth.present
        ? batteryHealth.value
        : this.batteryHealth,
    listPriceCents: listPriceCents.present
        ? listPriceCents.value
        : this.listPriceCents,
    tradeInCents: tradeInCents.present ? tradeInCents.value : this.tradeInCents,
    warrantyStatus: warrantyStatus ?? this.warrantyStatus,
    warrantyStart: warrantyStart.present
        ? warrantyStart.value
        : this.warrantyStart,
    warrantyEnd: warrantyEnd.present ? warrantyEnd.value : this.warrantyEnd,
    serial: serial.present ? serial.value : this.serial,
    merchantWarrantyStart: merchantWarrantyStart.present
        ? merchantWarrantyStart.value
        : this.merchantWarrantyStart,
    merchantWarrantyEnd: merchantWarrantyEnd.present
        ? merchantWarrantyEnd.value
        : this.merchantWarrantyEnd,
    refundCents: refundCents ?? this.refundCents,
    refundReceived: refundReceived ?? this.refundReceived,
    returnedAt: returnedAt.present ? returnedAt.value : this.returnedAt,
    returnNote: returnNote.present ? returnNote.value : this.returnNote,
    stockBucket: stockBucket ?? this.stockBucket,
    intakeStage: intakeStage ?? this.intakeStage,
    firstReviewer: firstReviewer.present
        ? firstReviewer.value
        : this.firstReviewer,
    firstReviewedAt: firstReviewedAt.present
        ? firstReviewedAt.value
        : this.firstReviewedAt,
    secondReviewer: secondReviewer.present
        ? secondReviewer.value
        : this.secondReviewer,
    secondReviewedAt: secondReviewedAt.present
        ? secondReviewedAt.value
        : this.secondReviewedAt,
  );
  Item copyWithCompanion(ItemsCompanion data) {
    return Item(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      storage: data.storage.present ? data.storage.value : this.storage,
      color: data.color.present ? data.color.value : this.color,
      conditionBought: data.conditionBought.present
          ? data.conditionBought.value
          : this.conditionBought,
      conditionSold: data.conditionSold.present
          ? data.conditionSold.value
          : this.conditionSold,
      status: data.status.present ? data.status.value : this.status,
      sourcePlatform: data.sourcePlatform.present
          ? data.sourcePlatform.value
          : this.sourcePlatform,
      buyDate: data.buyDate.present ? data.buyDate.value : this.buyDate,
      buyPriceCents: data.buyPriceCents.present
          ? data.buyPriceCents.value
          : this.buyPriceCents,
      sellDate: data.sellDate.present ? data.sellDate.value : this.sellDate,
      sellPriceCents: data.sellPriceCents.present
          ? data.sellPriceCents.value
          : this.sellPriceCents,
      sellPlatform: data.sellPlatform.present
          ? data.sellPlatform.value
          : this.sellPlatform,
      lotId: data.lotId.present ? data.lotId.value : this.lotId,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      batteryHealth: data.batteryHealth.present
          ? data.batteryHealth.value
          : this.batteryHealth,
      listPriceCents: data.listPriceCents.present
          ? data.listPriceCents.value
          : this.listPriceCents,
      tradeInCents: data.tradeInCents.present
          ? data.tradeInCents.value
          : this.tradeInCents,
      warrantyStatus: data.warrantyStatus.present
          ? data.warrantyStatus.value
          : this.warrantyStatus,
      warrantyStart: data.warrantyStart.present
          ? data.warrantyStart.value
          : this.warrantyStart,
      warrantyEnd: data.warrantyEnd.present
          ? data.warrantyEnd.value
          : this.warrantyEnd,
      serial: data.serial.present ? data.serial.value : this.serial,
      merchantWarrantyStart: data.merchantWarrantyStart.present
          ? data.merchantWarrantyStart.value
          : this.merchantWarrantyStart,
      merchantWarrantyEnd: data.merchantWarrantyEnd.present
          ? data.merchantWarrantyEnd.value
          : this.merchantWarrantyEnd,
      refundCents: data.refundCents.present
          ? data.refundCents.value
          : this.refundCents,
      refundReceived: data.refundReceived.present
          ? data.refundReceived.value
          : this.refundReceived,
      returnedAt: data.returnedAt.present
          ? data.returnedAt.value
          : this.returnedAt,
      returnNote: data.returnNote.present
          ? data.returnNote.value
          : this.returnNote,
      stockBucket: data.stockBucket.present
          ? data.stockBucket.value
          : this.stockBucket,
      intakeStage: data.intakeStage.present
          ? data.intakeStage.value
          : this.intakeStage,
      firstReviewer: data.firstReviewer.present
          ? data.firstReviewer.value
          : this.firstReviewer,
      firstReviewedAt: data.firstReviewedAt.present
          ? data.firstReviewedAt.value
          : this.firstReviewedAt,
      secondReviewer: data.secondReviewer.present
          ? data.secondReviewer.value
          : this.secondReviewer,
      secondReviewedAt: data.secondReviewedAt.present
          ? data.secondReviewedAt.value
          : this.secondReviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Item(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('storage: $storage, ')
          ..write('color: $color, ')
          ..write('conditionBought: $conditionBought, ')
          ..write('conditionSold: $conditionSold, ')
          ..write('status: $status, ')
          ..write('sourcePlatform: $sourcePlatform, ')
          ..write('buyDate: $buyDate, ')
          ..write('buyPriceCents: $buyPriceCents, ')
          ..write('sellDate: $sellDate, ')
          ..write('sellPriceCents: $sellPriceCents, ')
          ..write('sellPlatform: $sellPlatform, ')
          ..write('lotId: $lotId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('batteryHealth: $batteryHealth, ')
          ..write('listPriceCents: $listPriceCents, ')
          ..write('tradeInCents: $tradeInCents, ')
          ..write('warrantyStatus: $warrantyStatus, ')
          ..write('warrantyStart: $warrantyStart, ')
          ..write('warrantyEnd: $warrantyEnd, ')
          ..write('serial: $serial, ')
          ..write('merchantWarrantyStart: $merchantWarrantyStart, ')
          ..write('merchantWarrantyEnd: $merchantWarrantyEnd, ')
          ..write('refundCents: $refundCents, ')
          ..write('refundReceived: $refundReceived, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('returnNote: $returnNote, ')
          ..write('stockBucket: $stockBucket, ')
          ..write('intakeStage: $intakeStage, ')
          ..write('firstReviewer: $firstReviewer, ')
          ..write('firstReviewedAt: $firstReviewedAt, ')
          ..write('secondReviewer: $secondReviewer, ')
          ..write('secondReviewedAt: $secondReviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    title,
    category,
    brand,
    model,
    storage,
    color,
    conditionBought,
    conditionSold,
    status,
    sourcePlatform,
    buyDate,
    buyPriceCents,
    sellDate,
    sellPriceCents,
    sellPlatform,
    lotId,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    batteryHealth,
    listPriceCents,
    tradeInCents,
    warrantyStatus,
    warrantyStart,
    warrantyEnd,
    serial,
    merchantWarrantyStart,
    merchantWarrantyEnd,
    refundCents,
    refundReceived,
    returnedAt,
    returnNote,
    stockBucket,
    intakeStage,
    firstReviewer,
    firstReviewedAt,
    secondReviewer,
    secondReviewedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Item &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.storage == this.storage &&
          other.color == this.color &&
          other.conditionBought == this.conditionBought &&
          other.conditionSold == this.conditionSold &&
          other.status == this.status &&
          other.sourcePlatform == this.sourcePlatform &&
          other.buyDate == this.buyDate &&
          other.buyPriceCents == this.buyPriceCents &&
          other.sellDate == this.sellDate &&
          other.sellPriceCents == this.sellPriceCents &&
          other.sellPlatform == this.sellPlatform &&
          other.lotId == this.lotId &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.batteryHealth == this.batteryHealth &&
          other.listPriceCents == this.listPriceCents &&
          other.tradeInCents == this.tradeInCents &&
          other.warrantyStatus == this.warrantyStatus &&
          other.warrantyStart == this.warrantyStart &&
          other.warrantyEnd == this.warrantyEnd &&
          other.serial == this.serial &&
          other.merchantWarrantyStart == this.merchantWarrantyStart &&
          other.merchantWarrantyEnd == this.merchantWarrantyEnd &&
          other.refundCents == this.refundCents &&
          other.refundReceived == this.refundReceived &&
          other.returnedAt == this.returnedAt &&
          other.returnNote == this.returnNote &&
          other.stockBucket == this.stockBucket &&
          other.intakeStage == this.intakeStage &&
          other.firstReviewer == this.firstReviewer &&
          other.firstReviewedAt == this.firstReviewedAt &&
          other.secondReviewer == this.secondReviewer &&
          other.secondReviewedAt == this.secondReviewedAt);
}

class ItemsCompanion extends UpdateCompanion<Item> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> category;
  final Value<String?> brand;
  final Value<String?> model;
  final Value<String?> storage;
  final Value<String?> color;
  final Value<String?> conditionBought;
  final Value<String?> conditionSold;
  final Value<ItemStatus> status;
  final Value<String?> sourcePlatform;
  final Value<DateTime?> buyDate;
  final Value<int> buyPriceCents;
  final Value<DateTime?> sellDate;
  final Value<int?> sellPriceCents;
  final Value<String?> sellPlatform;
  final Value<String?> lotId;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<int?> batteryHealth;
  final Value<int?> listPriceCents;
  final Value<int?> tradeInCents;
  final Value<WarrantyStatus> warrantyStatus;
  final Value<DateTime?> warrantyStart;
  final Value<DateTime?> warrantyEnd;
  final Value<String?> serial;
  final Value<DateTime?> merchantWarrantyStart;
  final Value<DateTime?> merchantWarrantyEnd;
  final Value<int> refundCents;
  final Value<bool> refundReceived;
  final Value<DateTime?> returnedAt;
  final Value<String?> returnNote;
  final Value<StockBucket> stockBucket;
  final Value<IntakeStage> intakeStage;
  final Value<String?> firstReviewer;
  final Value<DateTime?> firstReviewedAt;
  final Value<String?> secondReviewer;
  final Value<DateTime?> secondReviewedAt;
  final Value<int> rowid;
  const ItemsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.storage = const Value.absent(),
    this.color = const Value.absent(),
    this.conditionBought = const Value.absent(),
    this.conditionSold = const Value.absent(),
    this.status = const Value.absent(),
    this.sourcePlatform = const Value.absent(),
    this.buyDate = const Value.absent(),
    this.buyPriceCents = const Value.absent(),
    this.sellDate = const Value.absent(),
    this.sellPriceCents = const Value.absent(),
    this.sellPlatform = const Value.absent(),
    this.lotId = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.batteryHealth = const Value.absent(),
    this.listPriceCents = const Value.absent(),
    this.tradeInCents = const Value.absent(),
    this.warrantyStatus = const Value.absent(),
    this.warrantyStart = const Value.absent(),
    this.warrantyEnd = const Value.absent(),
    this.serial = const Value.absent(),
    this.merchantWarrantyStart = const Value.absent(),
    this.merchantWarrantyEnd = const Value.absent(),
    this.refundCents = const Value.absent(),
    this.refundReceived = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.returnNote = const Value.absent(),
    this.stockBucket = const Value.absent(),
    this.intakeStage = const Value.absent(),
    this.firstReviewer = const Value.absent(),
    this.firstReviewedAt = const Value.absent(),
    this.secondReviewer = const Value.absent(),
    this.secondReviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemsCompanion.insert({
    required String id,
    required String title,
    this.category = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.storage = const Value.absent(),
    this.color = const Value.absent(),
    this.conditionBought = const Value.absent(),
    this.conditionSold = const Value.absent(),
    this.status = const Value.absent(),
    this.sourcePlatform = const Value.absent(),
    this.buyDate = const Value.absent(),
    required int buyPriceCents,
    this.sellDate = const Value.absent(),
    this.sellPriceCents = const Value.absent(),
    this.sellPlatform = const Value.absent(),
    this.lotId = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.batteryHealth = const Value.absent(),
    this.listPriceCents = const Value.absent(),
    this.tradeInCents = const Value.absent(),
    this.warrantyStatus = const Value.absent(),
    this.warrantyStart = const Value.absent(),
    this.warrantyEnd = const Value.absent(),
    this.serial = const Value.absent(),
    this.merchantWarrantyStart = const Value.absent(),
    this.merchantWarrantyEnd = const Value.absent(),
    this.refundCents = const Value.absent(),
    this.refundReceived = const Value.absent(),
    this.returnedAt = const Value.absent(),
    this.returnNote = const Value.absent(),
    this.stockBucket = const Value.absent(),
    this.intakeStage = const Value.absent(),
    this.firstReviewer = const Value.absent(),
    this.firstReviewedAt = const Value.absent(),
    this.secondReviewer = const Value.absent(),
    this.secondReviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       buyPriceCents = Value(buyPriceCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<Item> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<String>? storage,
    Expression<String>? color,
    Expression<String>? conditionBought,
    Expression<String>? conditionSold,
    Expression<String>? status,
    Expression<String>? sourcePlatform,
    Expression<DateTime>? buyDate,
    Expression<int>? buyPriceCents,
    Expression<DateTime>? sellDate,
    Expression<int>? sellPriceCents,
    Expression<String>? sellPlatform,
    Expression<String>? lotId,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<int>? batteryHealth,
    Expression<int>? listPriceCents,
    Expression<int>? tradeInCents,
    Expression<String>? warrantyStatus,
    Expression<DateTime>? warrantyStart,
    Expression<DateTime>? warrantyEnd,
    Expression<String>? serial,
    Expression<DateTime>? merchantWarrantyStart,
    Expression<DateTime>? merchantWarrantyEnd,
    Expression<int>? refundCents,
    Expression<bool>? refundReceived,
    Expression<DateTime>? returnedAt,
    Expression<String>? returnNote,
    Expression<String>? stockBucket,
    Expression<String>? intakeStage,
    Expression<String>? firstReviewer,
    Expression<DateTime>? firstReviewedAt,
    Expression<String>? secondReviewer,
    Expression<DateTime>? secondReviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (storage != null) 'storage': storage,
      if (color != null) 'color': color,
      if (conditionBought != null) 'condition_bought': conditionBought,
      if (conditionSold != null) 'condition_sold': conditionSold,
      if (status != null) 'status': status,
      if (sourcePlatform != null) 'source_platform': sourcePlatform,
      if (buyDate != null) 'buy_date': buyDate,
      if (buyPriceCents != null) 'buy_price_cents': buyPriceCents,
      if (sellDate != null) 'sell_date': sellDate,
      if (sellPriceCents != null) 'sell_price_cents': sellPriceCents,
      if (sellPlatform != null) 'sell_platform': sellPlatform,
      if (lotId != null) 'lot_id': lotId,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (batteryHealth != null) 'battery_health': batteryHealth,
      if (listPriceCents != null) 'list_price_cents': listPriceCents,
      if (tradeInCents != null) 'trade_in_cents': tradeInCents,
      if (warrantyStatus != null) 'warranty_status': warrantyStatus,
      if (warrantyStart != null) 'warranty_start': warrantyStart,
      if (warrantyEnd != null) 'warranty_end': warrantyEnd,
      if (serial != null) 'serial': serial,
      if (merchantWarrantyStart != null)
        'merchant_warranty_start': merchantWarrantyStart,
      if (merchantWarrantyEnd != null)
        'merchant_warranty_end': merchantWarrantyEnd,
      if (refundCents != null) 'refund_cents': refundCents,
      if (refundReceived != null) 'refund_received': refundReceived,
      if (returnedAt != null) 'returned_at': returnedAt,
      if (returnNote != null) 'return_note': returnNote,
      if (stockBucket != null) 'stock_bucket': stockBucket,
      if (intakeStage != null) 'intake_stage': intakeStage,
      if (firstReviewer != null) 'first_reviewer': firstReviewer,
      if (firstReviewedAt != null) 'first_reviewed_at': firstReviewedAt,
      if (secondReviewer != null) 'second_reviewer': secondReviewer,
      if (secondReviewedAt != null) 'second_reviewed_at': secondReviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? category,
    Value<String?>? brand,
    Value<String?>? model,
    Value<String?>? storage,
    Value<String?>? color,
    Value<String?>? conditionBought,
    Value<String?>? conditionSold,
    Value<ItemStatus>? status,
    Value<String?>? sourcePlatform,
    Value<DateTime?>? buyDate,
    Value<int>? buyPriceCents,
    Value<DateTime?>? sellDate,
    Value<int?>? sellPriceCents,
    Value<String?>? sellPlatform,
    Value<String?>? lotId,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<int?>? batteryHealth,
    Value<int?>? listPriceCents,
    Value<int?>? tradeInCents,
    Value<WarrantyStatus>? warrantyStatus,
    Value<DateTime?>? warrantyStart,
    Value<DateTime?>? warrantyEnd,
    Value<String?>? serial,
    Value<DateTime?>? merchantWarrantyStart,
    Value<DateTime?>? merchantWarrantyEnd,
    Value<int>? refundCents,
    Value<bool>? refundReceived,
    Value<DateTime?>? returnedAt,
    Value<String?>? returnNote,
    Value<StockBucket>? stockBucket,
    Value<IntakeStage>? intakeStage,
    Value<String?>? firstReviewer,
    Value<DateTime?>? firstReviewedAt,
    Value<String?>? secondReviewer,
    Value<DateTime?>? secondReviewedAt,
    Value<int>? rowid,
  }) {
    return ItemsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      storage: storage ?? this.storage,
      color: color ?? this.color,
      conditionBought: conditionBought ?? this.conditionBought,
      conditionSold: conditionSold ?? this.conditionSold,
      status: status ?? this.status,
      sourcePlatform: sourcePlatform ?? this.sourcePlatform,
      buyDate: buyDate ?? this.buyDate,
      buyPriceCents: buyPriceCents ?? this.buyPriceCents,
      sellDate: sellDate ?? this.sellDate,
      sellPriceCents: sellPriceCents ?? this.sellPriceCents,
      sellPlatform: sellPlatform ?? this.sellPlatform,
      lotId: lotId ?? this.lotId,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      batteryHealth: batteryHealth ?? this.batteryHealth,
      listPriceCents: listPriceCents ?? this.listPriceCents,
      tradeInCents: tradeInCents ?? this.tradeInCents,
      warrantyStatus: warrantyStatus ?? this.warrantyStatus,
      warrantyStart: warrantyStart ?? this.warrantyStart,
      warrantyEnd: warrantyEnd ?? this.warrantyEnd,
      serial: serial ?? this.serial,
      merchantWarrantyStart:
          merchantWarrantyStart ?? this.merchantWarrantyStart,
      merchantWarrantyEnd: merchantWarrantyEnd ?? this.merchantWarrantyEnd,
      refundCents: refundCents ?? this.refundCents,
      refundReceived: refundReceived ?? this.refundReceived,
      returnedAt: returnedAt ?? this.returnedAt,
      returnNote: returnNote ?? this.returnNote,
      stockBucket: stockBucket ?? this.stockBucket,
      intakeStage: intakeStage ?? this.intakeStage,
      firstReviewer: firstReviewer ?? this.firstReviewer,
      firstReviewedAt: firstReviewedAt ?? this.firstReviewedAt,
      secondReviewer: secondReviewer ?? this.secondReviewer,
      secondReviewedAt: secondReviewedAt ?? this.secondReviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (storage.present) {
      map['storage'] = Variable<String>(storage.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (conditionBought.present) {
      map['condition_bought'] = Variable<String>(conditionBought.value);
    }
    if (conditionSold.present) {
      map['condition_sold'] = Variable<String>(conditionSold.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $ItemsTable.$converterstatus.toSql(status.value),
      );
    }
    if (sourcePlatform.present) {
      map['source_platform'] = Variable<String>(sourcePlatform.value);
    }
    if (buyDate.present) {
      map['buy_date'] = Variable<DateTime>(buyDate.value);
    }
    if (buyPriceCents.present) {
      map['buy_price_cents'] = Variable<int>(buyPriceCents.value);
    }
    if (sellDate.present) {
      map['sell_date'] = Variable<DateTime>(sellDate.value);
    }
    if (sellPriceCents.present) {
      map['sell_price_cents'] = Variable<int>(sellPriceCents.value);
    }
    if (sellPlatform.present) {
      map['sell_platform'] = Variable<String>(sellPlatform.value);
    }
    if (lotId.present) {
      map['lot_id'] = Variable<String>(lotId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (batteryHealth.present) {
      map['battery_health'] = Variable<int>(batteryHealth.value);
    }
    if (listPriceCents.present) {
      map['list_price_cents'] = Variable<int>(listPriceCents.value);
    }
    if (tradeInCents.present) {
      map['trade_in_cents'] = Variable<int>(tradeInCents.value);
    }
    if (warrantyStatus.present) {
      map['warranty_status'] = Variable<String>(
        $ItemsTable.$converterwarrantyStatus.toSql(warrantyStatus.value),
      );
    }
    if (warrantyStart.present) {
      map['warranty_start'] = Variable<DateTime>(warrantyStart.value);
    }
    if (warrantyEnd.present) {
      map['warranty_end'] = Variable<DateTime>(warrantyEnd.value);
    }
    if (serial.present) {
      map['serial'] = Variable<String>(serial.value);
    }
    if (merchantWarrantyStart.present) {
      map['merchant_warranty_start'] = Variable<DateTime>(
        merchantWarrantyStart.value,
      );
    }
    if (merchantWarrantyEnd.present) {
      map['merchant_warranty_end'] = Variable<DateTime>(
        merchantWarrantyEnd.value,
      );
    }
    if (refundCents.present) {
      map['refund_cents'] = Variable<int>(refundCents.value);
    }
    if (refundReceived.present) {
      map['refund_received'] = Variable<bool>(refundReceived.value);
    }
    if (returnedAt.present) {
      map['returned_at'] = Variable<DateTime>(returnedAt.value);
    }
    if (returnNote.present) {
      map['return_note'] = Variable<String>(returnNote.value);
    }
    if (stockBucket.present) {
      map['stock_bucket'] = Variable<String>(
        $ItemsTable.$converterstockBucket.toSql(stockBucket.value),
      );
    }
    if (intakeStage.present) {
      map['intake_stage'] = Variable<String>(
        $ItemsTable.$converterintakeStage.toSql(intakeStage.value),
      );
    }
    if (firstReviewer.present) {
      map['first_reviewer'] = Variable<String>(firstReviewer.value);
    }
    if (firstReviewedAt.present) {
      map['first_reviewed_at'] = Variable<DateTime>(firstReviewedAt.value);
    }
    if (secondReviewer.present) {
      map['second_reviewer'] = Variable<String>(secondReviewer.value);
    }
    if (secondReviewedAt.present) {
      map['second_reviewed_at'] = Variable<DateTime>(secondReviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('storage: $storage, ')
          ..write('color: $color, ')
          ..write('conditionBought: $conditionBought, ')
          ..write('conditionSold: $conditionSold, ')
          ..write('status: $status, ')
          ..write('sourcePlatform: $sourcePlatform, ')
          ..write('buyDate: $buyDate, ')
          ..write('buyPriceCents: $buyPriceCents, ')
          ..write('sellDate: $sellDate, ')
          ..write('sellPriceCents: $sellPriceCents, ')
          ..write('sellPlatform: $sellPlatform, ')
          ..write('lotId: $lotId, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('batteryHealth: $batteryHealth, ')
          ..write('listPriceCents: $listPriceCents, ')
          ..write('tradeInCents: $tradeInCents, ')
          ..write('warrantyStatus: $warrantyStatus, ')
          ..write('warrantyStart: $warrantyStart, ')
          ..write('warrantyEnd: $warrantyEnd, ')
          ..write('serial: $serial, ')
          ..write('merchantWarrantyStart: $merchantWarrantyStart, ')
          ..write('merchantWarrantyEnd: $merchantWarrantyEnd, ')
          ..write('refundCents: $refundCents, ')
          ..write('refundReceived: $refundReceived, ')
          ..write('returnedAt: $returnedAt, ')
          ..write('returnNote: $returnNote, ')
          ..write('stockBucket: $stockBucket, ')
          ..write('intakeStage: $intakeStage, ')
          ..write('firstReviewer: $firstReviewer, ')
          ..write('firstReviewedAt: $firstReviewedAt, ')
          ..write('secondReviewer: $secondReviewer, ')
          ..write('secondReviewedAt: $secondReviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses with TableInfo<$ExpensesTable, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ExpenseKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ExpenseKind>($ExpensesTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<ExpenseSide, String> side =
      GeneratedColumn<String>(
        'side',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ExpenseSide>($ExpensesTable.$converterside);
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _incurredAtMeta = const VerificationMeta(
    'incurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> incurredAt = GeneratedColumn<DateTime>(
    'incurred_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
    'cycle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    kind,
    side,
    amountCents,
    incurredAt,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    cycleId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Expense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('incurred_at')) {
      context.handle(
        _incurredAtMeta,
        incurredAt.isAcceptableOrUnknown(data['incurred_at']!, _incurredAtMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      kind: $ExpensesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      side: $ExpensesTable.$converterside.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}side'],
        )!,
      ),
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      incurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}incurred_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_id'],
      ),
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }

  static TypeConverter<ExpenseKind, String> $converterkind =
      const ExpenseKindConverter();
  static TypeConverter<ExpenseSide, String> $converterside =
      const ExpenseSideConverter();
}

class Expense extends DataClass implements Insertable<Expense> {
  final String id;
  final String itemId;
  final ExpenseKind kind;
  final ExpenseSide side;
  final int amountCents;
  final DateTime? incurredAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;

  /// 所属成交轮次；null = 商品底价（买入侧费用 / 在库整备 / 迁移前历史费用）。
  ///
  /// 每笔费用必须能回答「这是第几轮花的钱」。为 null 不是「不知道」，
  /// 而是一个明确归属：它计入商品底价，只在最终卖出/报废时结算。
  final String? cycleId;
  const Expense({
    required this.id,
    required this.itemId,
    required this.kind,
    required this.side,
    required this.amountCents,
    this.incurredAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    this.cycleId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    {
      map['kind'] = Variable<String>($ExpensesTable.$converterkind.toSql(kind));
    }
    {
      map['side'] = Variable<String>($ExpensesTable.$converterside.toSql(side));
    }
    map['amount_cents'] = Variable<int>(amountCents);
    if (!nullToAbsent || incurredAt != null) {
      map['incurred_at'] = Variable<DateTime>(incurredAt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    if (!nullToAbsent || cycleId != null) {
      map['cycle_id'] = Variable<String>(cycleId);
    }
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      itemId: Value(itemId),
      kind: Value(kind),
      side: Value(side),
      amountCents: Value(amountCents),
      incurredAt: incurredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(incurredAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      cycleId: cycleId == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleId),
    );
  }

  factory Expense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      kind: serializer.fromJson<ExpenseKind>(json['kind']),
      side: serializer.fromJson<ExpenseSide>(json['side']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      incurredAt: serializer.fromJson<DateTime?>(json['incurredAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      cycleId: serializer.fromJson<String?>(json['cycleId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'kind': serializer.toJson<ExpenseKind>(kind),
      'side': serializer.toJson<ExpenseSide>(side),
      'amountCents': serializer.toJson<int>(amountCents),
      'incurredAt': serializer.toJson<DateTime?>(incurredAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'cycleId': serializer.toJson<String?>(cycleId),
    };
  }

  Expense copyWith({
    String? id,
    String? itemId,
    ExpenseKind? kind,
    ExpenseSide? side,
    int? amountCents,
    Value<DateTime?> incurredAt = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
    Value<String?> cycleId = const Value.absent(),
  }) => Expense(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    kind: kind ?? this.kind,
    side: side ?? this.side,
    amountCents: amountCents ?? this.amountCents,
    incurredAt: incurredAt.present ? incurredAt.value : this.incurredAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    cycleId: cycleId.present ? cycleId.value : this.cycleId,
  );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      kind: data.kind.present ? data.kind.value : this.kind,
      side: data.side.present ? data.side.value : this.side,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      incurredAt: data.incurredAt.present
          ? data.incurredAt.value
          : this.incurredAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('kind: $kind, ')
          ..write('side: $side, ')
          ..write('amountCents: $amountCents, ')
          ..write('incurredAt: $incurredAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('cycleId: $cycleId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    kind,
    side,
    amountCents,
    incurredAt,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    cycleId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.kind == this.kind &&
          other.side == this.side &&
          other.amountCents == this.amountCents &&
          other.incurredAt == this.incurredAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.cycleId == this.cycleId);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<ExpenseKind> kind;
  final Value<ExpenseSide> side;
  final Value<int> amountCents;
  final Value<DateTime?> incurredAt;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<String?> cycleId;
  final Value<int> rowid;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.kind = const Value.absent(),
    this.side = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.incurredAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpensesCompanion.insert({
    required String id,
    required String itemId,
    required ExpenseKind kind,
    required ExpenseSide side,
    required int amountCents,
    this.incurredAt = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.cycleId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       kind = Value(kind),
       side = Value(side),
       amountCents = Value(amountCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<Expense> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<String>? kind,
    Expression<String>? side,
    Expression<int>? amountCents,
    Expression<DateTime>? incurredAt,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<String>? cycleId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (kind != null) 'kind': kind,
      if (side != null) 'side': side,
      if (amountCents != null) 'amount_cents': amountCents,
      if (incurredAt != null) 'incurred_at': incurredAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (cycleId != null) 'cycle_id': cycleId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpensesCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<ExpenseKind>? kind,
    Value<ExpenseSide>? side,
    Value<int>? amountCents,
    Value<DateTime?>? incurredAt,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<String?>? cycleId,
    Value<int>? rowid,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      kind: kind ?? this.kind,
      side: side ?? this.side,
      amountCents: amountCents ?? this.amountCents,
      incurredAt: incurredAt ?? this.incurredAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      cycleId: cycleId ?? this.cycleId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $ExpensesTable.$converterkind.toSql(kind.value),
      );
    }
    if (side.present) {
      map['side'] = Variable<String>(
        $ExpensesTable.$converterside.toSql(side.value),
      );
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (incurredAt.present) {
      map['incurred_at'] = Variable<DateTime>(incurredAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('kind: $kind, ')
          ..write('side: $side, ')
          ..write('amountCents: $amountCents, ')
          ..write('incurredAt: $incurredAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('cycleId: $cycleId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentsTable extends Attachments
    with TableInfo<$AttachmentsTable, Attachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<AttachmentRole, String> role =
      GeneratedColumn<String>(
        'role',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AttachmentRole>($AttachmentsTable.$converterrole);
  static const VerificationMeta _mimeMeta = const VerificationMeta('mime');
  @override
  late final GeneratedColumn<String> mime = GeneratedColumn<String>(
    'mime',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('image/jpeg'),
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbMeta = const VerificationMeta('thumb');
  @override
  late final GeneratedColumn<Uint8List> thumb = GeneratedColumn<Uint8List>(
    'thumb',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _widthMeta = const VerificationMeta('width');
  @override
  late final GeneratedColumn<int> width = GeneratedColumn<int>(
    'width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepKeyMeta = const VerificationMeta(
    'stepKey',
  );
  @override
  late final GeneratedColumn<String> stepKey = GeneratedColumn<String>(
    'step_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<InspectionStage?, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<InspectionStage?>($AttachmentsTable.$converterstagen);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    role,
    mime,
    bytes,
    thumb,
    width,
    height,
    sizeBytes,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    stepKey,
    stage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Attachment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('mime')) {
      context.handle(
        _mimeMeta,
        mime.isAcceptableOrUnknown(data['mime']!, _mimeMeta),
      );
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    if (data.containsKey('thumb')) {
      context.handle(
        _thumbMeta,
        thumb.isAcceptableOrUnknown(data['thumb']!, _thumbMeta),
      );
    }
    if (data.containsKey('width')) {
      context.handle(
        _widthMeta,
        width.isAcceptableOrUnknown(data['width']!, _widthMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('step_key')) {
      context.handle(
        _stepKeyMeta,
        stepKey.isAcceptableOrUnknown(data['step_key']!, _stepKeyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Attachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Attachment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      role: $AttachmentsTable.$converterrole.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}role'],
        )!,
      ),
      mime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime'],
      )!,
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      )!,
      thumb: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}thumb'],
      ),
      width: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}width'],
      ),
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      stepKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step_key'],
      ),
      stage: $AttachmentsTable.$converterstagen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        ),
      ),
    );
  }

  @override
  $AttachmentsTable createAlias(String alias) {
    return $AttachmentsTable(attachedDatabase, alias);
  }

  static TypeConverter<AttachmentRole, String> $converterrole =
      const AttachmentRoleConverter();
  static TypeConverter<InspectionStage, String> $converterstage =
      const InspectionStageConverter();
  static TypeConverter<InspectionStage?, String?> $converterstagen =
      NullAwareTypeConverter.wrap($converterstage);
}

class Attachment extends DataClass implements Insertable<Attachment> {
  final String id;
  final String itemId;
  final AttachmentRole role;
  final String mime;
  final Uint8List bytes;
  final Uint8List? thumb;
  final int? width;
  final int? height;
  final int sizeBytes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;

  /// 验机步骤键；null = 普通图片（现状不变）。
  final String? stepKey;

  /// 属于哪一轮验机；null = 非验机附件。两轮的附件互不覆盖。
  final InspectionStage? stage;
  const Attachment({
    required this.id,
    required this.itemId,
    required this.role,
    required this.mime,
    required this.bytes,
    this.thumb,
    this.width,
    this.height,
    required this.sizeBytes,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    this.stepKey,
    this.stage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    {
      map['role'] = Variable<String>(
        $AttachmentsTable.$converterrole.toSql(role),
      );
    }
    map['mime'] = Variable<String>(mime);
    map['bytes'] = Variable<Uint8List>(bytes);
    if (!nullToAbsent || thumb != null) {
      map['thumb'] = Variable<Uint8List>(thumb);
    }
    if (!nullToAbsent || width != null) {
      map['width'] = Variable<int>(width);
    }
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    if (!nullToAbsent || stepKey != null) {
      map['step_key'] = Variable<String>(stepKey);
    }
    if (!nullToAbsent || stage != null) {
      map['stage'] = Variable<String>(
        $AttachmentsTable.$converterstagen.toSql(stage),
      );
    }
    return map;
  }

  AttachmentsCompanion toCompanion(bool nullToAbsent) {
    return AttachmentsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      role: Value(role),
      mime: Value(mime),
      bytes: Value(bytes),
      thumb: thumb == null && nullToAbsent
          ? const Value.absent()
          : Value(thumb),
      width: width == null && nullToAbsent
          ? const Value.absent()
          : Value(width),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      sizeBytes: Value(sizeBytes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      stepKey: stepKey == null && nullToAbsent
          ? const Value.absent()
          : Value(stepKey),
      stage: stage == null && nullToAbsent
          ? const Value.absent()
          : Value(stage),
    );
  }

  factory Attachment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Attachment(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      role: serializer.fromJson<AttachmentRole>(json['role']),
      mime: serializer.fromJson<String>(json['mime']),
      bytes: serializer.fromJson<Uint8List>(json['bytes']),
      thumb: serializer.fromJson<Uint8List?>(json['thumb']),
      width: serializer.fromJson<int?>(json['width']),
      height: serializer.fromJson<int?>(json['height']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      stepKey: serializer.fromJson<String?>(json['stepKey']),
      stage: serializer.fromJson<InspectionStage?>(json['stage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'role': serializer.toJson<AttachmentRole>(role),
      'mime': serializer.toJson<String>(mime),
      'bytes': serializer.toJson<Uint8List>(bytes),
      'thumb': serializer.toJson<Uint8List?>(thumb),
      'width': serializer.toJson<int?>(width),
      'height': serializer.toJson<int?>(height),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'stepKey': serializer.toJson<String?>(stepKey),
      'stage': serializer.toJson<InspectionStage?>(stage),
    };
  }

  Attachment copyWith({
    String? id,
    String? itemId,
    AttachmentRole? role,
    String? mime,
    Uint8List? bytes,
    Value<Uint8List?> thumb = const Value.absent(),
    Value<int?> width = const Value.absent(),
    Value<int?> height = const Value.absent(),
    int? sizeBytes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
    Value<String?> stepKey = const Value.absent(),
    Value<InspectionStage?> stage = const Value.absent(),
  }) => Attachment(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    role: role ?? this.role,
    mime: mime ?? this.mime,
    bytes: bytes ?? this.bytes,
    thumb: thumb.present ? thumb.value : this.thumb,
    width: width.present ? width.value : this.width,
    height: height.present ? height.value : this.height,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    stepKey: stepKey.present ? stepKey.value : this.stepKey,
    stage: stage.present ? stage.value : this.stage,
  );
  Attachment copyWithCompanion(AttachmentsCompanion data) {
    return Attachment(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      role: data.role.present ? data.role.value : this.role,
      mime: data.mime.present ? data.mime.value : this.mime,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      thumb: data.thumb.present ? data.thumb.value : this.thumb,
      width: data.width.present ? data.width.value : this.width,
      height: data.height.present ? data.height.value : this.height,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      stepKey: data.stepKey.present ? data.stepKey.value : this.stepKey,
      stage: data.stage.present ? data.stage.value : this.stage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Attachment(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('role: $role, ')
          ..write('mime: $mime, ')
          ..write('bytes: $bytes, ')
          ..write('thumb: $thumb, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('stepKey: $stepKey, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    role,
    mime,
    $driftBlobEquality.hash(bytes),
    $driftBlobEquality.hash(thumb),
    width,
    height,
    sizeBytes,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    stepKey,
    stage,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Attachment &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.role == this.role &&
          other.mime == this.mime &&
          $driftBlobEquality.equals(other.bytes, this.bytes) &&
          $driftBlobEquality.equals(other.thumb, this.thumb) &&
          other.width == this.width &&
          other.height == this.height &&
          other.sizeBytes == this.sizeBytes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.stepKey == this.stepKey &&
          other.stage == this.stage);
}

class AttachmentsCompanion extends UpdateCompanion<Attachment> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<AttachmentRole> role;
  final Value<String> mime;
  final Value<Uint8List> bytes;
  final Value<Uint8List?> thumb;
  final Value<int?> width;
  final Value<int?> height;
  final Value<int> sizeBytes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<String?> stepKey;
  final Value<InspectionStage?> stage;
  final Value<int> rowid;
  const AttachmentsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.role = const Value.absent(),
    this.mime = const Value.absent(),
    this.bytes = const Value.absent(),
    this.thumb = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.stepKey = const Value.absent(),
    this.stage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentsCompanion.insert({
    required String id,
    required String itemId,
    required AttachmentRole role,
    this.mime = const Value.absent(),
    required Uint8List bytes,
    this.thumb = const Value.absent(),
    this.width = const Value.absent(),
    this.height = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.stepKey = const Value.absent(),
    this.stage = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       role = Value(role),
       bytes = Value(bytes),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<Attachment> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<String>? role,
    Expression<String>? mime,
    Expression<Uint8List>? bytes,
    Expression<Uint8List>? thumb,
    Expression<int>? width,
    Expression<int>? height,
    Expression<int>? sizeBytes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<String>? stepKey,
    Expression<String>? stage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (role != null) 'role': role,
      if (mime != null) 'mime': mime,
      if (bytes != null) 'bytes': bytes,
      if (thumb != null) 'thumb': thumb,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (stepKey != null) 'step_key': stepKey,
      if (stage != null) 'stage': stage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<AttachmentRole>? role,
    Value<String>? mime,
    Value<Uint8List>? bytes,
    Value<Uint8List?>? thumb,
    Value<int?>? width,
    Value<int?>? height,
    Value<int>? sizeBytes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<String?>? stepKey,
    Value<InspectionStage?>? stage,
    Value<int>? rowid,
  }) {
    return AttachmentsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      role: role ?? this.role,
      mime: mime ?? this.mime,
      bytes: bytes ?? this.bytes,
      thumb: thumb ?? this.thumb,
      width: width ?? this.width,
      height: height ?? this.height,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      stepKey: stepKey ?? this.stepKey,
      stage: stage ?? this.stage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(
        $AttachmentsTable.$converterrole.toSql(role.value),
      );
    }
    if (mime.present) {
      map['mime'] = Variable<String>(mime.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (thumb.present) {
      map['thumb'] = Variable<Uint8List>(thumb.value);
    }
    if (width.present) {
      map['width'] = Variable<int>(width.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (stepKey.present) {
      map['step_key'] = Variable<String>(stepKey.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $AttachmentsTable.$converterstagen.toSql(stage.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('role: $role, ')
          ..write('mime: $mime, ')
          ..write('bytes: $bytes, ')
          ..write('thumb: $thumb, ')
          ..write('width: $width, ')
          ..write('height: $height, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('stepKey: $stepKey, ')
          ..write('stage: $stage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStatesTable extends SyncStates
    with TableInfo<$SyncStatesTable, SyncState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _peerIdMeta = const VerificationMeta('peerId');
  @override
  late final GeneratedColumn<String> peerId = GeneratedColumn<String>(
    'peer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerNameMeta = const VerificationMeta(
    'peerName',
  );
  @override
  late final GeneratedColumn<String> peerName = GeneratedColumn<String>(
    'peer_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPullAtMeta = const VerificationMeta(
    'lastPullAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPullAt = GeneratedColumn<DateTime>(
    'last_pull_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPushAtMeta = const VerificationMeta(
    'lastPushAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastPushAt = GeneratedColumn<DateTime>(
    'last_push_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pairedAtMeta = const VerificationMeta(
    'pairedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pairedAt = GeneratedColumn<DateTime>(
    'paired_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerTokenMeta = const VerificationMeta(
    'peerToken',
  );
  @override
  late final GeneratedColumn<String> peerToken = GeneratedColumn<String>(
    'peer_token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _peerHostMeta = const VerificationMeta(
    'peerHost',
  );
  @override
  late final GeneratedColumn<String> peerHost = GeneratedColumn<String>(
    'peer_host',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _peerPortMeta = const VerificationMeta(
    'peerPort',
  );
  @override
  late final GeneratedColumn<int> peerPort = GeneratedColumn<int>(
    'peer_port',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncAtMeta = const VerificationMeta(
    'lastSyncAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncAt = GeneratedColumn<DateTime>(
    'last_sync_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoSyncMeta = const VerificationMeta(
    'autoSync',
  );
  @override
  late final GeneratedColumn<int> autoSync = GeneratedColumn<int>(
    'auto_sync',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    peerId,
    peerName,
    lastPullAt,
    lastPushAt,
    pairedAt,
    peerToken,
    peerHost,
    peerPort,
    lastSyncAt,
    autoSync,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('peer_id')) {
      context.handle(
        _peerIdMeta,
        peerId.isAcceptableOrUnknown(data['peer_id']!, _peerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_peerIdMeta);
    }
    if (data.containsKey('peer_name')) {
      context.handle(
        _peerNameMeta,
        peerName.isAcceptableOrUnknown(data['peer_name']!, _peerNameMeta),
      );
    }
    if (data.containsKey('last_pull_at')) {
      context.handle(
        _lastPullAtMeta,
        lastPullAt.isAcceptableOrUnknown(
          data['last_pull_at']!,
          _lastPullAtMeta,
        ),
      );
    }
    if (data.containsKey('last_push_at')) {
      context.handle(
        _lastPushAtMeta,
        lastPushAt.isAcceptableOrUnknown(
          data['last_push_at']!,
          _lastPushAtMeta,
        ),
      );
    }
    if (data.containsKey('paired_at')) {
      context.handle(
        _pairedAtMeta,
        pairedAt.isAcceptableOrUnknown(data['paired_at']!, _pairedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_pairedAtMeta);
    }
    if (data.containsKey('peer_token')) {
      context.handle(
        _peerTokenMeta,
        peerToken.isAcceptableOrUnknown(data['peer_token']!, _peerTokenMeta),
      );
    }
    if (data.containsKey('peer_host')) {
      context.handle(
        _peerHostMeta,
        peerHost.isAcceptableOrUnknown(data['peer_host']!, _peerHostMeta),
      );
    }
    if (data.containsKey('peer_port')) {
      context.handle(
        _peerPortMeta,
        peerPort.isAcceptableOrUnknown(data['peer_port']!, _peerPortMeta),
      );
    }
    if (data.containsKey('last_sync_at')) {
      context.handle(
        _lastSyncAtMeta,
        lastSyncAt.isAcceptableOrUnknown(
          data['last_sync_at']!,
          _lastSyncAtMeta,
        ),
      );
    }
    if (data.containsKey('auto_sync')) {
      context.handle(
        _autoSyncMeta,
        autoSync.isAcceptableOrUnknown(data['auto_sync']!, _autoSyncMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {peerId};
  @override
  SyncState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncState(
      peerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_id'],
      )!,
      peerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_name'],
      ),
      lastPullAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_pull_at'],
      ),
      lastPushAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_push_at'],
      ),
      pairedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paired_at'],
      )!,
      peerToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_token'],
      ),
      peerHost: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_host'],
      ),
      peerPort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}peer_port'],
      ),
      lastSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_sync_at'],
      ),
      autoSync: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}auto_sync'],
      )!,
    );
  }

  @override
  $SyncStatesTable createAlias(String alias) {
    return $SyncStatesTable(attachedDatabase, alias);
  }
}

class SyncState extends DataClass implements Insertable<SyncState> {
  final String peerId;
  final String? peerName;
  final DateTime? lastPullAt;
  final DateTime? lastPushAt;
  final DateTime pairedAt;

  /// 配对时对端签发的 Bearer 凭证。持久化它，重启后才能自动同步
  /// —— 只放内存的话，进程一退出旧 token 就全失效，自动同步永远失败。
  final String? peerToken;

  /// 对端地址与端口，自动同步时直接拿来 ping，不用再问用户。
  final String? peerHost;
  final int? peerPort;

  /// 上次**成功**同步完成的时刻。冲突判据（「同步之后两边都改过」）靠它。
  final DateTime? lastSyncAt;

  /// 是否在启动时自动连这台对端：1 开（默认）、0 关。
  final int autoSync;
  const SyncState({
    required this.peerId,
    this.peerName,
    this.lastPullAt,
    this.lastPushAt,
    required this.pairedAt,
    this.peerToken,
    this.peerHost,
    this.peerPort,
    this.lastSyncAt,
    required this.autoSync,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['peer_id'] = Variable<String>(peerId);
    if (!nullToAbsent || peerName != null) {
      map['peer_name'] = Variable<String>(peerName);
    }
    if (!nullToAbsent || lastPullAt != null) {
      map['last_pull_at'] = Variable<DateTime>(lastPullAt);
    }
    if (!nullToAbsent || lastPushAt != null) {
      map['last_push_at'] = Variable<DateTime>(lastPushAt);
    }
    map['paired_at'] = Variable<DateTime>(pairedAt);
    if (!nullToAbsent || peerToken != null) {
      map['peer_token'] = Variable<String>(peerToken);
    }
    if (!nullToAbsent || peerHost != null) {
      map['peer_host'] = Variable<String>(peerHost);
    }
    if (!nullToAbsent || peerPort != null) {
      map['peer_port'] = Variable<int>(peerPort);
    }
    if (!nullToAbsent || lastSyncAt != null) {
      map['last_sync_at'] = Variable<DateTime>(lastSyncAt);
    }
    map['auto_sync'] = Variable<int>(autoSync);
    return map;
  }

  SyncStatesCompanion toCompanion(bool nullToAbsent) {
    return SyncStatesCompanion(
      peerId: Value(peerId),
      peerName: peerName == null && nullToAbsent
          ? const Value.absent()
          : Value(peerName),
      lastPullAt: lastPullAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPullAt),
      lastPushAt: lastPushAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPushAt),
      pairedAt: Value(pairedAt),
      peerToken: peerToken == null && nullToAbsent
          ? const Value.absent()
          : Value(peerToken),
      peerHost: peerHost == null && nullToAbsent
          ? const Value.absent()
          : Value(peerHost),
      peerPort: peerPort == null && nullToAbsent
          ? const Value.absent()
          : Value(peerPort),
      lastSyncAt: lastSyncAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncAt),
      autoSync: Value(autoSync),
    );
  }

  factory SyncState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncState(
      peerId: serializer.fromJson<String>(json['peerId']),
      peerName: serializer.fromJson<String?>(json['peerName']),
      lastPullAt: serializer.fromJson<DateTime?>(json['lastPullAt']),
      lastPushAt: serializer.fromJson<DateTime?>(json['lastPushAt']),
      pairedAt: serializer.fromJson<DateTime>(json['pairedAt']),
      peerToken: serializer.fromJson<String?>(json['peerToken']),
      peerHost: serializer.fromJson<String?>(json['peerHost']),
      peerPort: serializer.fromJson<int?>(json['peerPort']),
      lastSyncAt: serializer.fromJson<DateTime?>(json['lastSyncAt']),
      autoSync: serializer.fromJson<int>(json['autoSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'peerId': serializer.toJson<String>(peerId),
      'peerName': serializer.toJson<String?>(peerName),
      'lastPullAt': serializer.toJson<DateTime?>(lastPullAt),
      'lastPushAt': serializer.toJson<DateTime?>(lastPushAt),
      'pairedAt': serializer.toJson<DateTime>(pairedAt),
      'peerToken': serializer.toJson<String?>(peerToken),
      'peerHost': serializer.toJson<String?>(peerHost),
      'peerPort': serializer.toJson<int?>(peerPort),
      'lastSyncAt': serializer.toJson<DateTime?>(lastSyncAt),
      'autoSync': serializer.toJson<int>(autoSync),
    };
  }

  SyncState copyWith({
    String? peerId,
    Value<String?> peerName = const Value.absent(),
    Value<DateTime?> lastPullAt = const Value.absent(),
    Value<DateTime?> lastPushAt = const Value.absent(),
    DateTime? pairedAt,
    Value<String?> peerToken = const Value.absent(),
    Value<String?> peerHost = const Value.absent(),
    Value<int?> peerPort = const Value.absent(),
    Value<DateTime?> lastSyncAt = const Value.absent(),
    int? autoSync,
  }) => SyncState(
    peerId: peerId ?? this.peerId,
    peerName: peerName.present ? peerName.value : this.peerName,
    lastPullAt: lastPullAt.present ? lastPullAt.value : this.lastPullAt,
    lastPushAt: lastPushAt.present ? lastPushAt.value : this.lastPushAt,
    pairedAt: pairedAt ?? this.pairedAt,
    peerToken: peerToken.present ? peerToken.value : this.peerToken,
    peerHost: peerHost.present ? peerHost.value : this.peerHost,
    peerPort: peerPort.present ? peerPort.value : this.peerPort,
    lastSyncAt: lastSyncAt.present ? lastSyncAt.value : this.lastSyncAt,
    autoSync: autoSync ?? this.autoSync,
  );
  SyncState copyWithCompanion(SyncStatesCompanion data) {
    return SyncState(
      peerId: data.peerId.present ? data.peerId.value : this.peerId,
      peerName: data.peerName.present ? data.peerName.value : this.peerName,
      lastPullAt: data.lastPullAt.present
          ? data.lastPullAt.value
          : this.lastPullAt,
      lastPushAt: data.lastPushAt.present
          ? data.lastPushAt.value
          : this.lastPushAt,
      pairedAt: data.pairedAt.present ? data.pairedAt.value : this.pairedAt,
      peerToken: data.peerToken.present ? data.peerToken.value : this.peerToken,
      peerHost: data.peerHost.present ? data.peerHost.value : this.peerHost,
      peerPort: data.peerPort.present ? data.peerPort.value : this.peerPort,
      lastSyncAt: data.lastSyncAt.present
          ? data.lastSyncAt.value
          : this.lastSyncAt,
      autoSync: data.autoSync.present ? data.autoSync.value : this.autoSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncState(')
          ..write('peerId: $peerId, ')
          ..write('peerName: $peerName, ')
          ..write('lastPullAt: $lastPullAt, ')
          ..write('lastPushAt: $lastPushAt, ')
          ..write('pairedAt: $pairedAt, ')
          ..write('peerToken: $peerToken, ')
          ..write('peerHost: $peerHost, ')
          ..write('peerPort: $peerPort, ')
          ..write('lastSyncAt: $lastSyncAt, ')
          ..write('autoSync: $autoSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    peerId,
    peerName,
    lastPullAt,
    lastPushAt,
    pairedAt,
    peerToken,
    peerHost,
    peerPort,
    lastSyncAt,
    autoSync,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncState &&
          other.peerId == this.peerId &&
          other.peerName == this.peerName &&
          other.lastPullAt == this.lastPullAt &&
          other.lastPushAt == this.lastPushAt &&
          other.pairedAt == this.pairedAt &&
          other.peerToken == this.peerToken &&
          other.peerHost == this.peerHost &&
          other.peerPort == this.peerPort &&
          other.lastSyncAt == this.lastSyncAt &&
          other.autoSync == this.autoSync);
}

class SyncStatesCompanion extends UpdateCompanion<SyncState> {
  final Value<String> peerId;
  final Value<String?> peerName;
  final Value<DateTime?> lastPullAt;
  final Value<DateTime?> lastPushAt;
  final Value<DateTime> pairedAt;
  final Value<String?> peerToken;
  final Value<String?> peerHost;
  final Value<int?> peerPort;
  final Value<DateTime?> lastSyncAt;
  final Value<int> autoSync;
  final Value<int> rowid;
  const SyncStatesCompanion({
    this.peerId = const Value.absent(),
    this.peerName = const Value.absent(),
    this.lastPullAt = const Value.absent(),
    this.lastPushAt = const Value.absent(),
    this.pairedAt = const Value.absent(),
    this.peerToken = const Value.absent(),
    this.peerHost = const Value.absent(),
    this.peerPort = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
    this.autoSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStatesCompanion.insert({
    required String peerId,
    this.peerName = const Value.absent(),
    this.lastPullAt = const Value.absent(),
    this.lastPushAt = const Value.absent(),
    required DateTime pairedAt,
    this.peerToken = const Value.absent(),
    this.peerHost = const Value.absent(),
    this.peerPort = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
    this.autoSync = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : peerId = Value(peerId),
       pairedAt = Value(pairedAt);
  static Insertable<SyncState> custom({
    Expression<String>? peerId,
    Expression<String>? peerName,
    Expression<DateTime>? lastPullAt,
    Expression<DateTime>? lastPushAt,
    Expression<DateTime>? pairedAt,
    Expression<String>? peerToken,
    Expression<String>? peerHost,
    Expression<int>? peerPort,
    Expression<DateTime>? lastSyncAt,
    Expression<int>? autoSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (peerId != null) 'peer_id': peerId,
      if (peerName != null) 'peer_name': peerName,
      if (lastPullAt != null) 'last_pull_at': lastPullAt,
      if (lastPushAt != null) 'last_push_at': lastPushAt,
      if (pairedAt != null) 'paired_at': pairedAt,
      if (peerToken != null) 'peer_token': peerToken,
      if (peerHost != null) 'peer_host': peerHost,
      if (peerPort != null) 'peer_port': peerPort,
      if (lastSyncAt != null) 'last_sync_at': lastSyncAt,
      if (autoSync != null) 'auto_sync': autoSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStatesCompanion copyWith({
    Value<String>? peerId,
    Value<String?>? peerName,
    Value<DateTime?>? lastPullAt,
    Value<DateTime?>? lastPushAt,
    Value<DateTime>? pairedAt,
    Value<String?>? peerToken,
    Value<String?>? peerHost,
    Value<int?>? peerPort,
    Value<DateTime?>? lastSyncAt,
    Value<int>? autoSync,
    Value<int>? rowid,
  }) {
    return SyncStatesCompanion(
      peerId: peerId ?? this.peerId,
      peerName: peerName ?? this.peerName,
      lastPullAt: lastPullAt ?? this.lastPullAt,
      lastPushAt: lastPushAt ?? this.lastPushAt,
      pairedAt: pairedAt ?? this.pairedAt,
      peerToken: peerToken ?? this.peerToken,
      peerHost: peerHost ?? this.peerHost,
      peerPort: peerPort ?? this.peerPort,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      autoSync: autoSync ?? this.autoSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (peerId.present) {
      map['peer_id'] = Variable<String>(peerId.value);
    }
    if (peerName.present) {
      map['peer_name'] = Variable<String>(peerName.value);
    }
    if (lastPullAt.present) {
      map['last_pull_at'] = Variable<DateTime>(lastPullAt.value);
    }
    if (lastPushAt.present) {
      map['last_push_at'] = Variable<DateTime>(lastPushAt.value);
    }
    if (pairedAt.present) {
      map['paired_at'] = Variable<DateTime>(pairedAt.value);
    }
    if (peerToken.present) {
      map['peer_token'] = Variable<String>(peerToken.value);
    }
    if (peerHost.present) {
      map['peer_host'] = Variable<String>(peerHost.value);
    }
    if (peerPort.present) {
      map['peer_port'] = Variable<int>(peerPort.value);
    }
    if (lastSyncAt.present) {
      map['last_sync_at'] = Variable<DateTime>(lastSyncAt.value);
    }
    if (autoSync.present) {
      map['auto_sync'] = Variable<int>(autoSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStatesCompanion(')
          ..write('peerId: $peerId, ')
          ..write('peerName: $peerName, ')
          ..write('lastPullAt: $lastPullAt, ')
          ..write('lastPushAt: $lastPushAt, ')
          ..write('pairedAt: $pairedAt, ')
          ..write('peerToken: $peerToken, ')
          ..write('peerHost: $peerHost, ')
          ..write('peerPort: $peerPort, ')
          ..write('lastSyncAt: $lastSyncAt, ')
          ..write('autoSync: $autoSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalDevicesTable extends LocalDevices
    with TableInfo<$LocalDevicesTable, LocalDevice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('light'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, themeMode, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalDevice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalDevice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalDevice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalDevicesTable createAlias(String alias) {
    return $LocalDevicesTable(attachedDatabase, alias);
  }
}

class LocalDevice extends DataClass implements Insertable<LocalDevice> {
  final String id;
  final String name;

  /// 主题偏好：`light` / `dark` / `system`，缺省亮色。
  ///
  /// 放在这张表而不是 [SyncStates]：主题是**设备本地偏好**，
  /// 电脑上想用深色不代表手机上也要深色，不该跟着同步跑。
  final String themeMode;
  final DateTime createdAt;
  const LocalDevice({
    required this.id,
    required this.name,
    required this.themeMode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['theme_mode'] = Variable<String>(themeMode);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalDevicesCompanion toCompanion(bool nullToAbsent) {
    return LocalDevicesCompanion(
      id: Value(id),
      name: Value(name),
      themeMode: Value(themeMode),
      createdAt: Value(createdAt),
    );
  }

  factory LocalDevice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalDevice(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'themeMode': serializer.toJson<String>(themeMode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalDevice copyWith({
    String? id,
    String? name,
    String? themeMode,
    DateTime? createdAt,
  }) => LocalDevice(
    id: id ?? this.id,
    name: name ?? this.name,
    themeMode: themeMode ?? this.themeMode,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalDevice copyWithCompanion(LocalDevicesCompanion data) {
    return LocalDevice(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalDevice(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('themeMode: $themeMode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, themeMode, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalDevice &&
          other.id == this.id &&
          other.name == this.name &&
          other.themeMode == this.themeMode &&
          other.createdAt == this.createdAt);
}

class LocalDevicesCompanion extends UpdateCompanion<LocalDevice> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> themeMode;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LocalDevicesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDevicesCompanion.insert({
    required String id,
    required String name,
    this.themeMode = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<LocalDevice> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? themeMode,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (themeMode != null) 'theme_mode': themeMode,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDevicesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? themeMode,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalDevicesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      themeMode: themeMode ?? this.themeMode,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDevicesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('themeMode: $themeMode, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DictEntriesTable extends DictEntries
    with TableInfo<$DictEntriesTable, DictEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DictEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _builtInMeta = const VerificationMeta(
    'builtIn',
  );
  @override
  late final GeneratedColumn<int> builtIn = GeneratedColumn<int>(
    'built_in',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    label,
    parentId,
    sortOrder,
    builtIn,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dict_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DictEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('built_in')) {
      context.handle(
        _builtInMeta,
        builtIn.isAcceptableOrUnknown(data['built_in']!, _builtInMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DictEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DictEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      builtIn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}built_in'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
    );
  }

  @override
  $DictEntriesTable createAlias(String alias) {
    return $DictEntriesTable(attachedDatabase, alias);
  }
}

class DictEntry extends DataClass implements Insertable<DictEntry> {
  final String id;
  final String kind;
  final String label;
  final String? parentId;
  final int sortOrder;
  final int builtIn;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;
  const DictEntry({
    required this.id,
    required this.kind,
    required this.label,
    this.parentId,
    required this.sortOrder,
    required this.builtIn,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    map['built_in'] = Variable<int>(builtIn);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    return map;
  }

  DictEntriesCompanion toCompanion(bool nullToAbsent) {
    return DictEntriesCompanion(
      id: Value(id),
      kind: Value(kind),
      label: Value(label),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      sortOrder: Value(sortOrder),
      builtIn: Value(builtIn),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
    );
  }

  factory DictEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DictEntry(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      label: serializer.fromJson<String>(json['label']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      builtIn: serializer.fromJson<int>(json['builtIn']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'label': serializer.toJson<String>(label),
      'parentId': serializer.toJson<String?>(parentId),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'builtIn': serializer.toJson<int>(builtIn),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
    };
  }

  DictEntry copyWith({
    String? id,
    String? kind,
    String? label,
    Value<String?> parentId = const Value.absent(),
    int? sortOrder,
    int? builtIn,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
  }) => DictEntry(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    label: label ?? this.label,
    parentId: parentId.present ? parentId.value : this.parentId,
    sortOrder: sortOrder ?? this.sortOrder,
    builtIn: builtIn ?? this.builtIn,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
  );
  DictEntry copyWithCompanion(DictEntriesCompanion data) {
    return DictEntry(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      label: data.label.present ? data.label.value : this.label,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      builtIn: data.builtIn.present ? data.builtIn.value : this.builtIn,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DictEntry(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('builtIn: $builtIn, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    label,
    parentId,
    sortOrder,
    builtIn,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DictEntry &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.label == this.label &&
          other.parentId == this.parentId &&
          other.sortOrder == this.sortOrder &&
          other.builtIn == this.builtIn &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId);
}

class DictEntriesCompanion extends UpdateCompanion<DictEntry> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> label;
  final Value<String?> parentId;
  final Value<int> sortOrder;
  final Value<int> builtIn;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<int> rowid;
  const DictEntriesCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.label = const Value.absent(),
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.builtIn = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DictEntriesCompanion.insert({
    required String id,
    required String kind,
    required String label,
    this.parentId = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.builtIn = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       label = Value(label),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<DictEntry> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? label,
    Expression<String>? parentId,
    Expression<int>? sortOrder,
    Expression<int>? builtIn,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (label != null) 'label': label,
      if (parentId != null) 'parent_id': parentId,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (builtIn != null) 'built_in': builtIn,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DictEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? label,
    Value<String?>? parentId,
    Value<int>? sortOrder,
    Value<int>? builtIn,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<int>? rowid,
  }) {
    return DictEntriesCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      parentId: parentId ?? this.parentId,
      sortOrder: sortOrder ?? this.sortOrder,
      builtIn: builtIn ?? this.builtIn,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (builtIn.present) {
      map['built_in'] = Variable<int>(builtIn.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DictEntriesCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('parentId: $parentId, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('builtIn: $builtIn, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OperatingCostsTable extends OperatingCosts
    with TableInfo<$OperatingCostsTable, OperatingCost> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperatingCostsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spentAtMeta = const VerificationMeta(
    'spentAt',
  );
  @override
  late final GeneratedColumn<DateTime> spentAt = GeneratedColumn<DateTime>(
    'spent_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    spentAt,
    kind,
    amountCents,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operating_costs';
  @override
  VerificationContext validateIntegrity(
    Insertable<OperatingCost> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('spent_at')) {
      context.handle(
        _spentAtMeta,
        spentAt.isAcceptableOrUnknown(data['spent_at']!, _spentAtMeta),
      );
    } else if (isInserting) {
      context.missing(_spentAtMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OperatingCost map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OperatingCost(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      spentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}spent_at'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
    );
  }

  @override
  $OperatingCostsTable createAlias(String alias) {
    return $OperatingCostsTable(attachedDatabase, alias);
  }
}

class OperatingCost extends DataClass implements Insertable<OperatingCost> {
  final String id;

  /// 发生日期。看板按它做时间筛选，必填（默认今天）。
  final DateTime spentAt;

  /// 类别文本快照，来自字典 `dict_entries.kind = 'operating'`。
  ///
  /// 存文本不存外键，和商品表的品牌/分类一致：字典改名不回写历史。
  final String kind;
  final int amountCents;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;
  const OperatingCost({
    required this.id,
    required this.spentAt,
    required this.kind,
    required this.amountCents,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['spent_at'] = Variable<DateTime>(spentAt);
    map['kind'] = Variable<String>(kind);
    map['amount_cents'] = Variable<int>(amountCents);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    return map;
  }

  OperatingCostsCompanion toCompanion(bool nullToAbsent) {
    return OperatingCostsCompanion(
      id: Value(id),
      spentAt: Value(spentAt),
      kind: Value(kind),
      amountCents: Value(amountCents),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
    );
  }

  factory OperatingCost.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OperatingCost(
      id: serializer.fromJson<String>(json['id']),
      spentAt: serializer.fromJson<DateTime>(json['spentAt']),
      kind: serializer.fromJson<String>(json['kind']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'spentAt': serializer.toJson<DateTime>(spentAt),
      'kind': serializer.toJson<String>(kind),
      'amountCents': serializer.toJson<int>(amountCents),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
    };
  }

  OperatingCost copyWith({
    String? id,
    DateTime? spentAt,
    String? kind,
    int? amountCents,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
  }) => OperatingCost(
    id: id ?? this.id,
    spentAt: spentAt ?? this.spentAt,
    kind: kind ?? this.kind,
    amountCents: amountCents ?? this.amountCents,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
  );
  OperatingCost copyWithCompanion(OperatingCostsCompanion data) {
    return OperatingCost(
      id: data.id.present ? data.id.value : this.id,
      spentAt: data.spentAt.present ? data.spentAt.value : this.spentAt,
      kind: data.kind.present ? data.kind.value : this.kind,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OperatingCost(')
          ..write('id: $id, ')
          ..write('spentAt: $spentAt, ')
          ..write('kind: $kind, ')
          ..write('amountCents: $amountCents, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    spentAt,
    kind,
    amountCents,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OperatingCost &&
          other.id == this.id &&
          other.spentAt == this.spentAt &&
          other.kind == this.kind &&
          other.amountCents == this.amountCents &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId);
}

class OperatingCostsCompanion extends UpdateCompanion<OperatingCost> {
  final Value<String> id;
  final Value<DateTime> spentAt;
  final Value<String> kind;
  final Value<int> amountCents;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<int> rowid;
  const OperatingCostsCompanion({
    this.id = const Value.absent(),
    this.spentAt = const Value.absent(),
    this.kind = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OperatingCostsCompanion.insert({
    required String id,
    required DateTime spentAt,
    required String kind,
    required int amountCents,
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       spentAt = Value(spentAt),
       kind = Value(kind),
       amountCents = Value(amountCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<OperatingCost> custom({
    Expression<String>? id,
    Expression<DateTime>? spentAt,
    Expression<String>? kind,
    Expression<int>? amountCents,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (spentAt != null) 'spent_at': spentAt,
      if (kind != null) 'kind': kind,
      if (amountCents != null) 'amount_cents': amountCents,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OperatingCostsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? spentAt,
    Value<String>? kind,
    Value<int>? amountCents,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<int>? rowid,
  }) {
    return OperatingCostsCompanion(
      id: id ?? this.id,
      spentAt: spentAt ?? this.spentAt,
      kind: kind ?? this.kind,
      amountCents: amountCents ?? this.amountCents,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (spentAt.present) {
      map['spent_at'] = Variable<DateTime>(spentAt.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperatingCostsCompanion(')
          ..write('id: $id, ')
          ..write('spentAt: $spentAt, ')
          ..write('kind: $kind, ')
          ..write('amountCents: $amountCents, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AfterSalesTable extends AfterSales
    with TableInfo<$AfterSalesTable, AfterSale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AfterSalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _happenedAtMeta = const VerificationMeta(
    'happenedAt',
  );
  @override
  late final GeneratedColumn<DateTime> happenedAt = GeneratedColumn<DateTime>(
    'happened_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
    'cycle_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    kind,
    amountCents,
    happenedAt,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    cycleId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'after_sales';
  @override
  VerificationContext validateIntegrity(
    Insertable<AfterSale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('happened_at')) {
      context.handle(
        _happenedAtMeta,
        happenedAt.isAcceptableOrUnknown(data['happened_at']!, _happenedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_happenedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AfterSale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AfterSale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      happenedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}happened_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_id'],
      ),
    );
  }

  @override
  $AfterSalesTable createAlias(String alias) {
    return $AfterSalesTable(attachedDatabase, alias);
  }
}

class AfterSale extends DataClass implements Insertable<AfterSale> {
  final String id;
  final String itemId;

  /// 维修 / 赠送 / 其他，存文本快照。
  final String kind;
  final int amountCents;
  final DateTime happenedAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;

  /// 所属成交轮次；null = 商品底价（在库 / 在架整备）。
  final String? cycleId;
  const AfterSale({
    required this.id,
    required this.itemId,
    required this.kind,
    required this.amountCents,
    required this.happenedAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
    this.cycleId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    map['kind'] = Variable<String>(kind);
    map['amount_cents'] = Variable<int>(amountCents);
    map['happened_at'] = Variable<DateTime>(happenedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    if (!nullToAbsent || cycleId != null) {
      map['cycle_id'] = Variable<String>(cycleId);
    }
    return map;
  }

  AfterSalesCompanion toCompanion(bool nullToAbsent) {
    return AfterSalesCompanion(
      id: Value(id),
      itemId: Value(itemId),
      kind: Value(kind),
      amountCents: Value(amountCents),
      happenedAt: Value(happenedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
      cycleId: cycleId == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleId),
    );
  }

  factory AfterSale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AfterSale(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      kind: serializer.fromJson<String>(json['kind']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      happenedAt: serializer.fromJson<DateTime>(json['happenedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      cycleId: serializer.fromJson<String?>(json['cycleId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'kind': serializer.toJson<String>(kind),
      'amountCents': serializer.toJson<int>(amountCents),
      'happenedAt': serializer.toJson<DateTime>(happenedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
      'cycleId': serializer.toJson<String?>(cycleId),
    };
  }

  AfterSale copyWith({
    String? id,
    String? itemId,
    String? kind,
    int? amountCents,
    DateTime? happenedAt,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
    Value<String?> cycleId = const Value.absent(),
  }) => AfterSale(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    kind: kind ?? this.kind,
    amountCents: amountCents ?? this.amountCents,
    happenedAt: happenedAt ?? this.happenedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
    cycleId: cycleId.present ? cycleId.value : this.cycleId,
  );
  AfterSale copyWithCompanion(AfterSalesCompanion data) {
    return AfterSale(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      kind: data.kind.present ? data.kind.value : this.kind,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      happenedAt: data.happenedAt.present
          ? data.happenedAt.value
          : this.happenedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AfterSale(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('kind: $kind, ')
          ..write('amountCents: $amountCents, ')
          ..write('happenedAt: $happenedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('cycleId: $cycleId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    kind,
    amountCents,
    happenedAt,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
    cycleId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AfterSale &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.kind == this.kind &&
          other.amountCents == this.amountCents &&
          other.happenedAt == this.happenedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId &&
          other.cycleId == this.cycleId);
}

class AfterSalesCompanion extends UpdateCompanion<AfterSale> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<String> kind;
  final Value<int> amountCents;
  final Value<DateTime> happenedAt;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<String?> cycleId;
  final Value<int> rowid;
  const AfterSalesCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.kind = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.happenedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AfterSalesCompanion.insert({
    required String id,
    required String itemId,
    required String kind,
    required int amountCents,
    required DateTime happenedAt,
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.cycleId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       kind = Value(kind),
       amountCents = Value(amountCents),
       happenedAt = Value(happenedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<AfterSale> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<String>? kind,
    Expression<int>? amountCents,
    Expression<DateTime>? happenedAt,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<String>? cycleId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (kind != null) 'kind': kind,
      if (amountCents != null) 'amount_cents': amountCents,
      if (happenedAt != null) 'happened_at': happenedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (cycleId != null) 'cycle_id': cycleId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AfterSalesCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<String>? kind,
    Value<int>? amountCents,
    Value<DateTime>? happenedAt,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<String?>? cycleId,
    Value<int>? rowid,
  }) {
    return AfterSalesCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      kind: kind ?? this.kind,
      amountCents: amountCents ?? this.amountCents,
      happenedAt: happenedAt ?? this.happenedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      cycleId: cycleId ?? this.cycleId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (happenedAt.present) {
      map['happened_at'] = Variable<DateTime>(happenedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AfterSalesCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('kind: $kind, ')
          ..write('amountCents: $amountCents, ')
          ..write('happenedAt: $happenedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('cycleId: $cycleId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SaleCyclesTable extends SaleCycles
    with TableInfo<$SaleCyclesTable, SaleCycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleCyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CycleStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('sold'),
      ).withConverter<CycleStatus>($SaleCyclesTable.$converterstatus);
  static const VerificationMeta _sellPriceCentsMeta = const VerificationMeta(
    'sellPriceCents',
  );
  @override
  late final GeneratedColumn<int> sellPriceCents = GeneratedColumn<int>(
    'sell_price_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sellDateMeta = const VerificationMeta(
    'sellDate',
  );
  @override
  late final GeneratedColumn<DateTime> sellDate = GeneratedColumn<DateTime>(
    'sell_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refundCentsMeta = const VerificationMeta(
    'refundCents',
  );
  @override
  late final GeneratedColumn<int> refundCents = GeneratedColumn<int>(
    'refund_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _wasReceivedMeta = const VerificationMeta(
    'wasReceived',
  );
  @override
  late final GeneratedColumn<bool> wasReceived = GeneratedColumn<bool>(
    'was_received',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("was_received" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _closedAtMeta = const VerificationMeta(
    'closedAt',
  );
  @override
  late final GeneratedColumn<DateTime> closedAt = GeneratedColumn<DateTime>(
    'closed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    seq,
    status,
    sellPriceCents,
    sellDate,
    refundCents,
    wasReceived,
    closedAt,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_cycles';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleCycle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('sell_price_cents')) {
      context.handle(
        _sellPriceCentsMeta,
        sellPriceCents.isAcceptableOrUnknown(
          data['sell_price_cents']!,
          _sellPriceCentsMeta,
        ),
      );
    }
    if (data.containsKey('sell_date')) {
      context.handle(
        _sellDateMeta,
        sellDate.isAcceptableOrUnknown(data['sell_date']!, _sellDateMeta),
      );
    }
    if (data.containsKey('refund_cents')) {
      context.handle(
        _refundCentsMeta,
        refundCents.isAcceptableOrUnknown(
          data['refund_cents']!,
          _refundCentsMeta,
        ),
      );
    }
    if (data.containsKey('was_received')) {
      context.handle(
        _wasReceivedMeta,
        wasReceived.isAcceptableOrUnknown(
          data['was_received']!,
          _wasReceivedMeta,
        ),
      );
    }
    if (data.containsKey('closed_at')) {
      context.handle(
        _closedAtMeta,
        closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleCycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleCycle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      status: $SaleCyclesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      sellPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sell_price_cents'],
      ),
      sellDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sell_date'],
      ),
      refundCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refund_cents'],
      )!,
      wasReceived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}was_received'],
      )!,
      closedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}closed_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
    );
  }

  @override
  $SaleCyclesTable createAlias(String alias) {
    return $SaleCyclesTable(attachedDatabase, alias);
  }

  static TypeConverter<CycleStatus, String> $converterstatus =
      const CycleStatusConverter();
}

class SaleCycle extends DataClass implements Insertable<SaleCycle> {
  final String id;
  final String itemId;

  /// 同一件商品内的序号：第 1 次卖出为 1，退货后再卖为 2。
  final int seq;
  final CycleStatus status;

  /// 本轮卖价 / 卖出日。退货轮也保留快照；报废轮为 null。
  final int? sellPriceCents;
  final DateTime? sellDate;

  /// 退款（分）与退货时钱是否到过账。只有 returned 轮有意义。
  final int refundCents;
  final bool wasReceived;

  /// 结轮日期：退货日 / 报废日 / 取消日；completed 用卖出日兜底；sold 为 null。
  final DateTime? closedAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;
  const SaleCycle({
    required this.id,
    required this.itemId,
    required this.seq,
    required this.status,
    this.sellPriceCents,
    this.sellDate,
    required this.refundCents,
    required this.wasReceived,
    this.closedAt,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    map['seq'] = Variable<int>(seq);
    {
      map['status'] = Variable<String>(
        $SaleCyclesTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || sellPriceCents != null) {
      map['sell_price_cents'] = Variable<int>(sellPriceCents);
    }
    if (!nullToAbsent || sellDate != null) {
      map['sell_date'] = Variable<DateTime>(sellDate);
    }
    map['refund_cents'] = Variable<int>(refundCents);
    map['was_received'] = Variable<bool>(wasReceived);
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<DateTime>(closedAt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    return map;
  }

  SaleCyclesCompanion toCompanion(bool nullToAbsent) {
    return SaleCyclesCompanion(
      id: Value(id),
      itemId: Value(itemId),
      seq: Value(seq),
      status: Value(status),
      sellPriceCents: sellPriceCents == null && nullToAbsent
          ? const Value.absent()
          : Value(sellPriceCents),
      sellDate: sellDate == null && nullToAbsent
          ? const Value.absent()
          : Value(sellDate),
      refundCents: Value(refundCents),
      wasReceived: Value(wasReceived),
      closedAt: closedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
    );
  }

  factory SaleCycle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleCycle(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      seq: serializer.fromJson<int>(json['seq']),
      status: serializer.fromJson<CycleStatus>(json['status']),
      sellPriceCents: serializer.fromJson<int?>(json['sellPriceCents']),
      sellDate: serializer.fromJson<DateTime?>(json['sellDate']),
      refundCents: serializer.fromJson<int>(json['refundCents']),
      wasReceived: serializer.fromJson<bool>(json['wasReceived']),
      closedAt: serializer.fromJson<DateTime?>(json['closedAt']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'seq': serializer.toJson<int>(seq),
      'status': serializer.toJson<CycleStatus>(status),
      'sellPriceCents': serializer.toJson<int?>(sellPriceCents),
      'sellDate': serializer.toJson<DateTime?>(sellDate),
      'refundCents': serializer.toJson<int>(refundCents),
      'wasReceived': serializer.toJson<bool>(wasReceived),
      'closedAt': serializer.toJson<DateTime?>(closedAt),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
    };
  }

  SaleCycle copyWith({
    String? id,
    String? itemId,
    int? seq,
    CycleStatus? status,
    Value<int?> sellPriceCents = const Value.absent(),
    Value<DateTime?> sellDate = const Value.absent(),
    int? refundCents,
    bool? wasReceived,
    Value<DateTime?> closedAt = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
  }) => SaleCycle(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    seq: seq ?? this.seq,
    status: status ?? this.status,
    sellPriceCents: sellPriceCents.present
        ? sellPriceCents.value
        : this.sellPriceCents,
    sellDate: sellDate.present ? sellDate.value : this.sellDate,
    refundCents: refundCents ?? this.refundCents,
    wasReceived: wasReceived ?? this.wasReceived,
    closedAt: closedAt.present ? closedAt.value : this.closedAt,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
  );
  SaleCycle copyWithCompanion(SaleCyclesCompanion data) {
    return SaleCycle(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      seq: data.seq.present ? data.seq.value : this.seq,
      status: data.status.present ? data.status.value : this.status,
      sellPriceCents: data.sellPriceCents.present
          ? data.sellPriceCents.value
          : this.sellPriceCents,
      sellDate: data.sellDate.present ? data.sellDate.value : this.sellDate,
      refundCents: data.refundCents.present
          ? data.refundCents.value
          : this.refundCents,
      wasReceived: data.wasReceived.present
          ? data.wasReceived.value
          : this.wasReceived,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleCycle(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('seq: $seq, ')
          ..write('status: $status, ')
          ..write('sellPriceCents: $sellPriceCents, ')
          ..write('sellDate: $sellDate, ')
          ..write('refundCents: $refundCents, ')
          ..write('wasReceived: $wasReceived, ')
          ..write('closedAt: $closedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    seq,
    status,
    sellPriceCents,
    sellDate,
    refundCents,
    wasReceived,
    closedAt,
    note,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleCycle &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.seq == this.seq &&
          other.status == this.status &&
          other.sellPriceCents == this.sellPriceCents &&
          other.sellDate == this.sellDate &&
          other.refundCents == this.refundCents &&
          other.wasReceived == this.wasReceived &&
          other.closedAt == this.closedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId);
}

class SaleCyclesCompanion extends UpdateCompanion<SaleCycle> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<int> seq;
  final Value<CycleStatus> status;
  final Value<int?> sellPriceCents;
  final Value<DateTime?> sellDate;
  final Value<int> refundCents;
  final Value<bool> wasReceived;
  final Value<DateTime?> closedAt;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<int> rowid;
  const SaleCyclesCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.seq = const Value.absent(),
    this.status = const Value.absent(),
    this.sellPriceCents = const Value.absent(),
    this.sellDate = const Value.absent(),
    this.refundCents = const Value.absent(),
    this.wasReceived = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SaleCyclesCompanion.insert({
    required String id,
    required String itemId,
    required int seq,
    this.status = const Value.absent(),
    this.sellPriceCents = const Value.absent(),
    this.sellDate = const Value.absent(),
    this.refundCents = const Value.absent(),
    this.wasReceived = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       seq = Value(seq),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<SaleCycle> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<int>? seq,
    Expression<String>? status,
    Expression<int>? sellPriceCents,
    Expression<DateTime>? sellDate,
    Expression<int>? refundCents,
    Expression<bool>? wasReceived,
    Expression<DateTime>? closedAt,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (seq != null) 'seq': seq,
      if (status != null) 'status': status,
      if (sellPriceCents != null) 'sell_price_cents': sellPriceCents,
      if (sellDate != null) 'sell_date': sellDate,
      if (refundCents != null) 'refund_cents': refundCents,
      if (wasReceived != null) 'was_received': wasReceived,
      if (closedAt != null) 'closed_at': closedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SaleCyclesCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<int>? seq,
    Value<CycleStatus>? status,
    Value<int?>? sellPriceCents,
    Value<DateTime?>? sellDate,
    Value<int>? refundCents,
    Value<bool>? wasReceived,
    Value<DateTime?>? closedAt,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<int>? rowid,
  }) {
    return SaleCyclesCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      seq: seq ?? this.seq,
      status: status ?? this.status,
      sellPriceCents: sellPriceCents ?? this.sellPriceCents,
      sellDate: sellDate ?? this.sellDate,
      refundCents: refundCents ?? this.refundCents,
      wasReceived: wasReceived ?? this.wasReceived,
      closedAt: closedAt ?? this.closedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $SaleCyclesTable.$converterstatus.toSql(status.value),
      );
    }
    if (sellPriceCents.present) {
      map['sell_price_cents'] = Variable<int>(sellPriceCents.value);
    }
    if (sellDate.present) {
      map['sell_date'] = Variable<DateTime>(sellDate.value);
    }
    if (refundCents.present) {
      map['refund_cents'] = Variable<int>(refundCents.value);
    }
    if (wasReceived.present) {
      map['was_received'] = Variable<bool>(wasReceived.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<DateTime>(closedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleCyclesCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('seq: $seq, ')
          ..write('status: $status, ')
          ..write('sellPriceCents: $sellPriceCents, ')
          ..write('sellDate: $sellDate, ')
          ..write('refundCents: $refundCents, ')
          ..write('wasReceived: $wasReceived, ')
          ..write('closedAt: $closedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InspectionsTable extends Inspections
    with TableInfo<$InspectionsTable, Inspection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepKeyMeta = const VerificationMeta(
    'stepKey',
  );
  @override
  late final GeneratedColumn<String> stepKey = GeneratedColumn<String>(
    'step_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<InspectionStage, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<InspectionStage>($InspectionsTable.$converterstage);
  @override
  late final GeneratedColumnWithTypeConverter<InspectionResult, String> result =
      GeneratedColumn<String>(
        'result',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<InspectionResult>($InspectionsTable.$converterresult);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    stepKey,
    stage,
    result,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Inspection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('step_key')) {
      context.handle(
        _stepKeyMeta,
        stepKey.isAcceptableOrUnknown(data['step_key']!, _stepKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_stepKeyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Inspection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Inspection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      stepKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step_key'],
      )!,
      stage: $InspectionsTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        )!,
      ),
      result: $InspectionsTable.$converterresult.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}result'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
    );
  }

  @override
  $InspectionsTable createAlias(String alias) {
    return $InspectionsTable(attachedDatabase, alias);
  }

  static TypeConverter<InspectionStage, String> $converterstage =
      const InspectionStageConverter();
  static TypeConverter<InspectionResult, String> $converterresult =
      const InspectionResultConverter();
}

class Inspection extends DataClass implements Insertable<Inspection> {
  final String id;
  final String itemId;

  /// 步骤键，见 `domain/inspection_steps.dart`。
  final String stepKey;

  /// 一审 / 二审。
  final InspectionStage stage;

  /// 通过 / 未通过。
  final InspectionResult result;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;
  const Inspection({
    required this.id,
    required this.itemId,
    required this.stepKey,
    required this.stage,
    required this.result,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['item_id'] = Variable<String>(itemId);
    map['step_key'] = Variable<String>(stepKey);
    {
      map['stage'] = Variable<String>(
        $InspectionsTable.$converterstage.toSql(stage),
      );
    }
    {
      map['result'] = Variable<String>(
        $InspectionsTable.$converterresult.toSql(result),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    return map;
  }

  InspectionsCompanion toCompanion(bool nullToAbsent) {
    return InspectionsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      stepKey: Value(stepKey),
      stage: Value(stage),
      result: Value(result),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
    );
  }

  factory Inspection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Inspection(
      id: serializer.fromJson<String>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      stepKey: serializer.fromJson<String>(json['stepKey']),
      stage: serializer.fromJson<InspectionStage>(json['stage']),
      result: serializer.fromJson<InspectionResult>(json['result']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'itemId': serializer.toJson<String>(itemId),
      'stepKey': serializer.toJson<String>(stepKey),
      'stage': serializer.toJson<InspectionStage>(stage),
      'result': serializer.toJson<InspectionResult>(result),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
    };
  }

  Inspection copyWith({
    String? id,
    String? itemId,
    String? stepKey,
    InspectionStage? stage,
    InspectionResult? result,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
  }) => Inspection(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    stepKey: stepKey ?? this.stepKey,
    stage: stage ?? this.stage,
    result: result ?? this.result,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
  );
  Inspection copyWithCompanion(InspectionsCompanion data) {
    return Inspection(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      stepKey: data.stepKey.present ? data.stepKey.value : this.stepKey,
      stage: data.stage.present ? data.stage.value : this.stage,
      result: data.result.present ? data.result.value : this.result,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Inspection(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('stepKey: $stepKey, ')
          ..write('stage: $stage, ')
          ..write('result: $result, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    stepKey,
    stage,
    result,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Inspection &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.stepKey == this.stepKey &&
          other.stage == this.stage &&
          other.result == this.result &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId);
}

class InspectionsCompanion extends UpdateCompanion<Inspection> {
  final Value<String> id;
  final Value<String> itemId;
  final Value<String> stepKey;
  final Value<InspectionStage> stage;
  final Value<InspectionResult> result;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<int> rowid;
  const InspectionsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.stepKey = const Value.absent(),
    this.stage = const Value.absent(),
    this.result = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionsCompanion.insert({
    required String id,
    required String itemId,
    required String stepKey,
    required InspectionStage stage,
    required InspectionResult result,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       itemId = Value(itemId),
       stepKey = Value(stepKey),
       stage = Value(stage),
       result = Value(result),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<Inspection> custom({
    Expression<String>? id,
    Expression<String>? itemId,
    Expression<String>? stepKey,
    Expression<String>? stage,
    Expression<String>? result,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (stepKey != null) 'step_key': stepKey,
      if (stage != null) 'stage': stage,
      if (result != null) 'result': result,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? itemId,
    Value<String>? stepKey,
    Value<InspectionStage>? stage,
    Value<InspectionResult>? result,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<int>? rowid,
  }) {
    return InspectionsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      stepKey: stepKey ?? this.stepKey,
      stage: stage ?? this.stage,
      result: result ?? this.result,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (stepKey.present) {
      map['step_key'] = Variable<String>(stepKey.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $InspectionsTable.$converterstage.toSql(stage.value),
      );
    }
    if (result.present) {
      map['result'] = Variable<String>(
        $InspectionsTable.$converterresult.toSql(result.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('stepKey: $stepKey, ')
          ..write('stage: $stage, ')
          ..write('result: $result, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StaffTable extends Staff with TableInfo<$StaffTable, StaffData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StaffTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinSaltMeta = const VerificationMeta(
    'pinSalt',
  );
  @override
  late final GeneratedColumn<String> pinSalt = GeneratedColumn<String>(
    'pin_salt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinUpdatedAtMeta = const VerificationMeta(
    'pinUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pinUpdatedAt = GeneratedColumn<DateTime>(
    'pin_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinResetByMeta = const VerificationMeta(
    'pinResetBy',
  );
  @override
  late final GeneratedColumn<String> pinResetBy = GeneratedColumn<String>(
    'pin_reset_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _builtInMeta = const VerificationMeta(
    'builtIn',
  );
  @override
  late final GeneratedColumn<int> builtIn = GeneratedColumn<int>(
    'built_in',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    pinSalt,
    pinHash,
    pinUpdatedAt,
    pinResetBy,
    builtIn,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'staff';
  @override
  VerificationContext validateIntegrity(
    Insertable<StaffData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('pin_salt')) {
      context.handle(
        _pinSaltMeta,
        pinSalt.isAcceptableOrUnknown(data['pin_salt']!, _pinSaltMeta),
      );
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('pin_updated_at')) {
      context.handle(
        _pinUpdatedAtMeta,
        pinUpdatedAt.isAcceptableOrUnknown(
          data['pin_updated_at']!,
          _pinUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('pin_reset_by')) {
      context.handle(
        _pinResetByMeta,
        pinResetBy.isAcceptableOrUnknown(
          data['pin_reset_by']!,
          _pinResetByMeta,
        ),
      );
    }
    if (data.containsKey('built_in')) {
      context.handle(
        _builtInMeta,
        builtIn.isAcceptableOrUnknown(data['built_in']!, _builtInMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StaffData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StaffData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      pinSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_salt'],
      ),
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      pinUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pin_updated_at'],
      ),
      pinResetBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_reset_by'],
      ),
      builtIn: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}built_in'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
    );
  }

  @override
  $StaffTable createAlias(String alias) {
    return $StaffTable(attachedDatabase, alias);
  }
}

class StaffData extends DataClass implements Insertable<StaffData> {
  final String id;
  final String name;

  /// 盐与散列；都为 null = 还没设密码（不能签名）。
  final String? pinSalt;
  final String? pinHash;

  /// 最近一次设置 / 重置密码的时间。
  final DateTime? pinUpdatedAt;

  /// 最近一次重置是谁做的（忘记密码时由另一名已设密码的人重置）。
  final String? pinResetBy;
  final int builtIn;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deviceId;
  const StaffData({
    required this.id,
    required this.name,
    this.pinSalt,
    this.pinHash,
    this.pinUpdatedAt,
    this.pinResetBy,
    required this.builtIn,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deviceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || pinSalt != null) {
      map['pin_salt'] = Variable<String>(pinSalt);
    }
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    if (!nullToAbsent || pinUpdatedAt != null) {
      map['pin_updated_at'] = Variable<DateTime>(pinUpdatedAt);
    }
    if (!nullToAbsent || pinResetBy != null) {
      map['pin_reset_by'] = Variable<String>(pinResetBy);
    }
    map['built_in'] = Variable<int>(builtIn);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['device_id'] = Variable<String>(deviceId);
    return map;
  }

  StaffCompanion toCompanion(bool nullToAbsent) {
    return StaffCompanion(
      id: Value(id),
      name: Value(name),
      pinSalt: pinSalt == null && nullToAbsent
          ? const Value.absent()
          : Value(pinSalt),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      pinUpdatedAt: pinUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(pinUpdatedAt),
      pinResetBy: pinResetBy == null && nullToAbsent
          ? const Value.absent()
          : Value(pinResetBy),
      builtIn: Value(builtIn),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deviceId: Value(deviceId),
    );
  }

  factory StaffData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StaffData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      pinSalt: serializer.fromJson<String?>(json['pinSalt']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      pinUpdatedAt: serializer.fromJson<DateTime?>(json['pinUpdatedAt']),
      pinResetBy: serializer.fromJson<String?>(json['pinResetBy']),
      builtIn: serializer.fromJson<int>(json['builtIn']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'pinSalt': serializer.toJson<String?>(pinSalt),
      'pinHash': serializer.toJson<String?>(pinHash),
      'pinUpdatedAt': serializer.toJson<DateTime?>(pinUpdatedAt),
      'pinResetBy': serializer.toJson<String?>(pinResetBy),
      'builtIn': serializer.toJson<int>(builtIn),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deviceId': serializer.toJson<String>(deviceId),
    };
  }

  StaffData copyWith({
    String? id,
    String? name,
    Value<String?> pinSalt = const Value.absent(),
    Value<String?> pinHash = const Value.absent(),
    Value<DateTime?> pinUpdatedAt = const Value.absent(),
    Value<String?> pinResetBy = const Value.absent(),
    int? builtIn,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deviceId,
  }) => StaffData(
    id: id ?? this.id,
    name: name ?? this.name,
    pinSalt: pinSalt.present ? pinSalt.value : this.pinSalt,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    pinUpdatedAt: pinUpdatedAt.present ? pinUpdatedAt.value : this.pinUpdatedAt,
    pinResetBy: pinResetBy.present ? pinResetBy.value : this.pinResetBy,
    builtIn: builtIn ?? this.builtIn,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deviceId: deviceId ?? this.deviceId,
  );
  StaffData copyWithCompanion(StaffCompanion data) {
    return StaffData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinUpdatedAt: data.pinUpdatedAt.present
          ? data.pinUpdatedAt.value
          : this.pinUpdatedAt,
      pinResetBy: data.pinResetBy.present
          ? data.pinResetBy.value
          : this.pinResetBy,
      builtIn: data.builtIn.present ? data.builtIn.value : this.builtIn,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StaffData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinUpdatedAt: $pinUpdatedAt, ')
          ..write('pinResetBy: $pinResetBy, ')
          ..write('builtIn: $builtIn, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    pinSalt,
    pinHash,
    pinUpdatedAt,
    pinResetBy,
    builtIn,
    createdAt,
    updatedAt,
    deletedAt,
    deviceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StaffData &&
          other.id == this.id &&
          other.name == this.name &&
          other.pinSalt == this.pinSalt &&
          other.pinHash == this.pinHash &&
          other.pinUpdatedAt == this.pinUpdatedAt &&
          other.pinResetBy == this.pinResetBy &&
          other.builtIn == this.builtIn &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deviceId == this.deviceId);
}

class StaffCompanion extends UpdateCompanion<StaffData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> pinSalt;
  final Value<String?> pinHash;
  final Value<DateTime?> pinUpdatedAt;
  final Value<String?> pinResetBy;
  final Value<int> builtIn;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deviceId;
  final Value<int> rowid;
  const StaffCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinUpdatedAt = const Value.absent(),
    this.pinResetBy = const Value.absent(),
    this.builtIn = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StaffCompanion.insert({
    required String id,
    required String name,
    this.pinSalt = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinUpdatedAt = const Value.absent(),
    this.pinResetBy = const Value.absent(),
    this.builtIn = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deviceId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deviceId = Value(deviceId);
  static Insertable<StaffData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? pinSalt,
    Expression<String>? pinHash,
    Expression<DateTime>? pinUpdatedAt,
    Expression<String>? pinResetBy,
    Expression<int>? builtIn,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deviceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinUpdatedAt != null) 'pin_updated_at': pinUpdatedAt,
      if (pinResetBy != null) 'pin_reset_by': pinResetBy,
      if (builtIn != null) 'built_in': builtIn,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deviceId != null) 'device_id': deviceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StaffCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? pinSalt,
    Value<String?>? pinHash,
    Value<DateTime?>? pinUpdatedAt,
    Value<String?>? pinResetBy,
    Value<int>? builtIn,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deviceId,
    Value<int>? rowid,
  }) {
    return StaffCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      pinSalt: pinSalt ?? this.pinSalt,
      pinHash: pinHash ?? this.pinHash,
      pinUpdatedAt: pinUpdatedAt ?? this.pinUpdatedAt,
      pinResetBy: pinResetBy ?? this.pinResetBy,
      builtIn: builtIn ?? this.builtIn,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deviceId: deviceId ?? this.deviceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinUpdatedAt.present) {
      map['pin_updated_at'] = Variable<DateTime>(pinUpdatedAt.value);
    }
    if (pinResetBy.present) {
      map['pin_reset_by'] = Variable<String>(pinResetBy.value);
    }
    if (builtIn.present) {
      map['built_in'] = Variable<int>(builtIn.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StaffCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinUpdatedAt: $pinUpdatedAt, ')
          ..write('pinResetBy: $pinResetBy, ')
          ..write('builtIn: $builtIn, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deviceId: $deviceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ItemsTable items = $ItemsTable(this);
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $AttachmentsTable attachments = $AttachmentsTable(this);
  late final $SyncStatesTable syncStates = $SyncStatesTable(this);
  late final $LocalDevicesTable localDevices = $LocalDevicesTable(this);
  late final $DictEntriesTable dictEntries = $DictEntriesTable(this);
  late final $OperatingCostsTable operatingCosts = $OperatingCostsTable(this);
  late final $AfterSalesTable afterSales = $AfterSalesTable(this);
  late final $SaleCyclesTable saleCycles = $SaleCyclesTable(this);
  late final $InspectionsTable inspections = $InspectionsTable(this);
  late final $StaffTable staff = $StaffTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    items,
    expenses,
    attachments,
    syncStates,
    localDevices,
    dictEntries,
    operatingCosts,
    afterSales,
    saleCycles,
    inspections,
    staff,
  ];
}

typedef $$ItemsTableCreateCompanionBuilder =
    ItemsCompanion Function({
      required String id,
      required String title,
      Value<String?> category,
      Value<String?> brand,
      Value<String?> model,
      Value<String?> storage,
      Value<String?> color,
      Value<String?> conditionBought,
      Value<String?> conditionSold,
      Value<ItemStatus> status,
      Value<String?> sourcePlatform,
      Value<DateTime?> buyDate,
      required int buyPriceCents,
      Value<DateTime?> sellDate,
      Value<int?> sellPriceCents,
      Value<String?> sellPlatform,
      Value<String?> lotId,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<int?> batteryHealth,
      Value<int?> listPriceCents,
      Value<int?> tradeInCents,
      Value<WarrantyStatus> warrantyStatus,
      Value<DateTime?> warrantyStart,
      Value<DateTime?> warrantyEnd,
      Value<String?> serial,
      Value<DateTime?> merchantWarrantyStart,
      Value<DateTime?> merchantWarrantyEnd,
      Value<int> refundCents,
      Value<bool> refundReceived,
      Value<DateTime?> returnedAt,
      Value<String?> returnNote,
      Value<StockBucket> stockBucket,
      Value<IntakeStage> intakeStage,
      Value<String?> firstReviewer,
      Value<DateTime?> firstReviewedAt,
      Value<String?> secondReviewer,
      Value<DateTime?> secondReviewedAt,
      Value<int> rowid,
    });
typedef $$ItemsTableUpdateCompanionBuilder =
    ItemsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> category,
      Value<String?> brand,
      Value<String?> model,
      Value<String?> storage,
      Value<String?> color,
      Value<String?> conditionBought,
      Value<String?> conditionSold,
      Value<ItemStatus> status,
      Value<String?> sourcePlatform,
      Value<DateTime?> buyDate,
      Value<int> buyPriceCents,
      Value<DateTime?> sellDate,
      Value<int?> sellPriceCents,
      Value<String?> sellPlatform,
      Value<String?> lotId,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<int?> batteryHealth,
      Value<int?> listPriceCents,
      Value<int?> tradeInCents,
      Value<WarrantyStatus> warrantyStatus,
      Value<DateTime?> warrantyStart,
      Value<DateTime?> warrantyEnd,
      Value<String?> serial,
      Value<DateTime?> merchantWarrantyStart,
      Value<DateTime?> merchantWarrantyEnd,
      Value<int> refundCents,
      Value<bool> refundReceived,
      Value<DateTime?> returnedAt,
      Value<String?> returnNote,
      Value<StockBucket> stockBucket,
      Value<IntakeStage> intakeStage,
      Value<String?> firstReviewer,
      Value<DateTime?> firstReviewedAt,
      Value<String?> secondReviewer,
      Value<DateTime?> secondReviewedAt,
      Value<int> rowid,
    });

class $$ItemsTableFilterComposer extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storage => $composableBuilder(
    column: $table.storage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditionBought => $composableBuilder(
    column: $table.conditionBought,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditionSold => $composableBuilder(
    column: $table.conditionSold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ItemStatus, ItemStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get sourcePlatform => $composableBuilder(
    column: $table.sourcePlatform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get buyDate => $composableBuilder(
    column: $table.buyDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get buyPriceCents => $composableBuilder(
    column: $table.buyPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sellDate => $composableBuilder(
    column: $table.sellDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sellPriceCents => $composableBuilder(
    column: $table.sellPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sellPlatform => $composableBuilder(
    column: $table.sellPlatform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lotId => $composableBuilder(
    column: $table.lotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batteryHealth => $composableBuilder(
    column: $table.batteryHealth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get listPriceCents => $composableBuilder(
    column: $table.listPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tradeInCents => $composableBuilder(
    column: $table.tradeInCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WarrantyStatus, WarrantyStatus, String>
  get warrantyStatus => $composableBuilder(
    column: $table.warrantyStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get warrantyStart => $composableBuilder(
    column: $table.warrantyStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get warrantyEnd => $composableBuilder(
    column: $table.warrantyEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serial => $composableBuilder(
    column: $table.serial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get merchantWarrantyStart => $composableBuilder(
    column: $table.merchantWarrantyStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get merchantWarrantyEnd => $composableBuilder(
    column: $table.merchantWarrantyEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refundCents => $composableBuilder(
    column: $table.refundCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get refundReceived => $composableBuilder(
    column: $table.refundReceived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get returnedAt => $composableBuilder(
    column: $table.returnedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnNote => $composableBuilder(
    column: $table.returnNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StockBucket, StockBucket, String>
  get stockBucket => $composableBuilder(
    column: $table.stockBucket,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<IntakeStage, IntakeStage, String>
  get intakeStage => $composableBuilder(
    column: $table.intakeStage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get firstReviewer => $composableBuilder(
    column: $table.firstReviewer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firstReviewedAt => $composableBuilder(
    column: $table.firstReviewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get secondReviewer => $composableBuilder(
    column: $table.secondReviewer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get secondReviewedAt => $composableBuilder(
    column: $table.secondReviewedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storage => $composableBuilder(
    column: $table.storage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditionBought => $composableBuilder(
    column: $table.conditionBought,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditionSold => $composableBuilder(
    column: $table.conditionSold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourcePlatform => $composableBuilder(
    column: $table.sourcePlatform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get buyDate => $composableBuilder(
    column: $table.buyDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get buyPriceCents => $composableBuilder(
    column: $table.buyPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sellDate => $composableBuilder(
    column: $table.sellDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sellPriceCents => $composableBuilder(
    column: $table.sellPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sellPlatform => $composableBuilder(
    column: $table.sellPlatform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lotId => $composableBuilder(
    column: $table.lotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batteryHealth => $composableBuilder(
    column: $table.batteryHealth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get listPriceCents => $composableBuilder(
    column: $table.listPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tradeInCents => $composableBuilder(
    column: $table.tradeInCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warrantyStatus => $composableBuilder(
    column: $table.warrantyStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get warrantyStart => $composableBuilder(
    column: $table.warrantyStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get warrantyEnd => $composableBuilder(
    column: $table.warrantyEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serial => $composableBuilder(
    column: $table.serial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get merchantWarrantyStart => $composableBuilder(
    column: $table.merchantWarrantyStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get merchantWarrantyEnd => $composableBuilder(
    column: $table.merchantWarrantyEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refundCents => $composableBuilder(
    column: $table.refundCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get refundReceived => $composableBuilder(
    column: $table.refundReceived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get returnedAt => $composableBuilder(
    column: $table.returnedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnNote => $composableBuilder(
    column: $table.returnNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stockBucket => $composableBuilder(
    column: $table.stockBucket,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intakeStage => $composableBuilder(
    column: $table.intakeStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstReviewer => $composableBuilder(
    column: $table.firstReviewer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firstReviewedAt => $composableBuilder(
    column: $table.firstReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get secondReviewer => $composableBuilder(
    column: $table.secondReviewer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get secondReviewedAt => $composableBuilder(
    column: $table.secondReviewedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get storage =>
      $composableBuilder(column: $table.storage, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get conditionBought => $composableBuilder(
    column: $table.conditionBought,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conditionSold => $composableBuilder(
    column: $table.conditionSold,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ItemStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get sourcePlatform => $composableBuilder(
    column: $table.sourcePlatform,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get buyDate =>
      $composableBuilder(column: $table.buyDate, builder: (column) => column);

  GeneratedColumn<int> get buyPriceCents => $composableBuilder(
    column: $table.buyPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sellDate =>
      $composableBuilder(column: $table.sellDate, builder: (column) => column);

  GeneratedColumn<int> get sellPriceCents => $composableBuilder(
    column: $table.sellPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sellPlatform => $composableBuilder(
    column: $table.sellPlatform,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lotId =>
      $composableBuilder(column: $table.lotId, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<int> get batteryHealth => $composableBuilder(
    column: $table.batteryHealth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get listPriceCents => $composableBuilder(
    column: $table.listPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tradeInCents => $composableBuilder(
    column: $table.tradeInCents,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<WarrantyStatus, String> get warrantyStatus =>
      $composableBuilder(
        column: $table.warrantyStatus,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get warrantyStart => $composableBuilder(
    column: $table.warrantyStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get warrantyEnd => $composableBuilder(
    column: $table.warrantyEnd,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serial =>
      $composableBuilder(column: $table.serial, builder: (column) => column);

  GeneratedColumn<DateTime> get merchantWarrantyStart => $composableBuilder(
    column: $table.merchantWarrantyStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get merchantWarrantyEnd => $composableBuilder(
    column: $table.merchantWarrantyEnd,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refundCents => $composableBuilder(
    column: $table.refundCents,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get refundReceived => $composableBuilder(
    column: $table.refundReceived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get returnedAt => $composableBuilder(
    column: $table.returnedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get returnNote => $composableBuilder(
    column: $table.returnNote,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<StockBucket, String> get stockBucket =>
      $composableBuilder(
        column: $table.stockBucket,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<IntakeStage, String> get intakeStage =>
      $composableBuilder(
        column: $table.intakeStage,
        builder: (column) => column,
      );

  GeneratedColumn<String> get firstReviewer => $composableBuilder(
    column: $table.firstReviewer,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firstReviewedAt => $composableBuilder(
    column: $table.firstReviewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get secondReviewer => $composableBuilder(
    column: $table.secondReviewer,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get secondReviewedAt => $composableBuilder(
    column: $table.secondReviewedAt,
    builder: (column) => column,
  );
}

class $$ItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemsTable,
          Item,
          $$ItemsTableFilterComposer,
          $$ItemsTableOrderingComposer,
          $$ItemsTableAnnotationComposer,
          $$ItemsTableCreateCompanionBuilder,
          $$ItemsTableUpdateCompanionBuilder,
          (Item, BaseReferences<_$AppDatabase, $ItemsTable, Item>),
          Item,
          PrefetchHooks Function()
        > {
  $$ItemsTableTableManager(_$AppDatabase db, $ItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> storage = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> conditionBought = const Value.absent(),
                Value<String?> conditionSold = const Value.absent(),
                Value<ItemStatus> status = const Value.absent(),
                Value<String?> sourcePlatform = const Value.absent(),
                Value<DateTime?> buyDate = const Value.absent(),
                Value<int> buyPriceCents = const Value.absent(),
                Value<DateTime?> sellDate = const Value.absent(),
                Value<int?> sellPriceCents = const Value.absent(),
                Value<String?> sellPlatform = const Value.absent(),
                Value<String?> lotId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<int?> batteryHealth = const Value.absent(),
                Value<int?> listPriceCents = const Value.absent(),
                Value<int?> tradeInCents = const Value.absent(),
                Value<WarrantyStatus> warrantyStatus = const Value.absent(),
                Value<DateTime?> warrantyStart = const Value.absent(),
                Value<DateTime?> warrantyEnd = const Value.absent(),
                Value<String?> serial = const Value.absent(),
                Value<DateTime?> merchantWarrantyStart = const Value.absent(),
                Value<DateTime?> merchantWarrantyEnd = const Value.absent(),
                Value<int> refundCents = const Value.absent(),
                Value<bool> refundReceived = const Value.absent(),
                Value<DateTime?> returnedAt = const Value.absent(),
                Value<String?> returnNote = const Value.absent(),
                Value<StockBucket> stockBucket = const Value.absent(),
                Value<IntakeStage> intakeStage = const Value.absent(),
                Value<String?> firstReviewer = const Value.absent(),
                Value<DateTime?> firstReviewedAt = const Value.absent(),
                Value<String?> secondReviewer = const Value.absent(),
                Value<DateTime?> secondReviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemsCompanion(
                id: id,
                title: title,
                category: category,
                brand: brand,
                model: model,
                storage: storage,
                color: color,
                conditionBought: conditionBought,
                conditionSold: conditionSold,
                status: status,
                sourcePlatform: sourcePlatform,
                buyDate: buyDate,
                buyPriceCents: buyPriceCents,
                sellDate: sellDate,
                sellPriceCents: sellPriceCents,
                sellPlatform: sellPlatform,
                lotId: lotId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                batteryHealth: batteryHealth,
                listPriceCents: listPriceCents,
                tradeInCents: tradeInCents,
                warrantyStatus: warrantyStatus,
                warrantyStart: warrantyStart,
                warrantyEnd: warrantyEnd,
                serial: serial,
                merchantWarrantyStart: merchantWarrantyStart,
                merchantWarrantyEnd: merchantWarrantyEnd,
                refundCents: refundCents,
                refundReceived: refundReceived,
                returnedAt: returnedAt,
                returnNote: returnNote,
                stockBucket: stockBucket,
                intakeStage: intakeStage,
                firstReviewer: firstReviewer,
                firstReviewedAt: firstReviewedAt,
                secondReviewer: secondReviewer,
                secondReviewedAt: secondReviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> category = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> storage = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> conditionBought = const Value.absent(),
                Value<String?> conditionSold = const Value.absent(),
                Value<ItemStatus> status = const Value.absent(),
                Value<String?> sourcePlatform = const Value.absent(),
                Value<DateTime?> buyDate = const Value.absent(),
                required int buyPriceCents,
                Value<DateTime?> sellDate = const Value.absent(),
                Value<int?> sellPriceCents = const Value.absent(),
                Value<String?> sellPlatform = const Value.absent(),
                Value<String?> lotId = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<int?> batteryHealth = const Value.absent(),
                Value<int?> listPriceCents = const Value.absent(),
                Value<int?> tradeInCents = const Value.absent(),
                Value<WarrantyStatus> warrantyStatus = const Value.absent(),
                Value<DateTime?> warrantyStart = const Value.absent(),
                Value<DateTime?> warrantyEnd = const Value.absent(),
                Value<String?> serial = const Value.absent(),
                Value<DateTime?> merchantWarrantyStart = const Value.absent(),
                Value<DateTime?> merchantWarrantyEnd = const Value.absent(),
                Value<int> refundCents = const Value.absent(),
                Value<bool> refundReceived = const Value.absent(),
                Value<DateTime?> returnedAt = const Value.absent(),
                Value<String?> returnNote = const Value.absent(),
                Value<StockBucket> stockBucket = const Value.absent(),
                Value<IntakeStage> intakeStage = const Value.absent(),
                Value<String?> firstReviewer = const Value.absent(),
                Value<DateTime?> firstReviewedAt = const Value.absent(),
                Value<String?> secondReviewer = const Value.absent(),
                Value<DateTime?> secondReviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemsCompanion.insert(
                id: id,
                title: title,
                category: category,
                brand: brand,
                model: model,
                storage: storage,
                color: color,
                conditionBought: conditionBought,
                conditionSold: conditionSold,
                status: status,
                sourcePlatform: sourcePlatform,
                buyDate: buyDate,
                buyPriceCents: buyPriceCents,
                sellDate: sellDate,
                sellPriceCents: sellPriceCents,
                sellPlatform: sellPlatform,
                lotId: lotId,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                batteryHealth: batteryHealth,
                listPriceCents: listPriceCents,
                tradeInCents: tradeInCents,
                warrantyStatus: warrantyStatus,
                warrantyStart: warrantyStart,
                warrantyEnd: warrantyEnd,
                serial: serial,
                merchantWarrantyStart: merchantWarrantyStart,
                merchantWarrantyEnd: merchantWarrantyEnd,
                refundCents: refundCents,
                refundReceived: refundReceived,
                returnedAt: returnedAt,
                returnNote: returnNote,
                stockBucket: stockBucket,
                intakeStage: intakeStage,
                firstReviewer: firstReviewer,
                firstReviewedAt: firstReviewedAt,
                secondReviewer: secondReviewer,
                secondReviewedAt: secondReviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemsTable,
      Item,
      $$ItemsTableFilterComposer,
      $$ItemsTableOrderingComposer,
      $$ItemsTableAnnotationComposer,
      $$ItemsTableCreateCompanionBuilder,
      $$ItemsTableUpdateCompanionBuilder,
      (Item, BaseReferences<_$AppDatabase, $ItemsTable, Item>),
      Item,
      PrefetchHooks Function()
    >;
typedef $$ExpensesTableCreateCompanionBuilder =
    ExpensesCompanion Function({
      required String id,
      required String itemId,
      required ExpenseKind kind,
      required ExpenseSide side,
      required int amountCents,
      Value<DateTime?> incurredAt,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<String?> cycleId,
      Value<int> rowid,
    });
typedef $$ExpensesTableUpdateCompanionBuilder =
    ExpensesCompanion Function({
      Value<String> id,
      Value<String> itemId,
      Value<ExpenseKind> kind,
      Value<ExpenseSide> side,
      Value<int> amountCents,
      Value<DateTime?> incurredAt,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<String?> cycleId,
      Value<int> rowid,
    });

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ExpenseKind, ExpenseKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ExpenseSide, ExpenseSide, String> get side =>
      $composableBuilder(
        column: $table.side,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get incurredAt => $composableBuilder(
    column: $table.incurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cycleId => $composableBuilder(
    column: $table.cycleId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get incurredAt => $composableBuilder(
    column: $table.incurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cycleId => $composableBuilder(
    column: $table.cycleId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExpenseKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExpenseSide, String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get incurredAt => $composableBuilder(
    column: $table.incurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get cycleId =>
      $composableBuilder(column: $table.cycleId, builder: (column) => column);
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          Expense,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (Expense, BaseReferences<_$AppDatabase, $ExpensesTable, Expense>),
          Expense,
          PrefetchHooks Function()
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<ExpenseKind> kind = const Value.absent(),
                Value<ExpenseSide> side = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<DateTime?> incurredAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String?> cycleId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                itemId: itemId,
                kind: kind,
                side: side,
                amountCents: amountCents,
                incurredAt: incurredAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                cycleId: cycleId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required ExpenseKind kind,
                required ExpenseSide side,
                required int amountCents,
                Value<DateTime?> incurredAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<String?> cycleId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                itemId: itemId,
                kind: kind,
                side: side,
                amountCents: amountCents,
                incurredAt: incurredAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                cycleId: cycleId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      Expense,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (Expense, BaseReferences<_$AppDatabase, $ExpensesTable, Expense>),
      Expense,
      PrefetchHooks Function()
    >;
typedef $$AttachmentsTableCreateCompanionBuilder =
    AttachmentsCompanion Function({
      required String id,
      required String itemId,
      required AttachmentRole role,
      Value<String> mime,
      required Uint8List bytes,
      Value<Uint8List?> thumb,
      Value<int?> width,
      Value<int?> height,
      Value<int> sizeBytes,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<String?> stepKey,
      Value<InspectionStage?> stage,
      Value<int> rowid,
    });
typedef $$AttachmentsTableUpdateCompanionBuilder =
    AttachmentsCompanion Function({
      Value<String> id,
      Value<String> itemId,
      Value<AttachmentRole> role,
      Value<String> mime,
      Value<Uint8List> bytes,
      Value<Uint8List?> thumb,
      Value<int?> width,
      Value<int?> height,
      Value<int> sizeBytes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<String?> stepKey,
      Value<InspectionStage?> stage,
      Value<int> rowid,
    });

class $$AttachmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AttachmentRole, AttachmentRole, String>
  get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get thumb => $composableBuilder(
    column: $table.thumb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepKey => $composableBuilder(
    column: $table.stepKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<InspectionStage?, InspectionStage, String>
  get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$AttachmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get thumb => $composableBuilder(
    column: $table.thumb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get width => $composableBuilder(
    column: $table.width,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepKey => $composableBuilder(
    column: $table.stepKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttachmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentsTable> {
  $$AttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AttachmentRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get mime =>
      $composableBuilder(column: $table.mime, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumn<Uint8List> get thumb =>
      $composableBuilder(column: $table.thumb, builder: (column) => column);

  GeneratedColumn<int> get width =>
      $composableBuilder(column: $table.width, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get stepKey =>
      $composableBuilder(column: $table.stepKey, builder: (column) => column);

  GeneratedColumnWithTypeConverter<InspectionStage?, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);
}

class $$AttachmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentsTable,
          Attachment,
          $$AttachmentsTableFilterComposer,
          $$AttachmentsTableOrderingComposer,
          $$AttachmentsTableAnnotationComposer,
          $$AttachmentsTableCreateCompanionBuilder,
          $$AttachmentsTableUpdateCompanionBuilder,
          (
            Attachment,
            BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment>,
          ),
          Attachment,
          PrefetchHooks Function()
        > {
  $$AttachmentsTableTableManager(_$AppDatabase db, $AttachmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<AttachmentRole> role = const Value.absent(),
                Value<String> mime = const Value.absent(),
                Value<Uint8List> bytes = const Value.absent(),
                Value<Uint8List?> thumb = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String?> stepKey = const Value.absent(),
                Value<InspectionStage?> stage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion(
                id: id,
                itemId: itemId,
                role: role,
                mime: mime,
                bytes: bytes,
                thumb: thumb,
                width: width,
                height: height,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                stepKey: stepKey,
                stage: stage,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required AttachmentRole role,
                Value<String> mime = const Value.absent(),
                required Uint8List bytes,
                Value<Uint8List?> thumb = const Value.absent(),
                Value<int?> width = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<String?> stepKey = const Value.absent(),
                Value<InspectionStage?> stage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentsCompanion.insert(
                id: id,
                itemId: itemId,
                role: role,
                mime: mime,
                bytes: bytes,
                thumb: thumb,
                width: width,
                height: height,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                stepKey: stepKey,
                stage: stage,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttachmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentsTable,
      Attachment,
      $$AttachmentsTableFilterComposer,
      $$AttachmentsTableOrderingComposer,
      $$AttachmentsTableAnnotationComposer,
      $$AttachmentsTableCreateCompanionBuilder,
      $$AttachmentsTableUpdateCompanionBuilder,
      (
        Attachment,
        BaseReferences<_$AppDatabase, $AttachmentsTable, Attachment>,
      ),
      Attachment,
      PrefetchHooks Function()
    >;
typedef $$SyncStatesTableCreateCompanionBuilder =
    SyncStatesCompanion Function({
      required String peerId,
      Value<String?> peerName,
      Value<DateTime?> lastPullAt,
      Value<DateTime?> lastPushAt,
      required DateTime pairedAt,
      Value<String?> peerToken,
      Value<String?> peerHost,
      Value<int?> peerPort,
      Value<DateTime?> lastSyncAt,
      Value<int> autoSync,
      Value<int> rowid,
    });
typedef $$SyncStatesTableUpdateCompanionBuilder =
    SyncStatesCompanion Function({
      Value<String> peerId,
      Value<String?> peerName,
      Value<DateTime?> lastPullAt,
      Value<DateTime?> lastPushAt,
      Value<DateTime> pairedAt,
      Value<String?> peerToken,
      Value<String?> peerHost,
      Value<int?> peerPort,
      Value<DateTime?> lastSyncAt,
      Value<int> autoSync,
      Value<int> rowid,
    });

class $$SyncStatesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get peerId => $composableBuilder(
    column: $table.peerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerName => $composableBuilder(
    column: $table.peerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPullAt => $composableBuilder(
    column: $table.lastPullAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastPushAt => $composableBuilder(
    column: $table.lastPushAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pairedAt => $composableBuilder(
    column: $table.pairedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerToken => $composableBuilder(
    column: $table.peerToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerHost => $composableBuilder(
    column: $table.peerHost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get peerPort => $composableBuilder(
    column: $table.peerPort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get autoSync => $composableBuilder(
    column: $table.autoSync,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get peerId => $composableBuilder(
    column: $table.peerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerName => $composableBuilder(
    column: $table.peerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPullAt => $composableBuilder(
    column: $table.lastPullAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastPushAt => $composableBuilder(
    column: $table.lastPushAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pairedAt => $composableBuilder(
    column: $table.pairedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerToken => $composableBuilder(
    column: $table.peerToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerHost => $composableBuilder(
    column: $table.peerHost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get peerPort => $composableBuilder(
    column: $table.peerPort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get autoSync => $composableBuilder(
    column: $table.autoSync,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get peerId =>
      $composableBuilder(column: $table.peerId, builder: (column) => column);

  GeneratedColumn<String> get peerName =>
      $composableBuilder(column: $table.peerName, builder: (column) => column);

  GeneratedColumn<DateTime> get lastPullAt => $composableBuilder(
    column: $table.lastPullAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastPushAt => $composableBuilder(
    column: $table.lastPushAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pairedAt =>
      $composableBuilder(column: $table.pairedAt, builder: (column) => column);

  GeneratedColumn<String> get peerToken =>
      $composableBuilder(column: $table.peerToken, builder: (column) => column);

  GeneratedColumn<String> get peerHost =>
      $composableBuilder(column: $table.peerHost, builder: (column) => column);

  GeneratedColumn<int> get peerPort =>
      $composableBuilder(column: $table.peerPort, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get autoSync =>
      $composableBuilder(column: $table.autoSync, builder: (column) => column);
}

class $$SyncStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStatesTable,
          SyncState,
          $$SyncStatesTableFilterComposer,
          $$SyncStatesTableOrderingComposer,
          $$SyncStatesTableAnnotationComposer,
          $$SyncStatesTableCreateCompanionBuilder,
          $$SyncStatesTableUpdateCompanionBuilder,
          (
            SyncState,
            BaseReferences<_$AppDatabase, $SyncStatesTable, SyncState>,
          ),
          SyncState,
          PrefetchHooks Function()
        > {
  $$SyncStatesTableTableManager(_$AppDatabase db, $SyncStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> peerId = const Value.absent(),
                Value<String?> peerName = const Value.absent(),
                Value<DateTime?> lastPullAt = const Value.absent(),
                Value<DateTime?> lastPushAt = const Value.absent(),
                Value<DateTime> pairedAt = const Value.absent(),
                Value<String?> peerToken = const Value.absent(),
                Value<String?> peerHost = const Value.absent(),
                Value<int?> peerPort = const Value.absent(),
                Value<DateTime?> lastSyncAt = const Value.absent(),
                Value<int> autoSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion(
                peerId: peerId,
                peerName: peerName,
                lastPullAt: lastPullAt,
                lastPushAt: lastPushAt,
                pairedAt: pairedAt,
                peerToken: peerToken,
                peerHost: peerHost,
                peerPort: peerPort,
                lastSyncAt: lastSyncAt,
                autoSync: autoSync,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String peerId,
                Value<String?> peerName = const Value.absent(),
                Value<DateTime?> lastPullAt = const Value.absent(),
                Value<DateTime?> lastPushAt = const Value.absent(),
                required DateTime pairedAt,
                Value<String?> peerToken = const Value.absent(),
                Value<String?> peerHost = const Value.absent(),
                Value<int?> peerPort = const Value.absent(),
                Value<DateTime?> lastSyncAt = const Value.absent(),
                Value<int> autoSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion.insert(
                peerId: peerId,
                peerName: peerName,
                lastPullAt: lastPullAt,
                lastPushAt: lastPushAt,
                pairedAt: pairedAt,
                peerToken: peerToken,
                peerHost: peerHost,
                peerPort: peerPort,
                lastSyncAt: lastSyncAt,
                autoSync: autoSync,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStatesTable,
      SyncState,
      $$SyncStatesTableFilterComposer,
      $$SyncStatesTableOrderingComposer,
      $$SyncStatesTableAnnotationComposer,
      $$SyncStatesTableCreateCompanionBuilder,
      $$SyncStatesTableUpdateCompanionBuilder,
      (SyncState, BaseReferences<_$AppDatabase, $SyncStatesTable, SyncState>),
      SyncState,
      PrefetchHooks Function()
    >;
typedef $$LocalDevicesTableCreateCompanionBuilder =
    LocalDevicesCompanion Function({
      required String id,
      required String name,
      Value<String> themeMode,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$LocalDevicesTableUpdateCompanionBuilder =
    LocalDevicesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> themeMode,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$LocalDevicesTableFilterComposer
    extends Composer<_$AppDatabase, $LocalDevicesTable> {
  $$LocalDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalDevicesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalDevicesTable> {
  $$LocalDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalDevicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalDevicesTable> {
  $$LocalDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalDevicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalDevicesTable,
          LocalDevice,
          $$LocalDevicesTableFilterComposer,
          $$LocalDevicesTableOrderingComposer,
          $$LocalDevicesTableAnnotationComposer,
          $$LocalDevicesTableCreateCompanionBuilder,
          $$LocalDevicesTableUpdateCompanionBuilder,
          (
            LocalDevice,
            BaseReferences<_$AppDatabase, $LocalDevicesTable, LocalDevice>,
          ),
          LocalDevice,
          PrefetchHooks Function()
        > {
  $$LocalDevicesTableTableManager(_$AppDatabase db, $LocalDevicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDevicesCompanion(
                id: id,
                name: name,
                themeMode: themeMode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> themeMode = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => LocalDevicesCompanion.insert(
                id: id,
                name: name,
                themeMode: themeMode,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalDevicesTable,
      LocalDevice,
      $$LocalDevicesTableFilterComposer,
      $$LocalDevicesTableOrderingComposer,
      $$LocalDevicesTableAnnotationComposer,
      $$LocalDevicesTableCreateCompanionBuilder,
      $$LocalDevicesTableUpdateCompanionBuilder,
      (
        LocalDevice,
        BaseReferences<_$AppDatabase, $LocalDevicesTable, LocalDevice>,
      ),
      LocalDevice,
      PrefetchHooks Function()
    >;
typedef $$DictEntriesTableCreateCompanionBuilder =
    DictEntriesCompanion Function({
      required String id,
      required String kind,
      required String label,
      Value<String?> parentId,
      Value<int> sortOrder,
      Value<int> builtIn,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<int> rowid,
    });
typedef $$DictEntriesTableUpdateCompanionBuilder =
    DictEntriesCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> label,
      Value<String?> parentId,
      Value<int> sortOrder,
      Value<int> builtIn,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<int> rowid,
    });

class $$DictEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DictEntriesTable> {
  $$DictEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get builtIn => $composableBuilder(
    column: $table.builtIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DictEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DictEntriesTable> {
  $$DictEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get builtIn => $composableBuilder(
    column: $table.builtIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DictEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DictEntriesTable> {
  $$DictEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<int> get builtIn =>
      $composableBuilder(column: $table.builtIn, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);
}

class $$DictEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DictEntriesTable,
          DictEntry,
          $$DictEntriesTableFilterComposer,
          $$DictEntriesTableOrderingComposer,
          $$DictEntriesTableAnnotationComposer,
          $$DictEntriesTableCreateCompanionBuilder,
          $$DictEntriesTableUpdateCompanionBuilder,
          (
            DictEntry,
            BaseReferences<_$AppDatabase, $DictEntriesTable, DictEntry>,
          ),
          DictEntry,
          PrefetchHooks Function()
        > {
  $$DictEntriesTableTableManager(_$AppDatabase db, $DictEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DictEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DictEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DictEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> builtIn = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DictEntriesCompanion(
                id: id,
                kind: kind,
                label: label,
                parentId: parentId,
                sortOrder: sortOrder,
                builtIn: builtIn,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String label,
                Value<String?> parentId = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> builtIn = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<int> rowid = const Value.absent(),
              }) => DictEntriesCompanion.insert(
                id: id,
                kind: kind,
                label: label,
                parentId: parentId,
                sortOrder: sortOrder,
                builtIn: builtIn,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DictEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DictEntriesTable,
      DictEntry,
      $$DictEntriesTableFilterComposer,
      $$DictEntriesTableOrderingComposer,
      $$DictEntriesTableAnnotationComposer,
      $$DictEntriesTableCreateCompanionBuilder,
      $$DictEntriesTableUpdateCompanionBuilder,
      (DictEntry, BaseReferences<_$AppDatabase, $DictEntriesTable, DictEntry>),
      DictEntry,
      PrefetchHooks Function()
    >;
typedef $$OperatingCostsTableCreateCompanionBuilder =
    OperatingCostsCompanion Function({
      required String id,
      required DateTime spentAt,
      required String kind,
      required int amountCents,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<int> rowid,
    });
typedef $$OperatingCostsTableUpdateCompanionBuilder =
    OperatingCostsCompanion Function({
      Value<String> id,
      Value<DateTime> spentAt,
      Value<String> kind,
      Value<int> amountCents,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<int> rowid,
    });

class $$OperatingCostsTableFilterComposer
    extends Composer<_$AppDatabase, $OperatingCostsTable> {
  $$OperatingCostsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get spentAt => $composableBuilder(
    column: $table.spentAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OperatingCostsTableOrderingComposer
    extends Composer<_$AppDatabase, $OperatingCostsTable> {
  $$OperatingCostsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get spentAt => $composableBuilder(
    column: $table.spentAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperatingCostsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OperatingCostsTable> {
  $$OperatingCostsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get spentAt =>
      $composableBuilder(column: $table.spentAt, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);
}

class $$OperatingCostsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OperatingCostsTable,
          OperatingCost,
          $$OperatingCostsTableFilterComposer,
          $$OperatingCostsTableOrderingComposer,
          $$OperatingCostsTableAnnotationComposer,
          $$OperatingCostsTableCreateCompanionBuilder,
          $$OperatingCostsTableUpdateCompanionBuilder,
          (
            OperatingCost,
            BaseReferences<_$AppDatabase, $OperatingCostsTable, OperatingCost>,
          ),
          OperatingCost,
          PrefetchHooks Function()
        > {
  $$OperatingCostsTableTableManager(
    _$AppDatabase db,
    $OperatingCostsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperatingCostsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperatingCostsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperatingCostsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> spentAt = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperatingCostsCompanion(
                id: id,
                spentAt: spentAt,
                kind: kind,
                amountCents: amountCents,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime spentAt,
                required String kind,
                required int amountCents,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<int> rowid = const Value.absent(),
              }) => OperatingCostsCompanion.insert(
                id: id,
                spentAt: spentAt,
                kind: kind,
                amountCents: amountCents,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OperatingCostsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OperatingCostsTable,
      OperatingCost,
      $$OperatingCostsTableFilterComposer,
      $$OperatingCostsTableOrderingComposer,
      $$OperatingCostsTableAnnotationComposer,
      $$OperatingCostsTableCreateCompanionBuilder,
      $$OperatingCostsTableUpdateCompanionBuilder,
      (
        OperatingCost,
        BaseReferences<_$AppDatabase, $OperatingCostsTable, OperatingCost>,
      ),
      OperatingCost,
      PrefetchHooks Function()
    >;
typedef $$AfterSalesTableCreateCompanionBuilder =
    AfterSalesCompanion Function({
      required String id,
      required String itemId,
      required String kind,
      required int amountCents,
      required DateTime happenedAt,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<String?> cycleId,
      Value<int> rowid,
    });
typedef $$AfterSalesTableUpdateCompanionBuilder =
    AfterSalesCompanion Function({
      Value<String> id,
      Value<String> itemId,
      Value<String> kind,
      Value<int> amountCents,
      Value<DateTime> happenedAt,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<String?> cycleId,
      Value<int> rowid,
    });

class $$AfterSalesTableFilterComposer
    extends Composer<_$AppDatabase, $AfterSalesTable> {
  $$AfterSalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get happenedAt => $composableBuilder(
    column: $table.happenedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cycleId => $composableBuilder(
    column: $table.cycleId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AfterSalesTableOrderingComposer
    extends Composer<_$AppDatabase, $AfterSalesTable> {
  $$AfterSalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get happenedAt => $composableBuilder(
    column: $table.happenedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cycleId => $composableBuilder(
    column: $table.cycleId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AfterSalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AfterSalesTable> {
  $$AfterSalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get happenedAt => $composableBuilder(
    column: $table.happenedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get cycleId =>
      $composableBuilder(column: $table.cycleId, builder: (column) => column);
}

class $$AfterSalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AfterSalesTable,
          AfterSale,
          $$AfterSalesTableFilterComposer,
          $$AfterSalesTableOrderingComposer,
          $$AfterSalesTableAnnotationComposer,
          $$AfterSalesTableCreateCompanionBuilder,
          $$AfterSalesTableUpdateCompanionBuilder,
          (
            AfterSale,
            BaseReferences<_$AppDatabase, $AfterSalesTable, AfterSale>,
          ),
          AfterSale,
          PrefetchHooks Function()
        > {
  $$AfterSalesTableTableManager(_$AppDatabase db, $AfterSalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AfterSalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AfterSalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AfterSalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<DateTime> happenedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String?> cycleId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AfterSalesCompanion(
                id: id,
                itemId: itemId,
                kind: kind,
                amountCents: amountCents,
                happenedAt: happenedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                cycleId: cycleId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required String kind,
                required int amountCents,
                required DateTime happenedAt,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<String?> cycleId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AfterSalesCompanion.insert(
                id: id,
                itemId: itemId,
                kind: kind,
                amountCents: amountCents,
                happenedAt: happenedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                cycleId: cycleId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AfterSalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AfterSalesTable,
      AfterSale,
      $$AfterSalesTableFilterComposer,
      $$AfterSalesTableOrderingComposer,
      $$AfterSalesTableAnnotationComposer,
      $$AfterSalesTableCreateCompanionBuilder,
      $$AfterSalesTableUpdateCompanionBuilder,
      (AfterSale, BaseReferences<_$AppDatabase, $AfterSalesTable, AfterSale>),
      AfterSale,
      PrefetchHooks Function()
    >;
typedef $$SaleCyclesTableCreateCompanionBuilder =
    SaleCyclesCompanion Function({
      required String id,
      required String itemId,
      required int seq,
      Value<CycleStatus> status,
      Value<int?> sellPriceCents,
      Value<DateTime?> sellDate,
      Value<int> refundCents,
      Value<bool> wasReceived,
      Value<DateTime?> closedAt,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<int> rowid,
    });
typedef $$SaleCyclesTableUpdateCompanionBuilder =
    SaleCyclesCompanion Function({
      Value<String> id,
      Value<String> itemId,
      Value<int> seq,
      Value<CycleStatus> status,
      Value<int?> sellPriceCents,
      Value<DateTime?> sellDate,
      Value<int> refundCents,
      Value<bool> wasReceived,
      Value<DateTime?> closedAt,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<int> rowid,
    });

class $$SaleCyclesTableFilterComposer
    extends Composer<_$AppDatabase, $SaleCyclesTable> {
  $$SaleCyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CycleStatus, CycleStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get sellPriceCents => $composableBuilder(
    column: $table.sellPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sellDate => $composableBuilder(
    column: $table.sellDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refundCents => $composableBuilder(
    column: $table.refundCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wasReceived => $composableBuilder(
    column: $table.wasReceived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get closedAt => $composableBuilder(
    column: $table.closedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SaleCyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleCyclesTable> {
  $$SaleCyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sellPriceCents => $composableBuilder(
    column: $table.sellPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sellDate => $composableBuilder(
    column: $table.sellDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refundCents => $composableBuilder(
    column: $table.refundCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wasReceived => $composableBuilder(
    column: $table.wasReceived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get closedAt => $composableBuilder(
    column: $table.closedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SaleCyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleCyclesTable> {
  $$SaleCyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CycleStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get sellPriceCents => $composableBuilder(
    column: $table.sellPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sellDate =>
      $composableBuilder(column: $table.sellDate, builder: (column) => column);

  GeneratedColumn<int> get refundCents => $composableBuilder(
    column: $table.refundCents,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get wasReceived => $composableBuilder(
    column: $table.wasReceived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);
}

class $$SaleCyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleCyclesTable,
          SaleCycle,
          $$SaleCyclesTableFilterComposer,
          $$SaleCyclesTableOrderingComposer,
          $$SaleCyclesTableAnnotationComposer,
          $$SaleCyclesTableCreateCompanionBuilder,
          $$SaleCyclesTableUpdateCompanionBuilder,
          (
            SaleCycle,
            BaseReferences<_$AppDatabase, $SaleCyclesTable, SaleCycle>,
          ),
          SaleCycle,
          PrefetchHooks Function()
        > {
  $$SaleCyclesTableTableManager(_$AppDatabase db, $SaleCyclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleCyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleCyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleCyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<CycleStatus> status = const Value.absent(),
                Value<int?> sellPriceCents = const Value.absent(),
                Value<DateTime?> sellDate = const Value.absent(),
                Value<int> refundCents = const Value.absent(),
                Value<bool> wasReceived = const Value.absent(),
                Value<DateTime?> closedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SaleCyclesCompanion(
                id: id,
                itemId: itemId,
                seq: seq,
                status: status,
                sellPriceCents: sellPriceCents,
                sellDate: sellDate,
                refundCents: refundCents,
                wasReceived: wasReceived,
                closedAt: closedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required int seq,
                Value<CycleStatus> status = const Value.absent(),
                Value<int?> sellPriceCents = const Value.absent(),
                Value<DateTime?> sellDate = const Value.absent(),
                Value<int> refundCents = const Value.absent(),
                Value<bool> wasReceived = const Value.absent(),
                Value<DateTime?> closedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<int> rowid = const Value.absent(),
              }) => SaleCyclesCompanion.insert(
                id: id,
                itemId: itemId,
                seq: seq,
                status: status,
                sellPriceCents: sellPriceCents,
                sellDate: sellDate,
                refundCents: refundCents,
                wasReceived: wasReceived,
                closedAt: closedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SaleCyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleCyclesTable,
      SaleCycle,
      $$SaleCyclesTableFilterComposer,
      $$SaleCyclesTableOrderingComposer,
      $$SaleCyclesTableAnnotationComposer,
      $$SaleCyclesTableCreateCompanionBuilder,
      $$SaleCyclesTableUpdateCompanionBuilder,
      (SaleCycle, BaseReferences<_$AppDatabase, $SaleCyclesTable, SaleCycle>),
      SaleCycle,
      PrefetchHooks Function()
    >;
typedef $$InspectionsTableCreateCompanionBuilder =
    InspectionsCompanion Function({
      required String id,
      required String itemId,
      required String stepKey,
      required InspectionStage stage,
      required InspectionResult result,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<int> rowid,
    });
typedef $$InspectionsTableUpdateCompanionBuilder =
    InspectionsCompanion Function({
      Value<String> id,
      Value<String> itemId,
      Value<String> stepKey,
      Value<InspectionStage> stage,
      Value<InspectionResult> result,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<int> rowid,
    });

class $$InspectionsTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionsTable> {
  $$InspectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stepKey => $composableBuilder(
    column: $table.stepKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<InspectionStage, InspectionStage, String>
  get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<InspectionResult, InspectionResult, String>
  get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InspectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionsTable> {
  $$InspectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stepKey => $composableBuilder(
    column: $table.stepKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InspectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionsTable> {
  $$InspectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get stepKey =>
      $composableBuilder(column: $table.stepKey, builder: (column) => column);

  GeneratedColumnWithTypeConverter<InspectionStage, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumnWithTypeConverter<InspectionResult, String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);
}

class $$InspectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionsTable,
          Inspection,
          $$InspectionsTableFilterComposer,
          $$InspectionsTableOrderingComposer,
          $$InspectionsTableAnnotationComposer,
          $$InspectionsTableCreateCompanionBuilder,
          $$InspectionsTableUpdateCompanionBuilder,
          (
            Inspection,
            BaseReferences<_$AppDatabase, $InspectionsTable, Inspection>,
          ),
          Inspection,
          PrefetchHooks Function()
        > {
  $$InspectionsTableTableManager(_$AppDatabase db, $InspectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> stepKey = const Value.absent(),
                Value<InspectionStage> stage = const Value.absent(),
                Value<InspectionResult> result = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionsCompanion(
                id: id,
                itemId: itemId,
                stepKey: stepKey,
                stage: stage,
                result: result,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String itemId,
                required String stepKey,
                required InspectionStage stage,
                required InspectionResult result,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<int> rowid = const Value.absent(),
              }) => InspectionsCompanion.insert(
                id: id,
                itemId: itemId,
                stepKey: stepKey,
                stage: stage,
                result: result,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InspectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionsTable,
      Inspection,
      $$InspectionsTableFilterComposer,
      $$InspectionsTableOrderingComposer,
      $$InspectionsTableAnnotationComposer,
      $$InspectionsTableCreateCompanionBuilder,
      $$InspectionsTableUpdateCompanionBuilder,
      (
        Inspection,
        BaseReferences<_$AppDatabase, $InspectionsTable, Inspection>,
      ),
      Inspection,
      PrefetchHooks Function()
    >;
typedef $$StaffTableCreateCompanionBuilder =
    StaffCompanion Function({
      required String id,
      required String name,
      Value<String?> pinSalt,
      Value<String?> pinHash,
      Value<DateTime?> pinUpdatedAt,
      Value<String?> pinResetBy,
      Value<int> builtIn,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deviceId,
      Value<int> rowid,
    });
typedef $$StaffTableUpdateCompanionBuilder =
    StaffCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> pinSalt,
      Value<String?> pinHash,
      Value<DateTime?> pinUpdatedAt,
      Value<String?> pinResetBy,
      Value<int> builtIn,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deviceId,
      Value<int> rowid,
    });

class $$StaffTableFilterComposer extends Composer<_$AppDatabase, $StaffTable> {
  $$StaffTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pinUpdatedAt => $composableBuilder(
    column: $table.pinUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinResetBy => $composableBuilder(
    column: $table.pinResetBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get builtIn => $composableBuilder(
    column: $table.builtIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StaffTableOrderingComposer
    extends Composer<_$AppDatabase, $StaffTable> {
  $$StaffTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pinUpdatedAt => $composableBuilder(
    column: $table.pinUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinResetBy => $composableBuilder(
    column: $table.pinResetBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get builtIn => $composableBuilder(
    column: $table.builtIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StaffTableAnnotationComposer
    extends Composer<_$AppDatabase, $StaffTable> {
  $$StaffTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<DateTime> get pinUpdatedAt => $composableBuilder(
    column: $table.pinUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinResetBy => $composableBuilder(
    column: $table.pinResetBy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get builtIn =>
      $composableBuilder(column: $table.builtIn, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);
}

class $$StaffTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StaffTable,
          StaffData,
          $$StaffTableFilterComposer,
          $$StaffTableOrderingComposer,
          $$StaffTableAnnotationComposer,
          $$StaffTableCreateCompanionBuilder,
          $$StaffTableUpdateCompanionBuilder,
          (StaffData, BaseReferences<_$AppDatabase, $StaffTable, StaffData>),
          StaffData,
          PrefetchHooks Function()
        > {
  $$StaffTableTableManager(_$AppDatabase db, $StaffTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StaffTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StaffTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StaffTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> pinSalt = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<DateTime?> pinUpdatedAt = const Value.absent(),
                Value<String?> pinResetBy = const Value.absent(),
                Value<int> builtIn = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StaffCompanion(
                id: id,
                name: name,
                pinSalt: pinSalt,
                pinHash: pinHash,
                pinUpdatedAt: pinUpdatedAt,
                pinResetBy: pinResetBy,
                builtIn: builtIn,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> pinSalt = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<DateTime?> pinUpdatedAt = const Value.absent(),
                Value<String?> pinResetBy = const Value.absent(),
                Value<int> builtIn = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deviceId,
                Value<int> rowid = const Value.absent(),
              }) => StaffCompanion.insert(
                id: id,
                name: name,
                pinSalt: pinSalt,
                pinHash: pinHash,
                pinUpdatedAt: pinUpdatedAt,
                pinResetBy: pinResetBy,
                builtIn: builtIn,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deviceId: deviceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StaffTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StaffTable,
      StaffData,
      $$StaffTableFilterComposer,
      $$StaffTableOrderingComposer,
      $$StaffTableAnnotationComposer,
      $$StaffTableCreateCompanionBuilder,
      $$StaffTableUpdateCompanionBuilder,
      (StaffData, BaseReferences<_$AppDatabase, $StaffTable, StaffData>),
      StaffData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ItemsTableTableManager get items =>
      $$ItemsTableTableManager(_db, _db.items);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$AttachmentsTableTableManager get attachments =>
      $$AttachmentsTableTableManager(_db, _db.attachments);
  $$SyncStatesTableTableManager get syncStates =>
      $$SyncStatesTableTableManager(_db, _db.syncStates);
  $$LocalDevicesTableTableManager get localDevices =>
      $$LocalDevicesTableTableManager(_db, _db.localDevices);
  $$DictEntriesTableTableManager get dictEntries =>
      $$DictEntriesTableTableManager(_db, _db.dictEntries);
  $$OperatingCostsTableTableManager get operatingCosts =>
      $$OperatingCostsTableTableManager(_db, _db.operatingCosts);
  $$AfterSalesTableTableManager get afterSales =>
      $$AfterSalesTableTableManager(_db, _db.afterSales);
  $$SaleCyclesTableTableManager get saleCycles =>
      $$SaleCyclesTableTableManager(_db, _db.saleCycles);
  $$InspectionsTableTableManager get inspections =>
      $$InspectionsTableTableManager(_db, _db.inspections);
  $$StaffTableTableManager get staff =>
      $$StaffTableTableManager(_db, _db.staff);
}
