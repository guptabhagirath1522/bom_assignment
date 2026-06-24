import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/database/database.dart';
import '../providers/batch_providers.dart';

class BatchListScreen extends ConsumerWidget {
  const BatchListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final batchesAsync = ref.watch(allBatchesWithDetailsProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const GradientHeader(
              title: 'Production Batches',
              subtitle: 'Track your manufacturing runs',
            ),
            Expanded(
              child: batchesAsync.when(
                data: (batches) => batches.isEmpty
                    ? EmptyState(
                        icon: Icons.factory_rounded,
                        title: 'No batches yet',
                        subtitle:
                            'Create a production batch to start manufacturing',
                        actionLabel: 'Create Batch',
                        onAction: () => context.go('/batches/new'),
                      )
                    : _buildList(context, ref, batches),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'batch_fab',
        onPressed: () => context.go('/batches/new'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    List<BatchWithDetails> batches,
  ) {
    return RefreshIndicator(
      onRefresh: () async => ref.refresh(allBatchesWithDetailsProvider),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        itemCount: batches.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return _BatchCard(item: batches[index]);
        },
      ),
    );
  }
}

class _BatchCard extends StatelessWidget {
  final BatchWithDetails item;
  const _BatchCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final batch = item.batch;
    final isCompleted = batch.status == 'completed';

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.go('/batches/${batch.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? AppTheme.successColor.withValues(alpha: 0.1)
                          : AppTheme.warningColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isCompleted
                          ? Icons.check_circle_rounded
                          : Icons.pending_rounded,
                      color: isCompleted
                          ? AppTheme.successColor
                          : AppTheme.warningColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          batch.batchNumber,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.product.name,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                  StatusChip(status: batch.status),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 12),
              Row(
                children: [
                  _QuantityBadge(
                    label: 'Expected',
                    value: batch.expectedQuantity,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(width: 12),
                  if (isCompleted && batch.actualQuantity != null)
                    _QuantityBadge(
                      label: 'Actual',
                      value: batch.actualQuantity!,
                      color: AppTheme.successColor,
                    ),
                  const Spacer(),
                  if (!isCompleted)
                    _CompleteButton(
                      onTap: () => context.go('/batches/${batch.id}/complete'),
                    ),
                ],
              ),
              if (item.variance != null) ...[
                const SizedBox(height: 10),
                _VarianceBanner(
                  qty: item.variance!.varianceQty,
                  reason: item.variance!.reason,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityBadge extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _QuantityBadge({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[500],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value == value.truncateToDouble()
              ? value.toInt().toString()
              : value.toStringAsFixed(2),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _CompleteButton extends StatelessWidget {
  final VoidCallback onTap;
  const _CompleteButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: const Icon(Icons.play_circle_outline, size: 16),
      label: const Text('Complete'),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(100, 36),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        padding: const EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }
}

class _VarianceBanner extends StatelessWidget {
  final double qty;
  final String reason;
  const _VarianceBanner({required this.qty, required this.reason});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.warningColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.warningColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            size: 14,
            color: AppTheme.warningColor,
          ),
          const SizedBox(width: 6),
          Text(
            'Variance: ${qty.toStringAsFixed(qty == qty.truncateToDouble() ? 0 : 2)} • $reason',
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.warningColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
