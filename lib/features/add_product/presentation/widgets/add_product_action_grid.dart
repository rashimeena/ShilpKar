import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/add_product_provider.dart';

class AddProductActionGrid extends ConsumerWidget {
  const AddProductActionGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return Row(
      children: [
        // Gallery Button
        Expanded(
          child: InkWell(
            onTap: () {
              ref.read(addProductProvider.notifier).selectPhoto('gallery_photo.jpg');
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: AppColors.warmSand,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.photo_library, color: AppColors.deepBronze, size: 26),
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.gallery, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                  Text(l10n.chooseFromGallery, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Speak Details Button (Mic Trigger to open Live Voice AI processing card)
        Expanded(
          child: InkWell(
            onTap: () {
              ref.read(addProductProvider.notifier).startVoiceCapture();
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.terracottaAmber.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.mic, color: AppColors.deepRust, size: 26),
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.speakDetails, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepRust)),
                  Text(l10n.describeYourCraft, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
