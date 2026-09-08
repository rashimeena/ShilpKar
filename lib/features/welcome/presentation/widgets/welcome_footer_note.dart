import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class WelcomeFooterNote extends StatelessWidget {
  const WelcomeFooterNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wb_incandescent, size: 16, color: AppColors.terracottaAmber),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                'Specially Built for Indian Artisans • पारंपरिक कारीगरों के लिए',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepBronze.withValues(alpha: 0.8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 5, height: 5, decoration: const BoxDecoration(color: AppColors.deepBronze, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Container(width: 5, height: 5, decoration: const BoxDecoration(color: AppColors.deepBronze, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Container(width: 5, height: 5, decoration: const BoxDecoration(color: AppColors.deepBronze, shape: BoxShape.circle)),
          ],
        ),
      ],
    );
  }
}
