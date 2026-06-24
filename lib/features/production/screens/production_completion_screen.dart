import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../batch/providers/batch_providers.dart';

class ProductionCompletionScreen extends ConsumerStatefulWidget {
  final int batchId;
  const ProductionCompletionScreen({super.key, required this.batchId});

  @override
  ConsumerState<ProductionCompletionScreen> createState() =>
      _ProductionCompletionScreenState();
}

class _ProductionCompletionScreenState
    extends ConsumerState<ProductionCompletionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _actualQtyCtrl = TextEditingController();
  final _remarksCtrl = TextEditingController();
  VarianceReason? _selectedReason;
  bool _isLoading = false;
  double _variance = 0;

  @override
  void dispose() {
    _actualQtyCtrl.dispose();
    _remarksCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final batchAsync = ref.watch(batchDetailProvider(widget.batchId));

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: const Text('Complete Production'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
          ),
          body: batchAsync.when(
            data: (detail) {
              if (detail == null) {
                return const Center(child: Text('Batch not found'));
              }
              return _buildBody(context, detail);
            },
            loading: () =>
                const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
          ),
        ),
        if (_isLoading)
          const LoadingOverlay(message: 'Saving production data...'),
      ],
    );
  }

  Widget _buildBody(BuildContext context, BatchWithDetails detail) {
    final batch = detail.batch;
    final hasVariance = _variance > 0;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildBatchSummary(context, detail),
          const SizedBox(height: 20),
          _buildActualQtySection(context, batch),
          if (hasVariance) ...[
            const SizedBox(height: 20),
            _buildVarianceSection(context),
          ],
          const SizedBox(height: 32),
          _buildCompleteButton(context, detail),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildBatchSummary(BuildContext context, BatchWithDetails detail) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.factory_rounded,
                  color: AppTheme.primaryColor, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(detail.batch.batchNumber,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  Text(detail.product.name,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Colors.grey[600])),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('Expected',
                    style: TextStyle(fontSize: 11, color: Colors.grey)),
                Text(
                  _formatQty(detail.batch.expectedQuantity),
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primaryColor),
                ),
                const Text('units',
                    style: TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActualQtySection(
      BuildContext context, ProductionBatche batch) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Production Output'),
        TextFormField(
          controller: _actualQtyCtrl,
          decoration: InputDecoration(
            labelText: 'Actual Quantity Produced *',
            hintText: 'Enter actual units produced',
            prefixIcon: const Icon(Icons.check_circle_outline),
            suffixText: 'units',
            helperText: 'Max: ${_formatQty(batch.expectedQuantity)} units',
          ),
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          onChanged: (v) {
            final actual = double.tryParse(v.trim()) ?? 0;
            setState(
                () => _variance = (batch.expectedQuantity - actual).clamp(0, double.infinity));
          },
          validator: (v) => Validators.actualQty(v, batch.expectedQuantity),
        ),
        if (_variance > 0) ...[
          const SizedBox(height: 12),
          _buildVarianceBanner(),
        ],
      ],
    );
  }

  Widget _buildVarianceBanner() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.warningColor.withValues(alpha: 0.12),
            AppTheme.warningColor.withValues(alpha: 0.04),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: AppTheme.warningColor.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.warningColor.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.warning_amber_rounded,
                color: AppTheme.warningColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Variance Detected',
                    style: TextStyle(
                        color: AppTheme.warningColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
                Text(
                  'Shortfall of ${_formatQty(_variance)} units. Please provide a reason below.',
                  style: const TextStyle(
                      color: AppTheme.warningColor,
                      fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVarianceSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Variance Analysis'),
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: AppTheme.warningColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _VarianceStat(
                  label: 'Variance Qty',
                  value: _formatQty(_variance),
                  color: AppTheme.warningColor),
            ],
          ),
        ),
        DropdownButtonFormField<VarianceReason>(
          initialValue: _selectedReason,
          decoration: const InputDecoration(
            labelText: 'Variance Reason *',
            prefixIcon: Icon(Icons.help_outline_rounded),
          ),
          items: VarianceReason.values
              .map((r) => DropdownMenuItem(
                    value: r,
                    child: Text(r.label),
                  ))
              .toList(),
          onChanged: (r) => setState(() => _selectedReason = r),
          validator: (_) => _variance > 0 && _selectedReason == null
              ? 'Variance reason is required'
              : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _remarksCtrl,
          decoration: const InputDecoration(
            labelText: 'Remarks (optional)',
            hintText: 'Provide additional details about the variance...',
            prefixIcon: Icon(Icons.notes_rounded),
            alignLabelWithHint: true,
          ),
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
        ),
      ],
    );
  }

  Widget _buildCompleteButton(BuildContext context, BatchWithDetails detail) {
    return ElevatedButton.icon(
      onPressed: () => _complete(context, detail),
      icon: const Icon(Icons.check_circle_rounded),
      label: const Text('Mark as Complete'),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.successColor,
      ),
    );
  }

  Future<void> _complete(
      BuildContext context, BatchWithDetails detail) async {
    if (!_formKey.currentState!.validate()) return;
    if (_variance > 0 && _selectedReason == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select a variance reason'),
            backgroundColor: AppTheme.errorColor),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final db = ref.read(databaseProvider);
      final actual = double.parse(_actualQtyCtrl.text.trim());

      await db.updateBatch(
        ProductionBatchesCompanion(
          id: Value(detail.batch.id),
          batchNumber: Value(detail.batch.batchNumber),
          productId: Value(detail.batch.productId),
          expectedQuantity: Value(detail.batch.expectedQuantity),
          actualQuantity: Value(actual),
          status: const Value('completed'),
        ),
      );

      if (_variance > 0 && _selectedReason != null) {
        await db.insertVariance(VariancesCompanion(
          batchId: Value(detail.batch.id),
          varianceQty: Value(_variance),
          reason: Value(_selectedReason!.label),
          remarks: Value(
              _remarksCtrl.text.trim().isEmpty ? null : _remarksCtrl.text.trim()),
        ));
      }

      ref.invalidate(batchDetailProvider(detail.batch.id));
      ref.invalidate(allBatchesWithDetailsProvider);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Production marked as complete'),
              backgroundColor: AppTheme.successColor),
        );
        context.go('/batches/${detail.batch.id}');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error: $e'),
              backgroundColor: AppTheme.errorColor),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _formatQty(double qty) {
    if (qty == qty.truncateToDouble()) return qty.toInt().toString();
    return qty.toStringAsFixed(2);
  }
}

class _VarianceStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _VarianceStat(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w900, color: color)),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)),
      ],
    );
  }
}
