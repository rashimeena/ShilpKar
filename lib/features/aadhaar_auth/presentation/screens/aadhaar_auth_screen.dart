import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

import '../widgets/aadhaar_actions_section.dart';
import '../widgets/aadhaar_benefits_section.dart';
import '../widgets/aadhaar_header_bar.dart';
import '../widgets/aadhaar_input_card.dart';
import '../widgets/aadhaar_trust_halo_card.dart';

/// Screen 2: Artisan ID Verification (Aadhaar OTP + Liveness Check -> Verified Artisan Badge)
/// Converted cleanly from HTML/CSS design into modular Flutter architecture.
class AadhaarAuthScreen extends ConsumerWidget {
  const AadhaarAuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const AadhaarHeaderBar(),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Step Indicator, Title & Pride Halo Card
              AadhaarTrustHaloCard(),
              SizedBox(height: 20),

              // 2. Why Verify? (3 Benefit Cards)
              AadhaarBenefitsSection(),
              SizedBox(height: 20),

              // 3. ID Details Input Card (Aadhaar + Voice Speak ID)
              AadhaarInputCard(),
              SizedBox(height: 24),

              // 4. Verification CTA Actions & Quote
              AadhaarActionsSection(),
              SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
