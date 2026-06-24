import 'package:drift/drift.dart';
import 'package:drift_sqflite/drift_sqflite.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'database.g.dart';

// ─── TABLE DEFINITIONS ────────────────────────────────────────────────────────

class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
}

class Boms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  IntColumn get productId => integer().references(Products, #id)();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class BomComponents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bomId => integer().references(Boms, #id)();
  TextColumn get materialName => text().withLength(min: 1, max: 200)();
  RealColumn get quantityPerUnit => real()();
}

class ProductionBatches extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get batchNumber => text().withLength(min: 1, max: 100)();
  IntColumn get productId => integer().references(Products, #id)();
  RealColumn get expectedQuantity => real()();
  RealColumn get actualQuantity => real().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('pending'))(); // pending | completed
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

class Variances extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get batchId =>
      integer().unique().references(ProductionBatches, #id)();
  RealColumn get varianceQty => real()();
  TextColumn get reason => text()();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}

// ─── JOINED DATA CLASSES ──────────────────────────────────────────────────────

class BomWithDetails {
  final Bom bom;
  final Product product;
  final List<BomComponent> components;

  BomWithDetails({
    required this.bom,
    required this.product,
    required this.components,
  });
}

class BatchWithDetails {
  final ProductionBatche batch;
  final Product product;
  final Variance? variance;

  BatchWithDetails({
    required this.batch,
    required this.product,
    this.variance,
  });
}

// ─── DATABASE ─────────────────────────────────────────────────────────────────

