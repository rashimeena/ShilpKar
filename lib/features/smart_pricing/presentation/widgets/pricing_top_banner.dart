import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class PricingTopBanner extends StatelessWidget {
  const PricingTopBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Smart Pricing',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepBronze,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'AI recommended optimal selling price',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.warmSand.withValues(alpha: 0.5),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepRust.withValues(alpha: 0.1),
                  blurRadius: 6,
                ),
              ],
            ),
            child: const Icon(
              Icons.price_change,
              color: AppColors.deepRust,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
