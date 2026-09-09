import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

import '../widgets/welcome_footer_note.dart';
import '../widgets/welcome_hero_section.dart';
import '../widgets/welcome_philosophy_card.dart';
import '../widgets/welcome_top_header.dart';

/// Main Welcome Screen for ShilpKaar (Voice-First Artisan OS)
/// Upgraded to match reference design: Ornate Header, Artisan Illustration, 3 USP cards & Language Footer.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      body: Stack(
        children: [
          // Subtle artisan texture background canvas
          Positioned.fill(
            child: Opacity(
              opacity: 0.06,
              child: Image.asset(
                'assets/images/artisan_texture.jpg',
                fit: BoxFit.cover,
                repeat: ImageRepeat.repeat,
                errorBuilder: (context, error, _) => const SizedBox.shrink(),
              ),
            ),
          ),

          // Main vertical layout
          Column(
            children: [
              // 1. Ornate Header Banner
              const WelcomeTopHeader(),

              // 2. Body Content (Fits cleanly on mobile screen)
              Expanded(
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Column(
                      children: [
                        // 2. Hero Artisan Illustration & Tagline
                        const WelcomeHeroSection(),
                        const SizedBox(height: 12),

                        // 3. 3 Key USP Feature Cards
                        const WelcomePhilosophyCard(),
                        const SizedBox(height: 16),

                        // 4. Primary CTA Action Button ("Shuru Karein / Get Started")
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.warmTerracotta,
                              foregroundColor: AppColors.surfaceWhite,
                              elevation: 4,
                              shadowColor: AppColors.warmTerracotta.withValues(alpha: 0.4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                            ),
                            onPressed: () {
                              context.push('/aadhaar-auth');
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  context.l10n.welcomeStartButton,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.surfaceWhite,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward_rounded, size: 22),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // 5. Footer (Login link & Language pills)
                        const WelcomeFooterNote(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

