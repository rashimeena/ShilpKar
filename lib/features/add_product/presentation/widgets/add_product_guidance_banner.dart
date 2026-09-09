import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AddProductGuidanceBanner extends StatelessWidget {
  const AddProductGuidanceBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: AppColors.deepRust,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.auto_awesome, size: 12, color: AppColors.surfaceWhite),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'ZERO TYPING LISTING',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepRust, letterSpacing: 0.5),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'New Product',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                ),
                const SizedBox(height: 2),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 13, color: AppColors.deepBronze),
                    children: [
                      TextSpan(text: 'Take a photo or speak details '),
                      TextSpan(text: '• No typing required', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.deepRust)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.warmSand,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              '100% Easy',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
          ),
        ],
      ),
    );
  }
}
