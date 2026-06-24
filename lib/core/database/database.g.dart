// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProductsTable extends Products with TableInfo<$ProductsTable, Product> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<Product> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Product map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Product(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class Product extends DataClass implements Insertable<Product> {
  final int id;
  final String name;
  const Product({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(id: Value(id), name: Value(name));
  }

  factory Product.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Product(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  Product copyWith({int? id, String? name}) =>
      Product(id: id ?? this.id, name: name ?? this.name);
  Product copyWithCompanion(ProductsCompanion data) {
    return Product(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Product(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Product && other.id == this.id && other.name == this.name);
}

class ProductsCompanion extends UpdateCompanion<Product> {
  final Value<int> id;
  final Value<String> name;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<Product> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  ProductsCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return ProductsCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $BomsTable extends Boms with TableInfo<$BomsTable, Bom> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BomsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, productId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'boms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bom> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bom map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bom(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BomsTable createAlias(String alias) {
    return $BomsTable(attachedDatabase, alias);
  }
}

class Bom extends DataClass implements Insertable<Bom> {
  final int id;
  final String name;
  final int productId;
  final DateTime createdAt;
  const Bom({
    required this.id,
    required this.name,
    required this.productId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['product_id'] = Variable<int>(productId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BomsCompanion toCompanion(bool nullToAbsent) {
    return BomsCompanion(
      id: Value(id),
      name: Value(name),
      productId: Value(productId),
      createdAt: Value(createdAt),
    );
  }

  factory Bom.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bom(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      productId: serializer.fromJson<int>(json['productId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'productId': serializer.toJson<int>(productId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Bom copyWith({int? id, String? name, int? productId, DateTime? createdAt}) =>
      Bom(
        id: id ?? this.id,
        name: name ?? this.name,
        productId: productId ?? this.productId,
        createdAt: createdAt ?? this.createdAt,
      );
  Bom copyWithCompanion(BomsCompanion data) {
    return Bom(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      productId: data.productId.present ? data.productId.value : this.productId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bom(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('productId: $productId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, productId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bom &&
          other.id == this.id &&
          other.name == this.name &&
          other.productId == this.productId &&
          other.createdAt == this.createdAt);
}

class BomsCompanion extends UpdateCompanion<Bom> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> productId;
  final Value<DateTime> createdAt;
  const BomsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.productId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BomsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int productId,
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       productId = Value(productId);
  static Insertable<Bom> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? productId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (productId != null) 'product_id': productId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BomsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? productId,
    Value<DateTime>? createdAt,
  }) {
    return BomsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      productId: productId ?? this.productId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BomsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('productId: $productId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BomComponentsTable extends BomComponents
    with TableInfo<$BomComponentsTable, BomComponent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BomComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _bomIdMeta = const VerificationMeta('bomId');
  @override
  late final GeneratedColumn<int> bomId = GeneratedColumn<int>(
    'bom_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES boms (id)',
    ),
  );
  static const VerificationMeta _materialNameMeta = const VerificationMeta(
    'materialName',
  );
  @override
  late final GeneratedColumn<String> materialName = GeneratedColumn<String>(
    'material_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityPerUnitMeta = const VerificationMeta(
    'quantityPerUnit',
  );
  @override
  late final GeneratedColumn<double> quantityPerUnit = GeneratedColumn<double>(
    'quantity_per_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bomId,
    materialName,
    quantityPerUnit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bom_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<BomComponent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bom_id')) {
      context.handle(
        _bomIdMeta,
        bomId.isAcceptableOrUnknown(data['bom_id']!, _bomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bomIdMeta);
    }
    if (data.containsKey('material_name')) {
      context.handle(
        _materialNameMeta,
        materialName.isAcceptableOrUnknown(
          data['material_name']!,
          _materialNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_materialNameMeta);
    }
    if (data.containsKey('quantity_per_unit')) {
      context.handle(
        _quantityPerUnitMeta,
        quantityPerUnit.isAcceptableOrUnknown(
          data['quantity_per_unit']!,
          _quantityPerUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityPerUnitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BomComponent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BomComponent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bom_id'],
      )!,
      materialName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_name'],
      )!,
      quantityPerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_per_unit'],
      )!,
    );
  }

  @override
  $BomComponentsTable createAlias(String alias) {
    return $BomComponentsTable(attachedDatabase, alias);
  }
}

class BomComponent extends DataClass implements Insertable<BomComponent> {
  final int id;
  final int bomId;
  final String materialName;
  final double quantityPerUnit;
  const BomComponent({
    required this.id,
    required this.bomId,
    required this.materialName,
    required this.quantityPerUnit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bom_id'] = Variable<int>(bomId);
    map['material_name'] = Variable<String>(materialName);
    map['quantity_per_unit'] = Variable<double>(quantityPerUnit);
    return map;
  }

  BomComponentsCompanion toCompanion(bool nullToAbsent) {
    return BomComponentsCompanion(
      id: Value(id),
      bomId: Value(bomId),
      materialName: Value(materialName),
      quantityPerUnit: Value(quantityPerUnit),
    );
  }

  factory BomComponent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BomComponent(
      id: serializer.fromJson<int>(json['id']),
      bomId: serializer.fromJson<int>(json['bomId']),
      materialName: serializer.fromJson<String>(json['materialName']),
      quantityPerUnit: serializer.fromJson<double>(json['quantityPerUnit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bomId': serializer.toJson<int>(bomId),
      'materialName': serializer.toJson<String>(materialName),
      'quantityPerUnit': serializer.toJson<double>(quantityPerUnit),
    };
  }

  BomComponent copyWith({
    int? id,
    int? bomId,
    String? materialName,
    double? quantityPerUnit,
  }) => BomComponent(
    id: id ?? this.id,
    bomId: bomId ?? this.bomId,
    materialName: materialName ?? this.materialName,
    quantityPerUnit: quantityPerUnit ?? this.quantityPerUnit,
  );
  BomComponent copyWithCompanion(BomComponentsCompanion data) {
    return BomComponent(
      id: data.id.present ? data.id.value : this.id,
      bomId: data.bomId.present ? data.bomId.value : this.bomId,
      materialName: data.materialName.present
          ? data.materialName.value
          : this.materialName,
      quantityPerUnit: data.quantityPerUnit.present
          ? data.quantityPerUnit.value
          : this.quantityPerUnit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BomComponent(')
          ..write('id: $id, ')
          ..write('bomId: $bomId, ')
          ..write('materialName: $materialName, ')
          ..write('quantityPerUnit: $quantityPerUnit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, bomId, materialName, quantityPerUnit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BomComponent &&
          other.id == this.id &&
          other.bomId == this.bomId &&
          other.materialName == this.materialName &&
          other.quantityPerUnit == this.quantityPerUnit);
}

class BomComponentsCompanion extends UpdateCompanion<BomComponent> {
  final Value<int> id;
  final Value<int> bomId;
  final Value<String> materialName;
  final Value<double> quantityPerUnit;
  const BomComponentsCompanion({
    this.id = const Value.absent(),
    this.bomId = const Value.absent(),
    this.materialName = const Value.absent(),
    this.quantityPerUnit = const Value.absent(),
  });
  BomComponentsCompanion.insert({
    this.id = const Value.absent(),
    required int bomId,
    required String materialName,
    required double quantityPerUnit,
  }) : bomId = Value(bomId),
       materialName = Value(materialName),
       quantityPerUnit = Value(quantityPerUnit);
  static Insertable<BomComponent> custom({
    Expression<int>? id,
    Expression<int>? bomId,
    Expression<String>? materialName,
    Expression<double>? quantityPerUnit,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bomId != null) 'bom_id': bomId,
      if (materialName != null) 'material_name': materialName,
      if (quantityPerUnit != null) 'quantity_per_unit': quantityPerUnit,
    });
  }

  BomComponentsCompanion copyWith({
    Value<int>? id,
    Value<int>? bomId,
    Value<String>? materialName,
    Value<double>? quantityPerUnit,
  }) {
    return BomComponentsCompanion(
      id: id ?? this.id,
      bomId: bomId ?? this.bomId,
      materialName: materialName ?? this.materialName,
      quantityPerUnit: quantityPerUnit ?? this.quantityPerUnit,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bomId.present) {
      map['bom_id'] = Variable<int>(bomId.value);
    }
    if (materialName.present) {
      map['material_name'] = Variable<String>(materialName.value);
    }
    if (quantityPerUnit.present) {
      map['quantity_per_unit'] = Variable<double>(quantityPerUnit.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BomComponentsCompanion(')
          ..write('id: $id, ')
          ..write('bomId: $bomId, ')
          ..write('materialName: $materialName, ')
          ..write('quantityPerUnit: $quantityPerUnit')
          ..write(')'))
        .toString();
  }
}

class $ProductionBatchesTable extends ProductionBatches
    with TableInfo<$ProductionBatchesTable, ProductionBatche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductionBatchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _batchNumberMeta = const VerificationMeta(
    'batchNumber',
  );
  @override
  late final GeneratedColumn<String> batchNumber = GeneratedColumn<String>(
    'batch_number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id)',
    ),
  );
  static const VerificationMeta _expectedQuantityMeta = const VerificationMeta(
    'expectedQuantity',
  );
  @override
  late final GeneratedColumn<double> expectedQuantity = GeneratedColumn<double>(
    'expected_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualQuantityMeta = const VerificationMeta(
    'actualQuantity',
  );
  @override
  late final GeneratedColumn<double> actualQuantity = GeneratedColumn<double>(
    'actual_quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    batchNumber,
    productId,
    expectedQuantity,
    actualQuantity,
    status,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'production_batches';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductionBatche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('batch_number')) {
      context.handle(
        _batchNumberMeta,
        batchNumber.isAcceptableOrUnknown(
          data['batch_number']!,
          _batchNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_batchNumberMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('expected_quantity')) {
      context.handle(
        _expectedQuantityMeta,
        expectedQuantity.isAcceptableOrUnknown(
          data['expected_quantity']!,
          _expectedQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedQuantityMeta);
    }
    if (data.containsKey('actual_quantity')) {
      context.handle(
        _actualQuantityMeta,
        actualQuantity.isAcceptableOrUnknown(
          data['actual_quantity']!,
          _actualQuantityMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductionBatche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductionBatche(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      batchNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_number'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      expectedQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expected_quantity'],
      )!,
      actualQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_quantity'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProductionBatchesTable createAlias(String alias) {
    return $ProductionBatchesTable(attachedDatabase, alias);
  }
}

class ProductionBatche extends DataClass
    implements Insertable<ProductionBatche> {
  final int id;
  final String batchNumber;
  final int productId;
  final double expectedQuantity;
  final double? actualQuantity;
  final String status;
  final DateTime createdAt;
  const ProductionBatche({
    required this.id,
    required this.batchNumber,
    required this.productId,
    required this.expectedQuantity,
    this.actualQuantity,
    required this.status,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['batch_number'] = Variable<String>(batchNumber);
    map['product_id'] = Variable<int>(productId);
    map['expected_quantity'] = Variable<double>(expectedQuantity);
    if (!nullToAbsent || actualQuantity != null) {
      map['actual_quantity'] = Variable<double>(actualQuantity);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProductionBatchesCompanion toCompanion(bool nullToAbsent) {
    return ProductionBatchesCompanion(
      id: Value(id),
      batchNumber: Value(batchNumber),
      productId: Value(productId),
      expectedQuantity: Value(expectedQuantity),
      actualQuantity: actualQuantity == null && nullToAbsent
          ? const Value.absent()
          : Value(actualQuantity),
      status: Value(status),
      createdAt: Value(createdAt),
    );
  }

  factory ProductionBatche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductionBatche(
      id: serializer.fromJson<int>(json['id']),
      batchNumber: serializer.fromJson<String>(json['batchNumber']),
      productId: serializer.fromJson<int>(json['productId']),
      expectedQuantity: serializer.fromJson<double>(json['expectedQuantity']),
      actualQuantity: serializer.fromJson<double?>(json['actualQuantity']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'batchNumber': serializer.toJson<String>(batchNumber),
      'productId': serializer.toJson<int>(productId),
      'expectedQuantity': serializer.toJson<double>(expectedQuantity),
      'actualQuantity': serializer.toJson<double?>(actualQuantity),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProductionBatche copyWith({
    int? id,
    String? batchNumber,
    int? productId,
    double? expectedQuantity,
    Value<double?> actualQuantity = const Value.absent(),
    String? status,
    DateTime? createdAt,
  }) => ProductionBatche(
    id: id ?? this.id,
    batchNumber: batchNumber ?? this.batchNumber,
    productId: productId ?? this.productId,
    expectedQuantity: expectedQuantity ?? this.expectedQuantity,
    actualQuantity: actualQuantity.present
        ? actualQuantity.value
        : this.actualQuantity,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
  );
  ProductionBatche copyWithCompanion(ProductionBatchesCompanion data) {
    return ProductionBatche(
      id: data.id.present ? data.id.value : this.id,
      batchNumber: data.batchNumber.present
          ? data.batchNumber.value
          : this.batchNumber,
      productId: data.productId.present ? data.productId.value : this.productId,
      expectedQuantity: data.expectedQuantity.present
          ? data.expectedQuantity.value
          : this.expectedQuantity,
      actualQuantity: data.actualQuantity.present
          ? data.actualQuantity.value
          : this.actualQuantity,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductionBatche(')
          ..write('id: $id, ')
          ..write('batchNumber: $batchNumber, ')
          ..write('productId: $productId, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('actualQuantity: $actualQuantity, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    batchNumber,
    productId,
    expectedQuantity,
    actualQuantity,
    status,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductionBatche &&
          other.id == this.id &&
          other.batchNumber == this.batchNumber &&
          other.productId == this.productId &&
          other.expectedQuantity == this.expectedQuantity &&
          other.actualQuantity == this.actualQuantity &&
          other.status == this.status &&
          other.createdAt == this.createdAt);
}

class ProductionBatchesCompanion extends UpdateCompanion<ProductionBatche> {
  final Value<int> id;
  final Value<String> batchNumber;
  final Value<int> productId;
  final Value<double> expectedQuantity;
  final Value<double?> actualQuantity;
  final Value<String> status;
  final Value<DateTime> createdAt;
  const ProductionBatchesCompanion({
    this.id = const Value.absent(),
    this.batchNumber = const Value.absent(),
    this.productId = const Value.absent(),
    this.expectedQuantity = const Value.absent(),
    this.actualQuantity = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProductionBatchesCompanion.insert({
    this.id = const Value.absent(),
    required String batchNumber,
    required int productId,
    required double expectedQuantity,
    this.actualQuantity = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : batchNumber = Value(batchNumber),
       productId = Value(productId),
       expectedQuantity = Value(expectedQuantity);
  static Insertable<ProductionBatche> custom({
    Expression<int>? id,
    Expression<String>? batchNumber,
    Expression<int>? productId,
    Expression<double>? expectedQuantity,
    Expression<double>? actualQuantity,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (batchNumber != null) 'batch_number': batchNumber,
      if (productId != null) 'product_id': productId,
      if (expectedQuantity != null) 'expected_quantity': expectedQuantity,
      if (actualQuantity != null) 'actual_quantity': actualQuantity,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProductionBatchesCompanion copyWith({
    Value<int>? id,
    Value<String>? batchNumber,
    Value<int>? productId,
    Value<double>? expectedQuantity,
    Value<double?>? actualQuantity,
    Value<String>? status,
    Value<DateTime>? createdAt,
  }) {
    return ProductionBatchesCompanion(
      id: id ?? this.id,
      batchNumber: batchNumber ?? this.batchNumber,
      productId: productId ?? this.productId,
      expectedQuantity: expectedQuantity ?? this.expectedQuantity,
      actualQuantity: actualQuantity ?? this.actualQuantity,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (batchNumber.present) {
      map['batch_number'] = Variable<String>(batchNumber.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (expectedQuantity.present) {
      map['expected_quantity'] = Variable<double>(expectedQuantity.value);
    }
    if (actualQuantity.present) {
      map['actual_quantity'] = Variable<double>(actualQuantity.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductionBatchesCompanion(')
          ..write('id: $id, ')
          ..write('batchNumber: $batchNumber, ')
          ..write('productId: $productId, ')
          ..write('expectedQuantity: $expectedQuantity, ')
          ..write('actualQuantity: $actualQuantity, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $VariancesTable extends Variances
    with TableInfo<$VariancesTable, Variance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VariancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<int> batchId = GeneratedColumn<int>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES production_batches (id)',
    ),
  );
  static const VerificationMeta _varianceQtyMeta = const VerificationMeta(
    'varianceQty',
  );
  @override
  late final GeneratedColumn<double> varianceQty = GeneratedColumn<double>(
    'variance_qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remarksMeta = const VerificationMeta(
    'remarks',
  );
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
    'remarks',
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    batchId,
    varianceQty,
    reason,
    remarks,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'variances';
  @override
  VerificationContext validateIntegrity(
    Insertable<Variance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('variance_qty')) {
      context.handle(
        _varianceQtyMeta,
        varianceQty.isAcceptableOrUnknown(
          data['variance_qty']!,
          _varianceQtyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_varianceQtyMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(
        _remarksMeta,
        remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Variance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Variance(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}batch_id'],
      )!,
      varianceQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}variance_qty'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      remarks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remarks'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VariancesTable createAlias(String alias) {
    return $VariancesTable(attachedDatabase, alias);
  }
}

class Variance extends DataClass implements Insertable<Variance> {
  final int id;
  final int batchId;
  final double varianceQty;
  final String reason;
  final String? remarks;
  final DateTime createdAt;
  const Variance({
    required this.id,
    required this.batchId,
    required this.varianceQty,
    required this.reason,
    this.remarks,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['batch_id'] = Variable<int>(batchId);
    map['variance_qty'] = Variable<double>(varianceQty);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VariancesCompanion toCompanion(bool nullToAbsent) {
    return VariancesCompanion(
      id: Value(id),
      batchId: Value(batchId),
      varianceQty: Value(varianceQty),
      reason: Value(reason),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
      createdAt: Value(createdAt),
    );
  }

  factory Variance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Variance(
      id: serializer.fromJson<int>(json['id']),
      batchId: serializer.fromJson<int>(json['batchId']),
      varianceQty: serializer.fromJson<double>(json['varianceQty']),
      reason: serializer.fromJson<String>(json['reason']),
      remarks: serializer.fromJson<String?>(json['remarks']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'batchId': serializer.toJson<int>(batchId),
      'varianceQty': serializer.toJson<double>(varianceQty),
      'reason': serializer.toJson<String>(reason),
      'remarks': serializer.toJson<String?>(remarks),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Variance copyWith({
    int? id,
    int? batchId,
    double? varianceQty,
    String? reason,
    Value<String?> remarks = const Value.absent(),
    DateTime? createdAt,
  }) => Variance(
    id: id ?? this.id,
    batchId: batchId ?? this.batchId,
    varianceQty: varianceQty ?? this.varianceQty,
    reason: reason ?? this.reason,
    remarks: remarks.present ? remarks.value : this.remarks,
    createdAt: createdAt ?? this.createdAt,
  );
  Variance copyWithCompanion(VariancesCompanion data) {
    return Variance(
      id: data.id.present ? data.id.value : this.id,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      varianceQty: data.varianceQty.present
          ? data.varianceQty.value
          : this.varianceQty,
      reason: data.reason.present ? data.reason.value : this.reason,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Variance(')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('varianceQty: $varianceQty, ')
          ..write('reason: $reason, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, batchId, varianceQty, reason, remarks, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Variance &&
          other.id == this.id &&
          other.batchId == this.batchId &&
          other.varianceQty == this.varianceQty &&
          other.reason == this.reason &&
          other.remarks == this.remarks &&
          other.createdAt == this.createdAt);
}

class VariancesCompanion extends UpdateCompanion<Variance> {
  final Value<int> id;
  final Value<int> batchId;
  final Value<double> varianceQty;
  final Value<String> reason;
  final Value<String?> remarks;
  final Value<DateTime> createdAt;
  const VariancesCompanion({
    this.id = const Value.absent(),
    this.batchId = const Value.absent(),
    this.varianceQty = const Value.absent(),
    this.reason = const Value.absent(),
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VariancesCompanion.insert({
    this.id = const Value.absent(),
    required int batchId,
    required double varianceQty,
    required String reason,
    this.remarks = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : batchId = Value(batchId),
       varianceQty = Value(varianceQty),
       reason = Value(reason);
  static Insertable<Variance> custom({
    Expression<int>? id,
    Expression<int>? batchId,
    Expression<double>? varianceQty,
    Expression<String>? reason,
    Expression<String>? remarks,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (batchId != null) 'batch_id': batchId,
      if (varianceQty != null) 'variance_qty': varianceQty,
      if (reason != null) 'reason': reason,
      if (remarks != null) 'remarks': remarks,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VariancesCompanion copyWith({
    Value<int>? id,
    Value<int>? batchId,
    Value<double>? varianceQty,
    Value<String>? reason,
    Value<String?>? remarks,
    Value<DateTime>? createdAt,
  }) {
    return VariancesCompanion(
      id: id ?? this.id,
      batchId: batchId ?? this.batchId,
      varianceQty: varianceQty ?? this.varianceQty,
      reason: reason ?? this.reason,
      remarks: remarks ?? this.remarks,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<int>(batchId.value);
    }
    if (varianceQty.present) {
      map['variance_qty'] = Variable<double>(varianceQty.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VariancesCompanion(')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('varianceQty: $varianceQty, ')
          ..write('reason: $reason, ')
          ..write('remarks: $remarks, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $BomsTable boms = $BomsTable(this);
  late final $BomComponentsTable bomComponents = $BomComponentsTable(this);
  late final $ProductionBatchesTable productionBatches =
      $ProductionBatchesTable(this);
  late final $VariancesTable variances = $VariancesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    products,
    boms,
    bomComponents,
    productionBatches,
    variances,
  ];
}

typedef $$ProductsTableCreateCompanionBuilder =
    ProductsCompanion Function({Value<int> id, required String name});
typedef $$ProductsTableUpdateCompanionBuilder =
    ProductsCompanion Function({Value<int> id, Value<String> name});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, Product> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BomsTable, List<Bom>> _bomsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.boms,
    aliasName: $_aliasNameGenerator(db.products.id, db.boms.productId),
  );

  $$BomsTableProcessedTableManager get bomsRefs {
    final manager = $$BomsTableTableManager(
      $_db,
      $_db.boms,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_bomsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductionBatchesTable, List<ProductionBatche>>
  _productionBatchesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.productionBatches,
        aliasName: $_aliasNameGenerator(
          db.products.id,
          db.productionBatches.productId,
        ),
      );

  $$ProductionBatchesTableProcessedTableManager get productionBatchesRefs {
    final manager = $$ProductionBatchesTableTableManager(
      $_db,
      $_db.productionBatches,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _productionBatchesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> bomsRefs(
    Expression<bool> Function($$BomsTableFilterComposer f) f,
  ) {
    final $$BomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.boms,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomsTableFilterComposer(
            $db: $db,
            $table: $db.boms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> productionBatchesRefs(
    Expression<bool> Function($$ProductionBatchesTableFilterComposer f) f,
  ) {
    final $$ProductionBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.productionBatches,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionBatchesTableFilterComposer(
            $db: $db,
            $table: $db.productionBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> bomsRefs<T extends Object>(
    Expression<T> Function($$BomsTableAnnotationComposer a) f,
  ) {
    final $$BomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.boms,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomsTableAnnotationComposer(
            $db: $db,
            $table: $db.boms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> productionBatchesRefs<T extends Object>(
    Expression<T> Function($$ProductionBatchesTableAnnotationComposer a) f,
  ) {
    final $$ProductionBatchesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.productionBatches,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductionBatchesTableAnnotationComposer(
                $db: $db,
                $table: $db.productionBatches,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          Product,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (Product, $$ProductsTableReferences),
          Product,
          PrefetchHooks Function({bool bomsRefs, bool productionBatchesRefs})
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => ProductsCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  ProductsCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({bomsRefs = false, productionBatchesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (bomsRefs) db.boms,
                    if (productionBatchesRefs) db.productionBatches,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (bomsRefs)
                        await $_getPrefetchedData<Product, $ProductsTable, Bom>(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._bomsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(db, table, p0).bomsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.productId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (productionBatchesRefs)
                        await $_getPrefetchedData<
                          Product,
                          $ProductsTable,
                          ProductionBatche
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._productionBatchesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).productionBatchesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.productId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      Product,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (Product, $$ProductsTableReferences),
      Product,
      PrefetchHooks Function({bool bomsRefs, bool productionBatchesRefs})
    >;
typedef $$BomsTableCreateCompanionBuilder =
    BomsCompanion Function({
      Value<int> id,
      required String name,
      required int productId,
      Value<DateTime> createdAt,
    });
typedef $$BomsTableUpdateCompanionBuilder =
    BomsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> productId,
      Value<DateTime> createdAt,
    });

final class $$BomsTableReferences
    extends BaseReferences<_$AppDatabase, $BomsTable, Bom> {
  $$BomsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductsTable _productIdTable(_$AppDatabase db) => db.products
      .createAlias($_aliasNameGenerator(db.boms.productId, db.products.id));

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$BomComponentsTable, List<BomComponent>>
  _bomComponentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.bomComponents,
    aliasName: $_aliasNameGenerator(db.boms.id, db.bomComponents.bomId),
  );

  $$BomComponentsTableProcessedTableManager get bomComponentsRefs {
    final manager = $$BomComponentsTableTableManager(
      $_db,
      $_db.bomComponents,
    ).filter((f) => f.bomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_bomComponentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BomsTableFilterComposer extends Composer<_$AppDatabase, $BomsTable> {
  $$BomsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> bomComponentsRefs(
    Expression<bool> Function($$BomComponentsTableFilterComposer f) f,
  ) {
    final $$BomComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bomComponents,
      getReferencedColumn: (t) => t.bomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomComponentsTableFilterComposer(
            $db: $db,
            $table: $db.bomComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BomsTableOrderingComposer extends Composer<_$AppDatabase, $BomsTable> {
  $$BomsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BomsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BomsTable> {
  $$BomsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> bomComponentsRefs<T extends Object>(
    Expression<T> Function($$BomComponentsTableAnnotationComposer a) f,
  ) {
    final $$BomComponentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bomComponents,
      getReferencedColumn: (t) => t.bomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomComponentsTableAnnotationComposer(
            $db: $db,
            $table: $db.bomComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BomsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BomsTable,
          Bom,
          $$BomsTableFilterComposer,
          $$BomsTableOrderingComposer,
          $$BomsTableAnnotationComposer,
          $$BomsTableCreateCompanionBuilder,
          $$BomsTableUpdateCompanionBuilder,
          (Bom, $$BomsTableReferences),
          Bom,
          PrefetchHooks Function({bool productId, bool bomComponentsRefs})
        > {
  $$BomsTableTableManager(_$AppDatabase db, $BomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BomsCompanion(
                id: id,
                name: name,
                productId: productId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int productId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => BomsCompanion.insert(
                id: id,
                name: name,
                productId: productId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$BomsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({productId = false, bomComponentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (bomComponentsRefs) db.bomComponents,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (productId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.productId,
                                    referencedTable: $$BomsTableReferences
                                        ._productIdTable(db),
                                    referencedColumn: $$BomsTableReferences
                                        ._productIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (bomComponentsRefs)
                        await $_getPrefetchedData<
                          Bom,
                          $BomsTable,
                          BomComponent
                        >(
                          currentTable: table,
                          referencedTable: $$BomsTableReferences
                              ._bomComponentsRefsTable(db),
                          managerFromTypedResult: (p0) => $$BomsTableReferences(
                            db,
                            table,
                            p0,
                          ).bomComponentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.bomId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BomsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BomsTable,
      Bom,
      $$BomsTableFilterComposer,
      $$BomsTableOrderingComposer,
      $$BomsTableAnnotationComposer,
      $$BomsTableCreateCompanionBuilder,
      $$BomsTableUpdateCompanionBuilder,
      (Bom, $$BomsTableReferences),
      Bom,
      PrefetchHooks Function({bool productId, bool bomComponentsRefs})
    >;
typedef $$BomComponentsTableCreateCompanionBuilder =
    BomComponentsCompanion Function({
      Value<int> id,
      required int bomId,
      required String materialName,
      required double quantityPerUnit,
    });
typedef $$BomComponentsTableUpdateCompanionBuilder =
    BomComponentsCompanion Function({
      Value<int> id,
      Value<int> bomId,
      Value<String> materialName,
      Value<double> quantityPerUnit,
    });

final class $$BomComponentsTableReferences
    extends BaseReferences<_$AppDatabase, $BomComponentsTable, BomComponent> {
  $$BomComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BomsTable _bomIdTable(_$AppDatabase db) => db.boms.createAlias(
    $_aliasNameGenerator(db.bomComponents.bomId, db.boms.id),
  );

  $$BomsTableProcessedTableManager get bomId {
    final $_column = $_itemColumn<int>('bom_id')!;

    final manager = $$BomsTableTableManager(
      $_db,
      $_db.boms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BomComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $BomComponentsTable> {
  $$BomComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityPerUnit => $composableBuilder(
    column: $table.quantityPerUnit,
    builder: (column) => ColumnFilters(column),
  );

  $$BomsTableFilterComposer get bomId {
    final $$BomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bomId,
      referencedTable: $db.boms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomsTableFilterComposer(
            $db: $db,
            $table: $db.boms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BomComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $BomComponentsTable> {
  $$BomComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityPerUnit => $composableBuilder(
    column: $table.quantityPerUnit,
    builder: (column) => ColumnOrderings(column),
  );

  $$BomsTableOrderingComposer get bomId {
    final $$BomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bomId,
      referencedTable: $db.boms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomsTableOrderingComposer(
            $db: $db,
            $table: $db.boms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BomComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BomComponentsTable> {
  $$BomComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get materialName => $composableBuilder(
    column: $table.materialName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantityPerUnit => $composableBuilder(
    column: $table.quantityPerUnit,
    builder: (column) => column,
  );

  $$BomsTableAnnotationComposer get bomId {
    final $$BomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bomId,
      referencedTable: $db.boms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BomsTableAnnotationComposer(
            $db: $db,
            $table: $db.boms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BomComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BomComponentsTable,
          BomComponent,
          $$BomComponentsTableFilterComposer,
          $$BomComponentsTableOrderingComposer,
          $$BomComponentsTableAnnotationComposer,
          $$BomComponentsTableCreateCompanionBuilder,
          $$BomComponentsTableUpdateCompanionBuilder,
          (BomComponent, $$BomComponentsTableReferences),
          BomComponent,
          PrefetchHooks Function({bool bomId})
        > {
  $$BomComponentsTableTableManager(_$AppDatabase db, $BomComponentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BomComponentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BomComponentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BomComponentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bomId = const Value.absent(),
                Value<String> materialName = const Value.absent(),
                Value<double> quantityPerUnit = const Value.absent(),
              }) => BomComponentsCompanion(
                id: id,
                bomId: bomId,
                materialName: materialName,
                quantityPerUnit: quantityPerUnit,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bomId,
                required String materialName,
                required double quantityPerUnit,
              }) => BomComponentsCompanion.insert(
                id: id,
                bomId: bomId,
                materialName: materialName,
                quantityPerUnit: quantityPerUnit,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BomComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (bomId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bomId,
                                referencedTable: $$BomComponentsTableReferences
                                    ._bomIdTable(db),
                                referencedColumn: $$BomComponentsTableReferences
                                    ._bomIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BomComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BomComponentsTable,
      BomComponent,
      $$BomComponentsTableFilterComposer,
      $$BomComponentsTableOrderingComposer,
      $$BomComponentsTableAnnotationComposer,
      $$BomComponentsTableCreateCompanionBuilder,
      $$BomComponentsTableUpdateCompanionBuilder,
      (BomComponent, $$BomComponentsTableReferences),
      BomComponent,
      PrefetchHooks Function({bool bomId})
    >;
typedef $$ProductionBatchesTableCreateCompanionBuilder =
    ProductionBatchesCompanion Function({
      Value<int> id,
      required String batchNumber,
      required int productId,
      required double expectedQuantity,
      Value<double?> actualQuantity,
      Value<String> status,
      Value<DateTime> createdAt,
    });
typedef $$ProductionBatchesTableUpdateCompanionBuilder =
    ProductionBatchesCompanion Function({
      Value<int> id,
      Value<String> batchNumber,
      Value<int> productId,
      Value<double> expectedQuantity,
      Value<double?> actualQuantity,
      Value<String> status,
      Value<DateTime> createdAt,
    });

final class $$ProductionBatchesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProductionBatchesTable,
          ProductionBatche
        > {
  $$ProductionBatchesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias(
        $_aliasNameGenerator(db.productionBatches.productId, db.products.id),
      );

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$VariancesTable, List<Variance>>
  _variancesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.variances,
    aliasName: $_aliasNameGenerator(
      db.productionBatches.id,
      db.variances.batchId,
    ),
  );

  $$VariancesTableProcessedTableManager get variancesRefs {
    final manager = $$VariancesTableTableManager(
      $_db,
      $_db.variances,
    ).filter((f) => f.batchId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_variancesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductionBatchesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductionBatchesTable> {
  $$ProductionBatchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchNumber => $composableBuilder(
    column: $table.batchNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> variancesRefs(
    Expression<bool> Function($$VariancesTableFilterComposer f) f,
  ) {
    final $$VariancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.variances,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VariancesTableFilterComposer(
            $db: $db,
            $table: $db.variances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductionBatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductionBatchesTable> {
  $$ProductionBatchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchNumber => $composableBuilder(
    column: $table.batchNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductionBatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductionBatchesTable> {
  $$ProductionBatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get batchNumber => $composableBuilder(
    column: $table.batchNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get expectedQuantity => $composableBuilder(
    column: $table.expectedQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get actualQuantity => $composableBuilder(
    column: $table.actualQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> variancesRefs<T extends Object>(
    Expression<T> Function($$VariancesTableAnnotationComposer a) f,
  ) {
    final $$VariancesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.variances,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VariancesTableAnnotationComposer(
            $db: $db,
            $table: $db.variances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductionBatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductionBatchesTable,
          ProductionBatche,
          $$ProductionBatchesTableFilterComposer,
          $$ProductionBatchesTableOrderingComposer,
          $$ProductionBatchesTableAnnotationComposer,
          $$ProductionBatchesTableCreateCompanionBuilder,
          $$ProductionBatchesTableUpdateCompanionBuilder,
          (ProductionBatche, $$ProductionBatchesTableReferences),
          ProductionBatche,
          PrefetchHooks Function({bool productId, bool variancesRefs})
        > {
  $$ProductionBatchesTableTableManager(
    _$AppDatabase db,
    $ProductionBatchesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductionBatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductionBatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductionBatchesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> batchNumber = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<double> expectedQuantity = const Value.absent(),
                Value<double?> actualQuantity = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProductionBatchesCompanion(
                id: id,
                batchNumber: batchNumber,
                productId: productId,
                expectedQuantity: expectedQuantity,
                actualQuantity: actualQuantity,
                status: status,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String batchNumber,
                required int productId,
                required double expectedQuantity,
                Value<double?> actualQuantity = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProductionBatchesCompanion.insert(
                id: id,
                batchNumber: batchNumber,
                productId: productId,
                expectedQuantity: expectedQuantity,
                actualQuantity: actualQuantity,
                status: status,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProductionBatchesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false, variancesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (variancesRefs) db.variances],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (productId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.productId,
                                referencedTable:
                                    $$ProductionBatchesTableReferences
                                        ._productIdTable(db),
                                referencedColumn:
                                    $$ProductionBatchesTableReferences
                                        ._productIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (variancesRefs)
                    await $_getPrefetchedData<
                      ProductionBatche,
                      $ProductionBatchesTable,
                      Variance
                    >(
                      currentTable: table,
                      referencedTable: $$ProductionBatchesTableReferences
                          ._variancesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ProductionBatchesTableReferences(
                            db,
                            table,
                            p0,
                          ).variancesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.batchId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProductionBatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductionBatchesTable,
      ProductionBatche,
      $$ProductionBatchesTableFilterComposer,
      $$ProductionBatchesTableOrderingComposer,
      $$ProductionBatchesTableAnnotationComposer,
      $$ProductionBatchesTableCreateCompanionBuilder,
      $$ProductionBatchesTableUpdateCompanionBuilder,
      (ProductionBatche, $$ProductionBatchesTableReferences),
      ProductionBatche,
      PrefetchHooks Function({bool productId, bool variancesRefs})
    >;
typedef $$VariancesTableCreateCompanionBuilder =
    VariancesCompanion Function({
      Value<int> id,
      required int batchId,
      required double varianceQty,
      required String reason,
      Value<String?> remarks,
      Value<DateTime> createdAt,
    });
typedef $$VariancesTableUpdateCompanionBuilder =
    VariancesCompanion Function({
      Value<int> id,
      Value<int> batchId,
      Value<double> varianceQty,
      Value<String> reason,
      Value<String?> remarks,
      Value<DateTime> createdAt,
    });

final class $$VariancesTableReferences
    extends BaseReferences<_$AppDatabase, $VariancesTable, Variance> {
  $$VariancesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProductionBatchesTable _batchIdTable(_$AppDatabase db) =>
      db.productionBatches.createAlias(
        $_aliasNameGenerator(db.variances.batchId, db.productionBatches.id),
      );

  $$ProductionBatchesTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<int>('batch_id')!;

    final manager = $$ProductionBatchesTableTableManager(
      $_db,
      $_db.productionBatches,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VariancesTableFilterComposer
    extends Composer<_$AppDatabase, $VariancesTable> {
  $$VariancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get varianceQty => $composableBuilder(
    column: $table.varianceQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProductionBatchesTableFilterComposer get batchId {
    final $$ProductionBatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.productionBatches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionBatchesTableFilterComposer(
            $db: $db,
            $table: $db.productionBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VariancesTableOrderingComposer
    extends Composer<_$AppDatabase, $VariancesTable> {
  $$VariancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get varianceQty => $composableBuilder(
    column: $table.varianceQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remarks => $composableBuilder(
    column: $table.remarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProductionBatchesTableOrderingComposer get batchId {
    final $$ProductionBatchesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.productionBatches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductionBatchesTableOrderingComposer(
            $db: $db,
            $table: $db.productionBatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VariancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VariancesTable> {
  $$VariancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get varianceQty => $composableBuilder(
    column: $table.varianceQty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProductionBatchesTableAnnotationComposer get batchId {
    final $$ProductionBatchesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.batchId,
          referencedTable: $db.productionBatches,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProductionBatchesTableAnnotationComposer(
                $db: $db,
                $table: $db.productionBatches,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$VariancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VariancesTable,
          Variance,
          $$VariancesTableFilterComposer,
          $$VariancesTableOrderingComposer,
          $$VariancesTableAnnotationComposer,
          $$VariancesTableCreateCompanionBuilder,
          $$VariancesTableUpdateCompanionBuilder,
          (Variance, $$VariancesTableReferences),
          Variance,
          PrefetchHooks Function({bool batchId})
        > {
  $$VariancesTableTableManager(_$AppDatabase db, $VariancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VariancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VariancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VariancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> batchId = const Value.absent(),
                Value<double> varianceQty = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VariancesCompanion(
                id: id,
                batchId: batchId,
                varianceQty: varianceQty,
                reason: reason,
                remarks: remarks,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int batchId,
                required double varianceQty,
                required String reason,
                Value<String?> remarks = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VariancesCompanion.insert(
                id: id,
                batchId: batchId,
                varianceQty: varianceQty,
                reason: reason,
                remarks: remarks,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VariancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({batchId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (batchId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.batchId,
                                referencedTable: $$VariancesTableReferences
                                    ._batchIdTable(db),
                                referencedColumn: $$VariancesTableReferences
                                    ._batchIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VariancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VariancesTable,
      Variance,
      $$VariancesTableFilterComposer,
      $$VariancesTableOrderingComposer,
      $$VariancesTableAnnotationComposer,
      $$VariancesTableCreateCompanionBuilder,
      $$VariancesTableUpdateCompanionBuilder,
      (Variance, $$VariancesTableReferences),
      Variance,
      PrefetchHooks Function({bool batchId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$BomsTableTableManager get boms => $$BomsTableTableManager(_db, _db.boms);
  $$BomComponentsTableTableManager get bomComponents =>
      $$BomComponentsTableTableManager(_db, _db.bomComponents);
  $$ProductionBatchesTableTableManager get productionBatches =>
      $$ProductionBatchesTableTableManager(_db, _db.productionBatches);
  $$VariancesTableTableManager get variances =>
      $$VariancesTableTableManager(_db, _db.variances);
}
