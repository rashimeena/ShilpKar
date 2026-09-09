import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AiStudioTipBanner extends StatelessWidget {
  const AiStudioTipBanner({super.key});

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
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.warmSand.withValues(alpha: 0.35),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lightbulb_outline, size: 20, color: AppColors.deepBronze),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 12, color: AppColors.deepBronze, height: 1.3),
                children: [
                  TextSpan(text: 'Artisan Tip: ', style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: 'White studio background photos sell 3x faster across online marketplaces.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
