import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class DashboardQuickTipBanner extends StatelessWidget {
  const DashboardQuickTipBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.warmSand.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.tips_and_updates, size: 22, color: AppColors.deepRust),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Artisan Tip',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                ),
                SizedBox(height: 2),
                Text(
                  'Say "Today\'s Ledger" anytime to check your daily orders without touching the screen.',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
