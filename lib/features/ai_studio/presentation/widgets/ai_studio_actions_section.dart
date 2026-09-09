import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/ai_studio_provider.dart';

class AiStudioActionsSection extends ConsumerWidget {
  const AiStudioActionsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aiStudioProvider);

    return Column(
      children: [
        // Primary CTA Button: Use this image ✓
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: state.isSaved ? AppColors.forestGreen : AppColors.warmTerracotta,
              foregroundColor: AppColors.surfaceWhite,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
            onPressed: () {
              ref.read(aiStudioProvider.notifier).toggleSave();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Enhanced AI Photo selected for catalog!'),
                  backgroundColor: AppColors.deepRust,
                ),
              );
              context.push('/smart-pricing');
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(state.isSaved ? Icons.task_alt : Icons.check_circle, size: 24),
                const SizedBox(width: 8),
                Text(
                  state.isSaved ? 'Image Selected! ✓' : 'Use this image ✓',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Secondary Action Row: Try again, Voice, Download HD
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 48,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surfaceSubtle,
                    foregroundColor: AppColors.deepBronze,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  onPressed: () {
                    ref.read(aiStudioProvider.notifier).setSliderValue(0.5);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Re-processing studio lighting...'), backgroundColor: AppColors.deepRust),
                    );
                  },
                  icon: const Icon(Icons.replay, size: 18, color: AppColors.deepRust),
                  label: const Text('Try again', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Voice Instructions Mic Button
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.surfaceSubtle,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.mic, color: AppColors.deepRust, size: 20),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Listening to voice instructions...'), backgroundColor: AppColors.deepRust),
                  );
                },
              ),
            ),
            const SizedBox(width: 8),

            // Download HD Button
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.surfaceSubtle,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.download, color: AppColors.deepBronze, size: 20),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('HD 2000×2000 image downloaded to gallery!'), backgroundColor: AppColors.deepRust),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
