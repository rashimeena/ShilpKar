import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

/// Celebratory Hero Card for Verification Success Screen
class VerificationSuccessHeroCard extends StatelessWidget {
  const VerificationSuccessHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        // Top Celebration Pill Badge
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.deepRust,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepRust.withValues(alpha: 0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.stars, size: 16, color: AppColors.warmSand),
                const SizedBox(width: 6),
                Text(
                  l10n.verificationCompleteBadge,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.warmCream,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Hero Celebratory Artisan Card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.warmSand.withValues(alpha: 0.6),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepRust.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Circular Artisan Avatar Frame with Verified Check
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.warmSand.withValues(alpha: 0.3),
                      border: Border.all(
                        color: AppColors.warmSand,
                        width: 2.5,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/aadhaar_artisan_illustration.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: AppColors.warmSand,
                          child: const Icon(Icons.person, size: 54, color: AppColors.deepRust),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: AppColors.forestGreen,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 4),
                        ],
                      ),
                      child: const Icon(Icons.check, size: 20, color: AppColors.surfaceWhite),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Title
              Text(
                l10n.aadhaarVerifiedTitle,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.deepRust,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 4),

              // Subtitle
              Text(
                l10n.aadhaarVerifiedSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: AppColors.deepBronze.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 16),

              // Details Box
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: AppColors.warmSand.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.artisanNameLabel,
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const Text(
                          'Ramkishore Prajapati',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                        ),
                      ],
                    ),
                    const Divider(height: 16, color: AppColors.surfaceSubtle),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.artisanIdLabel,
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        const Text(
                          '#SK-84920',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                        ),
                      ],
                    ),
                    const Divider(height: 16, color: AppColors.surfaceSubtle),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.verificationStatusLabel,
                          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.forestGreen.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.verified, size: 13, color: AppColors.forestGreen),
                              const SizedBox(width: 4),
                              Text(
                                l10n.verifiedStatus,
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.forestGreen),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

