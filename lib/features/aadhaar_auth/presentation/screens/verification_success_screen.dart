import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

import '../widgets/aadhaar_header_bar.dart';
import '../widgets/verification_success_actions.dart';
import '../widgets/verification_success_hero_card.dart';

/// Screen 2B: Artisan Verification Success Screen
/// Aligned to the Aadhaar Verification screen design theme with extra elements removed.
class VerificationSuccessScreen extends StatelessWidget {
  const VerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const AadhaarHeaderBar(),
      body: Stack(
        children: [
          // Subtle artisan texture canvas background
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

          // Main scrollable content
          const SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1. Hero Celebratory Artisan Verification Card
                  VerificationSuccessHeroCard(),
                  SizedBox(height: 20),

                  // 2. Action CTAs (Continue to Dashboard, Profile, Share)
                  VerificationSuccessActions(),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

