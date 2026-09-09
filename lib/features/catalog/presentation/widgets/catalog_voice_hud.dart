import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class CatalogVoiceHud extends StatelessWidget {
  final String activeFieldName;
  final VoidCallback onClose;

  const CatalogVoiceHud({
    super.key,
    required this.activeFieldName,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.deepBronze,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.warmTerracotta,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.warmTerracotta.withValues(alpha: 0.5),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Icon(Icons.mic, color: AppColors.surfaceWhite, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Listening... Speak now',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.warmSand,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Say the updated $activeFieldName...',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.surfaceWhite.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onClose,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Done',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.surfaceWhite,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
