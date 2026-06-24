import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../core/database/database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../bom/providers/bom_providers.dart';
import '../providers/batch_providers.dart';

class BatchFormScreen extends ConsumerStatefulWidget {
  const BatchFormScreen({super.key});

  @override
  ConsumerState<BatchFormScreen> createState() => _BatchFormScreenState();
}

class _BatchFormScreenState extends ConsumerState<BatchFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _batchNumberCtrl = TextEditingController();
  final _expectedQtyCtrl = TextEditingController();
  Product? _selectedProduct;
  BomWithDetails? _relatedBom;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _batchNumberCtrl.text =
        'BATCH-${const Uuid().v4().substring(0, 6).toUpperCase()}';
  }

  @override
  void dispose() {
    _batchNumberCtrl.dispose();
    _expectedQtyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: const Text('Create Batch'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.pop(),
            ),
          ),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildBatchDetailsSection(context),
                const SizedBox(height: 24),
                if (_relatedBom != null) ...[
                  _buildMaterialPreview(context),
                  const SizedBox(height: 24),
                ],
                _buildCreateButton(context),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
        if (_isLoading) const LoadingOverlay(message: 'Creating batch...'),
      ],
    );
  }

  Widget _buildBatchDetailsSection(BuildContext context) {
    final productsAsync = ref.watch(allProductsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Batch Details'),
        TextFormField(
          controller: _batchNumberCtrl,
          decoration: const InputDecoration(
            labelText: 'Batch Number *',
            prefixIcon: Icon(Icons.tag_rounded),
          ),
          validator: (v) => Validators.required(v, 'Batch Number'),
        ),
        const SizedBox(height: 16),
        productsAsync.when(
          data: (products) => DropdownButtonFormField<Product>(
            initialValue: _selectedProduct,
            decoration: const InputDecoration(
              labelText: 'Finished Product *',
              prefixIcon: Icon(Icons.inventory_2_outlined),
            ),
            items: products
                .map((p) => DropdownMenuItem(
                      value: p,
                      child: Text(p.name),
                    ))
                .toList(),
            onChanged: (p) async {
              setState(() {
                _selectedProduct = p;
                _relatedBom = null;
              });
              if (p != null) {
                final bom = await ref.read(
                    bomForProductProvider(p.id).future);
                setState(() => _relatedBom = bom);
              }
            },
            validator: (v) => v == null ? 'Product is required' : null,
          ),
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text('Error: $e'),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _expectedQtyCtrl,
          decoration: const InputDecoration(
            labelText: 'Expected Quantity *',
            hintText: 'e.g. 100',
            prefixIcon: Icon(Icons.numbers_rounded),
            suffixText: 'units',
          ),
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          onChanged: (v) => setState(() {}),
          validator: (v) => Validators.positiveNumber(v, 'Expected quantity'),
        ),
        if (_relatedBom == null && _selectedProduct != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.warning_amber_rounded,
                    color: Colors.orange, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'No BOM found for ${_selectedProduct!.name}. Please create a BOM first.',
                    style: const TextStyle(
                        fontSize: 13, color: Colors.orange),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMaterialPreview(BuildContext context) {
    final qty = double.tryParse(_expectedQtyCtrl.text.trim()) ?? 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Material Requirements Preview',
              trailing: qty > 0
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'For ${qty.toInt()} units',
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryColor),
                      ),
                    )
                  : null,
            ),
            if (qty <= 0)
              const Text(
                'Enter expected quantity to see material requirements',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              )
            else
              _buildMaterialTable(qty),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialTable(double qty) {
    final bom = _relatedBom!;
    return Column(
      children: [
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                child: Text('Required Qty',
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
          final requiredQty = comp.quantityPerUnit * qty;
          final isEven = e.key % 2 == 0;
          return Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                  child: Text(comp.materialName,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w500)),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    requiredQty == requiredQty.truncateToDouble()
                        ? requiredQty.toInt().toString()
                        : requiredQty.toStringAsFixed(2),
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primaryColor),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _createBatch(context),
      icon: const Icon(Icons.factory_rounded),
      label: const Text('Create Production Batch'),
    );
  }

  Future<void> _createBatch(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final db = ref.read(databaseProvider);
      final batchId = await db.insertBatch(
        ProductionBatchesCompanion(
          batchNumber: Value(_batchNumberCtrl.text.trim()),
          productId: Value(_selectedProduct!.id),
          expectedQuantity:
              Value(double.parse(_expectedQtyCtrl.text.trim())),
        ),
      );
      ref.invalidate(allBatchesWithDetailsProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Batch created successfully')),
        );
        context.go('/batches/$batchId');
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
}
