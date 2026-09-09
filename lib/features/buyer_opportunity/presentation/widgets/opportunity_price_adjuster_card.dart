import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import '../providers/buyer_opportunity_provider.dart';

class OpportunityPriceAdjusterCard extends ConsumerWidget {
  const OpportunityPriceAdjusterCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buyerOpportunityProvider);
    final notifier = ref.read(buyerOpportunityProvider.notifier);
    final rate = state.unitRate;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.warmCream,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.tune, size: 20, color: AppColors.deepBronze),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Adjust Unit Price:',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.deepBronze,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Tweak rate between ₹750 - ₹900',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Stepper Buttons & Display
          Row(
            children: [
              GestureDetector(
                onTap: () => notifier.decrementRate(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSubtle,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
                  ),
                  child: const Icon(Icons.remove, size: 18, color: AppColors.deepBronze),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                CurrencyFormatter.formatRupee(rate),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepRust,
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => notifier.incrementRate(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSubtle,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
                  ),
                  child: const Icon(Icons.add, size: 18, color: AppColors.deepBronze),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
