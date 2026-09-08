import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class DashboardGreetingBar extends StatelessWidget {
  final String artisanName;

  const DashboardGreetingBar({
    super.key,
    required this.artisanName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Welcome, $artisanName!',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
                const SizedBox(width: 6),
                const Text('🙏', style: TextStyle(fontSize: 22)),
              ],
            ),
            const SizedBox(height: 2),
            const Text(
              'Good Morning • Let\'s grow your craft today',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.warmSand.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(Icons.volume_up, size: 16, color: AppColors.deepRust),
              SizedBox(width: 4),
              Text(
                'Listen',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
