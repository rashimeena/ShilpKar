import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class AddProductGuidanceBanner extends StatelessWidget {
  const AddProductGuidanceBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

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
                    Text(
                      l10n.zeroTypingListing,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepRust, letterSpacing: 0.5),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.newProduct,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                ),
                const SizedBox(height: 2),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 13, color: AppColors.deepBronze),
                    children: [
                      TextSpan(text: l10n.takePhotoOrSpeak),
                      TextSpan(text: l10n.noTypingRequired, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.deepRust)),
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
            child: Text(
              l10n.hundredPercentEasy,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
          ),
        ],
      ),
    );
  }
}
