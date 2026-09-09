import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

import '../widgets/aadhaar_header_bar.dart';
import '../widgets/verification_success_actions.dart';
import '../widgets/verification_success_hero_card.dart';

/// Screen 2B: Artisan Verification Success Screen
/// Aligned to the Aadhaar Verification screen design theme with extra elements removed.
class VerificationSuccessScreen extends StatelessWidget {
  const VerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.warmCream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.warmCream,
        appBar: AadhaarHeaderBar(
          title: context.l10n.verificationCompleteBadge,
        ),
        body: Container(
          color: AppColors.warmCream,
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              // Subtle artisan texture canvas background
              Positioned.fill(
                child: Container(
                  color: AppColors.warmCream,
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
              ),

              // Main scrollable content
              const SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(18.0, 16.0, 18.0, 24.0),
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
        ),
      ),
    );
  }
}


