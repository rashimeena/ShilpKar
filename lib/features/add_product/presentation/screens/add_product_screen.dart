import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';

import '../providers/add_product_provider.dart';
import '../widgets/add_product_action_grid.dart';
import '../widgets/add_product_camera_hero_card.dart';
import '../widgets/add_product_floating_dock.dart';
import '../widgets/add_product_guidance_banner.dart';

import '../widgets/add_product_live_voice_card.dart';
import '../widgets/add_product_recent_crafts_section.dart';

/// Screen 5: Add Product Screen for Shilpkaar (Voice-First Zero Typing Listing)
/// Converted cleanly from HTML/CSS design into modular Flutter architecture.
/// Displays the first phase initially, then reveals the Live Voice AI processing card when mic/speak is clicked.
class AddProductScreen extends ConsumerWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addProductProvider);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: ShilpkaarTopBar(
        screenLabel: l10n.navAdd,
        subtitle: l10n.addProductSubtitle,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 76.0, bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Guidance / Vernacular Banner ("Zero Typing Listing")
                  const AddProductGuidanceBanner(),
                  const SizedBox(height: 16),

                  // 2. Giant Primary Camera Hero Action Card ("TAKE PHOTO")
                  const AddProductCameraHeroCard(),
                  const SizedBox(height: 16),

                  // 3. Secondary Actions: 2-Card Grid (Gallery & Speak Details)
                  const AddProductActionGrid(),
                  const SizedBox(height: 20),

                  // 4. Live Voice AI Processing Card (Revealed when Mic / Speak Details is clicked)
                  AnimatedCrossFade(
                    firstChild: const SizedBox.shrink(),
                    secondChild: const Column(
                      children: [
                        AddProductLiveVoiceCard(),
                        SizedBox(height: 20),
                      ],
                    ),
                    crossFadeState: state.isListening ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 350),
                  ),

                  // 5. Recently Added Crafts Section
                  const AddProductRecentCraftsSection(),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // Top Floating Voice Action Dock ("Tap & Speak / Save Draft")
            const Positioned(
              top: 12,
              left: 20,
              right: 20,
              child: AddProductFloatingDock(),
            ),
          ],
        ),
      ),
    );
  }
}
