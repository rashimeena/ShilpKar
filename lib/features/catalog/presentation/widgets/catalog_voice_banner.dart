import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class CatalogVoiceBanner extends StatelessWidget {
  final VoidCallback? onTapMic;

  const CatalogVoiceBanner({super.key, this.onTapMic});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTapMic,
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: AppColors.warmTerracotta,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.mic, color: AppColors.surfaceWhite, size: 24),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Edit Anytime by Voice',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Tap the mic icon next to any field or speak to update',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.warmSand),
            ),
            child: const Text(
              'Voice AI',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.deepRust,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
