import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

import '../widgets/aadhaar_header_bar.dart';
import '../widgets/verification_studio_gallery_card.dart';
import '../widgets/verification_success_actions.dart';
import '../widgets/verification_success_hero_card.dart';
import '../widgets/verification_trust_authority_card.dart';

/// Screen 2B: Artisan Verification Success Screen
/// Converted cleanly from HTML/CSS design into modular Flutter architecture.
/// (Unlocked Privileges section removed as requested by user).
class VerificationSuccessScreen extends StatelessWidget {
  const VerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: AadhaarHeaderBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Celebration & Hero Celebratory Artisan Card
              VerificationSuccessHeroCard(),
              SizedBox(height: 20),

              // 2. Verified Studio Gallery Snapshot
              VerificationStudioGalleryCard(),
              SizedBox(height: 20),

              // 3. Trust Stamp & Verification Authority
              VerificationTrustAuthorityCard(),
              SizedBox(height: 24),

              // 4. Interactive Action CTAs (Continue, Profile, Share)
              VerificationSuccessActions(),
              SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
