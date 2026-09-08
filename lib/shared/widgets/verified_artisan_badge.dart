import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Aadhaar-verified Artisan Badge widget
class VerifiedArtisanBadge extends StatelessWidget {
  final String artisanName;

  const VerifiedArtisanBadge({
    super.key,
    required this.artisanName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.forestGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.forestGreen, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.verified,
            color: AppColors.forestGreen,
            size: 18,
          ),
          const SizedBox(width: 6),
          Text(
            'Verified Artisan: $artisanName',
            style: const TextStyle(
              color: AppColors.forestGreen,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
