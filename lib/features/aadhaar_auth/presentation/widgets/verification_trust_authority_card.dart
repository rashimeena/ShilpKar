import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class VerificationTrustAuthorityCard extends StatelessWidget {
  const VerificationTrustAuthorityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.surfaceWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 4),
              ],
            ),
            child: const Icon(Icons.gavel, size: 22, color: AppColors.deepRust),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verified by Ministry / Craft Council Cluster',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                ),
                SizedBox(height: 2),
                Text(
                  'Digital artisan credentials safely generated.',
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
