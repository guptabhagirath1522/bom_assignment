import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/database/database.dart';

part 'bom_providers.g.dart';

@riverpod
Stream<List<BomWithDetails>> bomsWithDetails(Ref ref) {
  final db = ref.watch(databaseProvider);
  return db.watchBomsWithDetails();
}

@riverpod
Future<BomWithDetails?> bomDetail(Ref ref, int bomId) {
  final db = ref.watch(databaseProvider);
  return db.getBomWithDetails(bomId);
}

@riverpod
Future<List<Product>> allProducts(Ref ref) {
  final db = ref.watch(databaseProvider);
  return db.getAllProducts();
}

