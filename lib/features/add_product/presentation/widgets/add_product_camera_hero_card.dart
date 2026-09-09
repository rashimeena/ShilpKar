import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/add_product_provider.dart';

class AddProductCameraHeroCard extends ConsumerWidget {
  const AddProductCameraHeroCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return InkWell(
      onTap: () {
        ref.read(addProductProvider.notifier).selectPhoto('sample_diya.jpg');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.photoCapturedFeedback), backgroundColor: AppColors.deepRust),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Circular Camera Icon with Add Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: AppColors.terracottaAmber.withValues(alpha: 0.25),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.photo_camera, size: 44, color: AppColors.deepRust),
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: AppColors.deepBronze,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, size: 16, color: AppColors.surfaceWhite),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              l10n.takePhoto,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.takePhotoDesc,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepRust),
            ),
            const SizedBox(height: 14),

            // Warm Hint Box
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wb_sunny, size: 18, color: AppColors.deepRust),
                  const SizedBox(width: 8),
                  Flexible(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 12, color: AppColors.deepBronze),
                        children: [
                          TextSpan(text: l10n.photoLightHint1),
                          TextSpan(text: l10n.photoLightHint2, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.deepRust)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
