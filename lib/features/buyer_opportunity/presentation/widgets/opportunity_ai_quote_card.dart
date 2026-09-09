import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import '../providers/buyer_opportunity_provider.dart';

class OpportunityAiQuoteCard extends ConsumerWidget {
  const OpportunityAiQuoteCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buyerOpportunityProvider);
    final unitRate = state.unitRate;
    final totalDeal = state.totalDealValue;
    final netProfit = state.totalNetProfit;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepRust, AppColors.warmTerracotta],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.smart_toy, size: 16, color: AppColors.warmSand),
                    SizedBox(width: 4),
                    Text(
                      'AI SUGGESTED QUOTE',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.deepBronze,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'High Win Rate',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.warmSand,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Price Display Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recommended unit price:',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.warmCream,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        CurrencyFormatter.formatRupee(unitRate),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: AppColors.surfaceWhite,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '/ set',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.warmSand,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '₹850 standard',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.warmSand,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: AppColors.warmSand,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.deepBronze,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      '3.5% Bulk Sweet Spot',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.warmSand,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Financial Calculation Container
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total Deal Value:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                    Text(
                      CurrencyFormatter.formatRupee(totalDeal),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.warmSand,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.trending_up, size: 16, color: AppColors.warmSand),
                        SizedBox(width: 4),
                        Text(
                          'Estimated Net Profit:',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.warmSand,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${CurrencyFormatter.formatRupee(netProfit)} net profit',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.surfaceWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Probability subtext
          const Row(
            children: [
              Icon(Icons.verified_user, size: 16, color: AppColors.warmSand),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Friendly bulk discount gives 94% win probability against other bids.',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.warmCream,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
