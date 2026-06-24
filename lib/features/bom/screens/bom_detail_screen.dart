import 'package:bom_app/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/database/database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../providers/bom_providers.dart';

class BomDetailScreen extends ConsumerWidget {
  final int bomId;
  const BomDetailScreen({super.key, required this.bomId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(bomDetailProvider(bomId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('BOM Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/boms'),
        ),
        actions: [
          detailAsync.maybeWhen(
            data: (detail) => detail != null
                ? IconButton(
                    icon: const Icon(Icons.edit_rounded),
                    tooltip: 'Edit BOM',
                    onPressed: () => context.go('/boms/$bomId/edit'),
                  )
                : const SizedBox(),
            orElse: () => const SizedBox(),
          ),
        ],
      ),
      body: detailAsync.when(
        data: (detail) {
          if (detail == null) {
            return const Center(child: Text('BOM not found'));
          }
          return _buildBody(context, detail);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildBody(BuildContext context, BomWithDetails detail) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildInfoCard(context, detail),
        const SizedBox(height: 16),
        _buildComponentsCard(context, detail),
      ],
    );
  }

  Widget _buildInfoCard(BuildContext context, BomWithDetails detail) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'BOM Information'),
            InfoRow(
              icon: Icons.description_outlined,
              label: 'BOM Name',
              value: detail.bom.name,
            ),
            const Divider(height: 16),
            InfoRow(
              icon: Icons.inventory_2_outlined,
              label: 'Product',
              value: detail.product.name,
            ),
            const Divider(height: 16),
            InfoRow(
              icon: Icons.widgets_outlined,
              label: 'Components',
              value: '${detail.components.length} materials',
              valueColor: AppTheme.primaryColor,
            ),
            const Divider(height: 16),
            InfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'Created',
              value: _formatDate(detail.bom.createdAt),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComponentsCard(BuildContext context, BomWithDetails detail) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Raw Material Components'),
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
                        textAlign: TextAlign.end,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ...detail.components.asMap().entries.map((e) {
              final comp = e.value;
              final isEven = e.key % 2 == 0;
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: isEven
                      ? AppTheme.primaryColor.withValues(alpha: 0.03)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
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
                              color: AppTheme.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(comp.materialName,
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        FormatUtils.formatQty(comp.quantityPerUnit),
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
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
