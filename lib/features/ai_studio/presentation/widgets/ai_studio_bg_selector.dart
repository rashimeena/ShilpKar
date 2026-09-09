import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/ai_studio_provider.dart';

class AiStudioBgSelector extends ConsumerWidget {
  const AiStudioBgSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aiStudioProvider);
    final selectedStyle = state.selectedBgStyle;

    final styles = [
      {'name': 'Studio White', 'subtitle': 'Selected', 'icon': Icons.check},
      {'name': 'Artisan Workshop', 'subtitle': 'Natural workspace', 'icon': Icons.carpenter},
      {'name': 'Festive Warmth', 'subtitle': 'Ambient glow', 'icon': Icons.flare},
      {'name': 'Clean Neutral', 'subtitle': 'Textured backdrop', 'icon': Icons.texture},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Background Style',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
            Text(
              '4 Options',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: styles.length,
            itemBuilder: (context, index) {
              final item = styles[index];
              final isSelected = selectedStyle == item['name'];

              return Container(
                margin: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () {
                    ref.read(aiStudioProvider.notifier).selectBackgroundStyle(item['name'] as String);
                  },
                  borderRadius: BorderRadius.circular(24),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.deepRust : AppColors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.deepRust.withValues(alpha: 0.3),
                                blurRadius: 6,
                              ),
                            ]
                          : null,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          item['icon'] as IconData,
                          size: 18,
                          color: isSelected ? AppColors.warmSand : AppColors.deepRust,
                        ),
                        const SizedBox(width: 8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['name'] as String,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? AppColors.surfaceWhite : AppColors.deepBronze,
                              ),
                            ),
                            Text(
                              isSelected ? 'Selected' : (item['subtitle'] as String),
                              style: TextStyle(
                                fontSize: 9,
                                color: isSelected ? AppColors.warmSand : AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
