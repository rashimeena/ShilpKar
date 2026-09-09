import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';

import '../widgets/ai_studio_actions_section.dart';
import '../widgets/ai_studio_before_after_slider.dart';
import '../widgets/ai_studio_bg_selector.dart';

import '../widgets/ai_studio_improvements_card.dart';
import '../widgets/ai_studio_tip_banner.dart';
import '../widgets/ai_studio_top_badges.dart';

/// Screen 6: AI Product Studio Screen for Shilpkaar (Voice-First Artisan OS)
/// Converted cleanly from HTML/CSS design into modular Flutter architecture.
/// Features interactive Before/After image slider, AI improvements checklist, and background style selection.
class AiStudioScreen extends ConsumerWidget {
  const AiStudioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const ShilpkaarTopBar(
        screenLabel: 'Studio',
        subtitle: 'AI Product Photo Enhancer',
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Badges (Marketplace Ready & 1:1 Square)
              AiStudioTopBadges(),
              SizedBox(height: 14),

              // 2. Interactive Before/After Image Slider Card
              AiStudioBeforeAfterSlider(),
              SizedBox(height: 20),

              // 3. AI Improvements Checklist Card (4/4 Applied)
              AiStudioImprovementsCard(),
              SizedBox(height: 20),

              // 4. Background Style Selector (Studio White, Artisan Workshop, Festive Warmth, Clean Neutral)
              AiStudioBgSelector(),
              SizedBox(height: 24),

              // 5. CTA Actions (Use this image, Try again, Mic, Download HD)
              AiStudioActionsSection(),
              SizedBox(height: 20),

              // 6. Artisan Tip Banner
              AiStudioTipBanner(),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
