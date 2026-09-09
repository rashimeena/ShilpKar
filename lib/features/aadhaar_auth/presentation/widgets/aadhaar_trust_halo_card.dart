import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Hero Illustration & Tagline for Aadhaar Verification Screen
class AadhaarTrustHaloCard extends StatelessWidget {
  const AadhaarTrustHaloCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Artisan Aadhaar Illustration Frame
        Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.warmSand.withValues(alpha: 0.25),
            border: Border.all(
              color: AppColors.warmSand,
              width: 2.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepRust.withValues(alpha: 0.12),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/aadhaar_artisan_illustration.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppColors.warmSand,
                child: const Icon(Icons.person, size: 64, color: AppColors.deepRust),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Main Title
        const Text(
          'Apna Aadhar Verify Karein',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.deepRust,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 4),

        // Subtitle
        Text(
          'Secure & quick verification to become a Verified Artisan',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: AppColors.deepBronze.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }
}
