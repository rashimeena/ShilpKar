import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import 'package:shilpkar/shared/widgets/custom_card.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/smart_pricing_provider.dart';

/// Screen 8: Smart Pricing (Cost breakdown, Competitor bar chart, Demand trend graph, Voice advice)
class SmartPricingScreen extends ConsumerWidget {
  const SmartPricingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pricing = ref.watch(smartPricingProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'Smart Pricing Assistant',
            subtitle: 'Powered by XGBoost & Prophet Demand Forecasting',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Suggested Retail Price', style: TextStyle(color: AppColors.textSecondary)),
                        const SizedBox(height: 4),
                        Text(
                          CurrencyFormatter.formatRupee(pricing.suggestedPrice),
                          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.terracotta),
                        ),
                        const SizedBox(height: 12),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Cost: ${CurrencyFormatter.formatRupee(pricing.materialCost)}'),
                            Text('Fees: ${CurrencyFormatter.formatRupee(pricing.marketplaceFees)}'),
                            Text('Profit: ${CurrencyFormatter.formatRupee(pricing.profitMargin)}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.saffron.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.saffron),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.volume_up, color: AppColors.terracotta, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '"${pricing.voiceAdviceText}"',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