@DriftDatabase(tables: [Products, Boms, BomComponents, ProductionBatches, Variances])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // ── Products ──────────────────────────────────────────────────────────────

  Future<List<Product>> getAllProducts() => select(products).get();

  Stream<List<Product>> watchAllProducts() => select(products).watch();

  Future<int> insertProduct(ProductsCompanion entry) =>
      into(products).insert(entry);

  // ── BOMs ──────────────────────────────────────────────────────────────────

  Stream<List<Bom>> watchAllBoms() => select(boms).watch();

  Future<List<Bom>> getAllBoms() => select(boms).get();

  Future<Bom?> getBomById(int id) =>
      (select(boms)..where((b) => b.id.equals(id))).getSingleOrNull();

  Future<List<Bom>> getBomsByProduct(int productId) =>
      (select(boms)..where((b) => b.productId.equals(productId))).get();

  Future<int> insertBom(BomsCompanion entry) => into(boms).insert(entry);

  Future<bool> updateBom(BomsCompanion entry) => update(boms).replace(entry);

  Future<int> deleteBom(int id) =>
      (delete(boms)..where((b) => b.id.equals(id))).go();

  // ── BOM Components ────────────────────────────────────────────────────────

  Stream<List<BomComponent>> watchComponentsForBom(int bomId) =>
      (select(bomComponents)..where((c) => c.bomId.equals(bomId))).watch();

  Future<List<BomComponent>> getComponentsForBom(int bomId) =>
      (select(bomComponents)..where((c) => c.bomId.equals(bomId))).get();

  Future<int> insertBomComponent(BomComponentsCompanion entry) =>
      into(bomComponents).insert(entry);

  Future<int> deleteComponentsForBom(int bomId) =>
      (delete(bomComponents)..where((c) => c.bomId.equals(bomId))).go();

  // ── Production Batches ────────────────────────────────────────────────────

  Stream<List<ProductionBatche>> watchAllBatches() {
    return (select(productionBatches)
          ..orderBy([(b) => OrderingTerm.desc(b.createdAt)]))
        .watch();
  }

  Future<List<ProductionBatche>> getAllBatches() =>
      (select(productionBatches)
            ..orderBy([(b) => OrderingTerm.desc(b.createdAt)]))
          .get();

  Future<ProductionBatche?> getBatchById(int id) =>
      (select(productionBatches)..where((b) => b.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertBatch(ProductionBatchesCompanion entry) =>
      into(productionBatches).insert(entry);

  Future<bool> updateBatch(ProductionBatchesCompanion entry) =>
      update(productionBatches).replace(entry);

  // ── Variances ─────────────────────────────────────────────────────────────

  Future<Variance?> getVarianceForBatch(int batchId) =>
      (select(variances)..where((v) => v.batchId.equals(batchId)))
          .getSingleOrNull();

  Future<int> insertVariance(VariancesCompanion entry) =>
      into(variances).insert(entry);

  Future<bool> updateVariance(VariancesCompanion entry) =>
      update(variances).replace(entry);

  // ── Composite queries ─────────────────────────────────────────────────────

  Future<BomWithDetails?> getBomWithDetails(int bomId) async {
    final bom = await getBomById(bomId);
    if (bom == null) return null;
    final product =
        await (select(products)..where((p) => p.id.equals(bom.productId)))
            .getSingle();
    final comps = await getComponentsForBom(bomId);
    return BomWithDetails(bom: bom, product: product, components: comps);
  }

  Future<List<BomWithDetails>> getAllBomsWithDetails() async {
    final allBoms = await getAllBoms();
    final result = <BomWithDetails>[];
    for (final bom in allBoms) {
      final detail = await getBomWithDetails(bom.id);
      if (detail != null) result.add(detail);
    }
    return result;
  }

  Stream<List<BomWithDetails>> watchBomsWithDetails() async* {
    await for (final _ in watchAllBoms()) {
      yield await getAllBomsWithDetails();
    }
  }

  Future<BatchWithDetails?> getBatchWithDetails(int batchId) async {
    final batch = await getBatchById(batchId);
    if (batch == null) return null;
    final product =
        await (select(products)..where((p) => p.id.equals(batch.productId)))
            .getSingle();
    final variance = await getVarianceForBatch(batchId);
    return BatchWithDetails(batch: batch, product: product, variance: variance);
  }

  Future<List<BatchWithDetails>> getAllBatchesWithDetails() async {
    final allBatches = await getAllBatches();
    final result = <BatchWithDetails>[];
    for (final batch in allBatches) {
      final detail = await getBatchWithDetails(batch.id);
      if (detail != null) result.add(detail);
    }
    return result;
  }

  // ── BOM lookup for batch ───────────────────────────────────────────────────

  Future<BomWithDetails?> getBomForProduct(int productId) async {
    final bomList = await getBomsByProduct(productId);
    if (bomList.isEmpty) return null;
    return getBomWithDetails(bomList.first.id);
  }

  // ── Seed sample data ──────────────────────────────────────────────────────

  Future<void> seedSampleData() async {
    final existingProducts = await getAllProducts();
    if (existingProducts.isNotEmpty) return; // Already seeded

    // Insert product
    final productId = await insertProduct(
      const ProductsCompanion(name: Value('Floor Cleaner 1L')),
    );

    // Insert BOM
    final bomId = await insertBom(
      BomsCompanion(
        name: const Value('Floor Cleaner 1L - Standard BOM'),
        productId: Value(productId),
      ),
    );

    // Insert BOM components
    final components = [
      ('Chemical A', 0.8),
      ('Fragrance', 0.05),
      ('Bottle', 1.0),
      ('Cap', 1.0),
    ];

    for (final (name, qty) in components) {
      await insertBomComponent(
        BomComponentsCompanion(
          bomId: Value(bomId),
          materialName: Value(name),
          quantityPerUnit: Value(qty),
        ),
      );
    }
  }
}

// ─── CONNECTION ───────────────────────────────────────────────────────────────

QueryExecutor _openConnection() {
  return SqfliteQueryExecutor.inDatabaseFolder(
    path: 'manufacturing.db',
    logStatements: false,
  );
}

// ─── PROVIDER ─────────────────────────────────────────────────────────────────

final databaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('Override in main');
});

