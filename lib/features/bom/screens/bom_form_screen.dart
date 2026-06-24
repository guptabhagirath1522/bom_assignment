import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/common_widgets.dart';
import '../providers/bom_providers.dart';

class BomFormScreen extends ConsumerStatefulWidget {
  final int? bomId;
  const BomFormScreen({super.key, this.bomId});

  bool get isEditing => bomId != null;

  @override
  ConsumerState<BomFormScreen> createState() => _BomFormScreenState();
}

class _BomFormScreenState extends ConsumerState<BomFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bomNameCtrl = TextEditingController();
  Product? _selectedProduct;
  final List<_ComponentRow> _components = [];
  bool _isLoading = false;
  bool _initialized = false;

  @override
  void dispose() {
    _bomNameCtrl.dispose();
    for (final c in _components) {
      c.dispose();
    }
    super.dispose();
  }

  void _initFromDetail(BomWithDetails detail) {
    if (_initialized) return;
    _initialized = true;
    _bomNameCtrl.text = detail.bom.name;
    _selectedProduct = detail.product;
    for (final comp in detail.components) {
      _components.add(_ComponentRow(
        nameValue: comp.materialName,
        qtyValue: FormatUtils.formatQty(comp.quantityPerUnit),
      ));
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isEditing) {
      final detailAsync = ref.watch(bomDetailProvider(widget.bomId!));
      return detailAsync.when(
        data: (detail) {
          if (detail != null) _initFromDetail(detail);
          return _buildScaffold(context);
        },
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      );
    }
    return _buildScaffold(context);
  }

  Widget _buildScaffold(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(widget.isEditing ? 'Edit BOM' : 'Create BOM'),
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
                _buildHeaderSection(context),
                const SizedBox(height: 24),
                _buildComponentsSection(context),
                const SizedBox(height: 32),
                _buildSaveButton(context),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
        if (_isLoading) const LoadingOverlay(message: 'Saving BOM...'),
      ],
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    final productsAsync = ref.watch(allProductsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'BOM Details'),
        TextFormField(
          controller: _bomNameCtrl,
          decoration: const InputDecoration(
            labelText: 'BOM Name *',
            hintText: 'e.g. Floor Cleaner 1L - Standard BOM',
            prefixIcon: Icon(Icons.description_outlined),
          ),
          textCapitalization: TextCapitalization.words,
          validator: (v) => Validators.required(v, 'BOM Name'),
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
            onChanged: (p) => setState(() => _selectedProduct = p),
            validator: (v) => v == null ? 'Product is required' : null,
          ),
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text('Error: $e'),
        ),
      ],
    );
  }

  Widget _buildComponentsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Raw Materials',
          trailing: TextButton.icon(
            onPressed: _addComponent,
            icon: const Icon(Icons.add_circle_outline, size: 18),
            label: const Text('Add Material'),
          ),
        ),
        if (_components.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.orange.withValues(alpha: 0.2)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Colors.orange, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Add at least one raw material component',
                    style: TextStyle(color: Colors.orange, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ..._components.asMap().entries.map((e) => _buildComponentRow(e.key)),
      ],
    );
  }

  Widget _buildComponentRow(int index) {
    final row = _components[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text('Component',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.remove_circle_outline,
                    color: AppTheme.errorColor, size: 20),
                onPressed: () => setState(() => _components.removeAt(index)),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: row.nameCtrl,
            decoration: const InputDecoration(
              labelText: 'Material Name *',
              hintText: 'e.g. Chemical A',
              isDense: true,
            ),
            textCapitalization: TextCapitalization.words,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Name is required';
              final count = _components
                  .where((c) =>
                      c.nameCtrl.text.trim().toLowerCase() ==
                      v.trim().toLowerCase())
                  .length;
              if (count > 1) return 'Duplicate material name';
              return null;
            },
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: row.qtyCtrl,
            decoration: const InputDecoration(
              labelText: 'Qty Per Unit *',
              hintText: 'e.g. 0.8',
              isDense: true,
            ),
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            validator: (v) => Validators.positiveNumber(v, 'Quantity'),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _save(context),
      icon: const Icon(Icons.save_rounded),
      label: Text(widget.isEditing ? 'Update BOM' : 'Save BOM'),
    );
  }

  void _addComponent() {
    setState(() => _components.add(_ComponentRow()));
  }

  Future<void> _save(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    if (_components.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one component'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final db = ref.read(databaseProvider);

      if (widget.isEditing) {
        await db.updateBom(BomsCompanion(
          id: Value(widget.bomId!),
          name: Value(_bomNameCtrl.text.trim()),
          productId: Value(_selectedProduct!.id),
        ));
        await db.deleteComponentsForBom(widget.bomId!);
        for (final comp in _components) {
          await db.insertBomComponent(BomComponentsCompanion(
            bomId: Value(widget.bomId!),
            materialName: Value(comp.nameCtrl.text.trim()),
            quantityPerUnit:
                Value(double.parse(comp.qtyCtrl.text.trim())),
          ));
        }
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('BOM updated successfully')),
          );
          context.go('/boms/${widget.bomId}');
        }
      } else {
        final bomId = await db.insertBom(BomsCompanion(
          name: Value(_bomNameCtrl.text.trim()),
          productId: Value(_selectedProduct!.id),
        ));
        for (final comp in _components) {
          await db.insertBomComponent(BomComponentsCompanion(
            bomId: Value(bomId),
            materialName: Value(comp.nameCtrl.text.trim()),
            quantityPerUnit:
                Value(double.parse(comp.qtyCtrl.text.trim())),
          ));
        }
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('BOM created successfully')),
          );
          context.go('/boms/$bomId');
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'),
              backgroundColor: AppTheme.errorColor),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

class _ComponentRow {
  final TextEditingController nameCtrl;
  final TextEditingController qtyCtrl;

  _ComponentRow({String nameValue = '', String qtyValue = ''})
      : nameCtrl = TextEditingController(text: nameValue),
        qtyCtrl = TextEditingController(text: qtyValue);

  void dispose() {
    nameCtrl.dispose();
    qtyCtrl.dispose();
  }
}
