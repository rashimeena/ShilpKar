import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AiStudioImprovementsCard extends StatelessWidget {
  const AiStudioImprovementsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'AI Improvements',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
            Row(
              children: [
                Icon(Icons.check_circle, size: 16, color: AppColors.forestGreen),
                SizedBox(width: 4),
                Text(
                  '4/4 Applied',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.forestGreen),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              _ImprovementItem(
                title: 'Background removed & cleaned',
                subtitle: 'Removed clutter and distracting background items',
              ),
              SizedBox(height: 12),
              _ImprovementItem(
                title: 'Natural studio lighting restored',
                subtitle: 'Enhanced illumination and soft natural shadow',
              ),
              SizedBox(height: 12),
              _ImprovementItem(
                title: 'Intricate handicraft details sharpened',
                subtitle: 'Clay engravings and handcrafted texture enhanced',
              ),
              SizedBox(height: 12),
              _ImprovementItem(
                title: 'Square marketplace format ready',
                subtitle: 'Amazon & Flipkart standard 2000×2000px format',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ImprovementItem extends StatelessWidget {
  final String title;
  final String subtitle;

  const _ImprovementItem({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: AppColors.warmSand.withValues(alpha: 0.35),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_circle, size: 16, color: AppColors.deepRust),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
            ],
          ),
        ),
      ],
    );
  }
}
