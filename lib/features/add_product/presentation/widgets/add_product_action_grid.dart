import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/add_product_provider.dart';

class AddProductActionGrid extends ConsumerWidget {
  const AddProductActionGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                  const Text('Gallery', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                  const Text('Choose from Gallery', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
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
                  const Text('Speak Details', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepRust)),
                  const Text('Describe your craft', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
