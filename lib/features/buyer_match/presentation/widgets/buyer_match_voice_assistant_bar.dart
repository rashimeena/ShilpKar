import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class BuyerMatchVoiceAssistantBar extends StatelessWidget {
  const BuyerMatchVoiceAssistantBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.deepBronze,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.warmTerracotta,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mic, color: AppColors.surfaceWhite, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Ask Shilpkaar AI',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.surfaceWhite,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '“What is the current trending market rate for diyas?”',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.warmSand,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_upward, color: AppColors.surfaceWhite, size: 20),
          ),
        ],
      ),
    );
  }
}
