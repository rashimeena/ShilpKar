import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

/// Hero Illustration & Main Tagline for Welcome Screen
class WelcomeHeroSection extends StatelessWidget {
  const WelcomeHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        // Artisan Illustration Card
        Container(
          width: double.infinity,
          height: 165,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepRust.withValues(alpha: 0.12),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/artisans_illustration.jpg',
                  fit: BoxFit.cover,
                  alignment: const Alignment(0, 0.1),
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.warmSand,
                    child: const Center(
                      child: Icon(Icons.brush, size: 48, color: AppColors.deepRust),
                    ),
                  ),
                ),
                // Soft bottom vignette shadow
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.2),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Headline
        Text(
          l10n.welcomeHeroHeadline,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: AppColors.deepRust,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 3),

        // Subtitle (1-2 size smaller: 10.5)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            l10n.welcomeHeroSubtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w400,
              color: AppColors.deepBronze,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}

