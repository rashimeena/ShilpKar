import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

import '../widgets/welcome_footer_note.dart';
import '../widgets/welcome_hero_section.dart';
import '../widgets/welcome_philosophy_card.dart';
import '../widgets/welcome_top_header.dart';

/// Main Welcome Screen for ShilpKaar (Voice-First Artisan OS)
/// Converted cleanly into modular Flutter architecture in English.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Top Emblem & Brand Header
              const WelcomeTopHeader(),
              const SizedBox(height: 20),

              // 2. Hero Photography & Value Proposition
              const WelcomeHeroSection(),
              const SizedBox(height: 20),

              // 3. Core Philosophy Card (Voice-First 3 Steps)
              const WelcomePhilosophyCard(),
              const SizedBox(height: 24),

              // 4. Primary CTA Action Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.warmTerracotta,
                    foregroundColor: AppColors.surfaceWhite,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                  ),
                  onPressed: () {
                    context.push('/aadhaar-auth');
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.arrow_forward, size: 24),
                          SizedBox(width: 10),
                          Text(
                            'Get Started',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceWhite.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Text(
                              'Continue',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.surfaceWhite),
                            ),
                            Icon(Icons.chevron_right, size: 16, color: AppColors.surfaceWhite),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 5. Micro-Trust Footer Note & Decorative Dots
              const WelcomeFooterNote(),
            ],
          ),
        ),
      ),
    );
  }
}
