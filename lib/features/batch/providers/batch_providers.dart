import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/database/database.dart';

part 'batch_providers.g.dart';

@riverpod
Future<List<BatchWithDetails>> allBatchesWithDetails(Ref ref) {
  final db = ref.watch(databaseProvider);
  return db.getAllBatchesWithDetails();
}

@riverpod
Future<BatchWithDetails?> batchDetail(Ref ref, int batchId) {
  final db = ref.watch(databaseProvider);
  return db.getBatchWithDetails(batchId);
}

@riverpod
Future<BomWithDetails?> bomForProduct(Ref ref, int productId) {
  final db = ref.watch(databaseProvider);
  return db.getBomForProduct(productId);
}

