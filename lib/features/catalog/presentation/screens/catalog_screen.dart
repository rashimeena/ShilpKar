import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import 'package:shilpkar/shared/widgets/custom_card.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/catalog_provider.dart';

/// Screen 7: AI Catalog (Visual grid, Listed on 3 marketplaces icons, Bulk actions)
class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(catalogProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'Mera AI Catalog',
            subtitle: 'Auto-cataloged with Llama 4 Maverick NLP',
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(CurrencyFormatter.formatRupee(item.price), style: const TextStyle(fontSize: 16, color: AppColors.forestGreen, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(item.story, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      const SizedBox(height: 12),
                      Row(
                        children: item.marketplaceListings.entries.map((e) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Chip(
                              label: Text(e.key),
                              backgroundColor: e.value ? AppColors.forestGreen.withValues(alpha: 0.15) : AppColors.surfaceSubtle,
                              avatar: Icon(e.value ? Icons.check : Icons.close, size: 14),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
