import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/smart_pricing_provider.dart';

class PricingAiAdvisorCard extends ConsumerWidget {
  const PricingAiAdvisorCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(smartPricingProvider);
    final l10n = context.l10n;
    final displayAdvisorText =
        state.advisorText == SmartPricingState.defaultAdvisorText
            ? l10n.pricingAiAdvisorMessage
            : state.advisorText;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.warmSand.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: AppColors.deepRust,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.smart_toy, size: 18, color: AppColors.surfaceWhite),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.pricingAiAdvisorTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepRust,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '“$displayAdvisorText”',
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: AppColors.deepBronze,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
