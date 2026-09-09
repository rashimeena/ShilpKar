import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

import '../widgets/aadhaar_actions_section.dart';
import '../widgets/aadhaar_header_bar.dart';
import '../widgets/aadhaar_input_card.dart';
import '../widgets/aadhaar_trust_halo_card.dart';

/// Screen 2: Artisan ID Verification (Aadhaar OTP Verification Screen)
/// Upgraded to match reference design: Top bar, Illustration, Aadhaar & OTP fields, Mic Dialogue & Action button.
class AadhaarAuthScreen extends ConsumerWidget {
  const AadhaarAuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.warmCream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.warmCream,
        appBar: const AadhaarHeaderBar(),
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
                      // 1. Hero Artisan Illustration & Title ("Apna Aadhar Verify Karein")
                      AadhaarTrustHaloCard(),
                      SizedBox(height: 16),

                      // 2. Aadhaar Number Field & 6-Digit OTP Verification Box
                      AadhaarInputCard(),
                      SizedBox(height: 16),

                      // 3. Mic Guidance Dialogue, Verification Badges & CTA Button
                      AadhaarActionsSection(),
                      SizedBox(height: 12),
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


