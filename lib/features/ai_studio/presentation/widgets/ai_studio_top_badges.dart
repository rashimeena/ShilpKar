import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AiStudioTopBadges extends StatelessWidget {
  const AiStudioTopBadges({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.warmSand.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(Icons.auto_awesome, size: 14, color: AppColors.deepRust),
              SizedBox(width: 6),
              Text(
                'Marketplace Ready',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              Icon(Icons.circle, size: 6, color: AppColors.deepRust),
              SizedBox(width: 6),
              Text(
                '1:1 Square',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
