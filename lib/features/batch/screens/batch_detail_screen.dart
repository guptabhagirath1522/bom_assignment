import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../providers/batch_providers.dart';

class BatchDetailScreen extends ConsumerWidget {
  final int batchId;
  const BatchDetailScreen({super.key, required this.batchId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final batchAsync = ref.watch(batchDetailProvider(batchId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Batch Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/batches'),
        ),
      ),
      body: batchAsync.when(
        data: (detail) {
          if (detail == null) {
            return const Center(child: Text('Batch not found'));
          }
          return _BatchDetailBody(batchId: batchId, detail: detail);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _BatchDetailBody extends ConsumerWidget {
  final int batchId;
  final BatchWithDetails detail;

  const _BatchDetailBody({required this.batchId, required this.detail});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bomAsync = ref.watch(bomForProductProvider(detail.product.id));
    final batch = detail.batch;
    final isCompleted = batch.status == 'completed';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildStatusCard(context, detail),
        const SizedBox(height: 16),
        bomAsync.when(
          data: (bom) => bom != null
              ? _buildMaterialRequirementsCard(context, bom, batch.expectedQuantity)
              : _buildNoBomCard(context),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Error: $e'),
        ),
        const SizedBox(height: 16),
        if (isCompleted && batch.actualQuantity != null)
          _buildProductionResultCard(context, detail),
        if (detail.variance != null) ...[
          const SizedBox(height: 16),
          _buildVarianceCard(context, detail.variance!),
        ],
        if (!isCompleted) ...[
          const SizedBox(height: 24),
          _buildCompleteButton(context, batchId),
        ],
      ],
    );
  }

  Widget _buildStatusCard(BuildContext context, BatchWithDetails detail) {
    final batch = detail.batch;
    final isCompleted = batch.status == 'completed';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const SectionHeader(title: 'Batch Overview'),
                const Spacer(),
                StatusChip(status: batch.status),
              ],
            ),
            InfoRow(
              icon: Icons.tag_rounded,
              label: 'Batch No.',
              value: batch.batchNumber,
            ),
            const Divider(height: 16),
            InfoRow(
              icon: Icons.inventory_2_outlined,
              label: 'Product',
              value: detail.product.name,
            ),
            const Divider(height: 16),
            InfoRow(
              icon: Icons.numbers_rounded,
              label: 'Expected Qty',
              value: _formatQty(batch.expectedQuantity),
              valueColor: AppTheme.primaryColor,
            ),
            if (isCompleted && batch.actualQuantity != null) ...[
              const Divider(height: 16),
              InfoRow(
                icon: Icons.check_circle_outline,
                label: 'Actual Qty',
                value: _formatQty(batch.actualQuantity!),
                valueColor: AppTheme.successColor,
              ),
            ],
            const Divider(height: 16),
            InfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'Created',
              value: _formatDate(batch.createdAt),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialRequirementsCard(
      BuildContext context, BomWithDetails bom, double expectedQty) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Material Requirements',
              trailing: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.accentColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'For ${_formatQty(expectedQty)} units',
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.accentColor),
                ),
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text('Material',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text('Qty/Unit',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text('Required',
                        textAlign: TextAlign.end,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            ...bom.components.asMap().entries.map((e) {
              final comp = e.value;
              final requiredQty = comp.quantityPerUnit * expectedQty;
              final isEven = e.key % 2 == 0;
              return Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: isEven
                      ? AppTheme.primaryColor.withValues(alpha: 0.04)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppTheme.accentColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(comp.materialName,
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        _formatQty(comp.quantityPerUnit),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600]),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        _formatQty(requiredQty),
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryColor),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildNoBomCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.warning_amber_rounded,
                color: Colors.orange[400], size: 36),
            const SizedBox(height: 8),
            const Text('No BOM found for this product.',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            const Text('Create a BOM first to see material requirements.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildProductionResultCard(
      BuildContext context, BatchWithDetails detail) {
    final batch = detail.batch;
    final variance = batch.expectedQuantity - (batch.actualQuantity ?? 0);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Production Result'),
            Row(
              children: [
                _ResultTile(
                  label: 'Expected',
                  value: _formatQty(batch.expectedQuantity),
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: 12),
                _ResultTile(
                  label: 'Actual',
                  value: _formatQty(batch.actualQuantity!),
                  color: AppTheme.successColor,
                ),
                const SizedBox(width: 12),
                _ResultTile(
                  label: 'Variance',
                  value: _formatQty(variance),
                  color: variance > 0
                      ? AppTheme.warningColor
                      : AppTheme.successColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVarianceCard(BuildContext context, Variance variance) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
            color: AppTheme.warningColor.withValues(alpha: 0.3), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.warningColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.analytics_outlined,
                      color: AppTheme.warningColor),
                ),
                const SizedBox(width: 12),
                const Text('Variance Analysis',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 16)),
              ],
            ),
            const SizedBox(height: 16),
            InfoRow(
              label: 'Variance Qty',
              value: _formatQty(variance.varianceQty),
              valueColor: AppTheme.warningColor,
            ),
            const Divider(height: 16),
            InfoRow(
              label: 'Reason',
              value: variance.reason,
            ),
            if (variance.remarks != null && variance.remarks!.isNotEmpty) ...[
              const Divider(height: 16),
              InfoRow(
                label: 'Remarks',
                value: variance.remarks!,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCompleteButton(BuildContext context, int batchId) {
    return ElevatedButton.icon(
      onPressed: () => context.go('/batches/$batchId/complete'),
      icon: const Icon(Icons.check_circle_outline_rounded),
      label: const Text('Mark Production Complete'),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.successColor,
      ),
    );
  }

  String _formatQty(double qty) {
    if (qty == qty.truncateToDouble()) return qty.toInt().toString();
    return qty.toStringAsFixed(2);
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _ResultTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ResultTile(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
