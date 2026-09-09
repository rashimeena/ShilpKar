import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../providers/smart_pricing_provider.dart';
import '../widgets/pricing_top_banner.dart';
import '../widgets/pricing_product_highlight_card.dart';
import '../widgets/pricing_market_gauge_card.dart';
import '../widgets/pricing_cost_breakdown_card.dart';
import '../widgets/pricing_ai_advisor_card.dart';
import '../widgets/pricing_market_indicators_grid.dart';
import '../widgets/pricing_action_buttons.dart';
import '../widgets/pricing_voice_sheet.dart';

/// Screen 8: Smart AI Pricing Screen (Modular clean architecture, AppColors palette, interactive Voice AI sheet)
class SmartPricingScreen extends ConsumerWidget {
  const SmartPricingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(smartPricingProvider);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: ShilpkaarTopBar(
        screenLabel: l10n.pricingTitle,
        subtitle: l10n.pricingSubtitle,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                PricingTopBanner(),
                SizedBox(height: 16),
                PricingProductHighlightCard(),
                SizedBox(height: 16),
                PricingMarketGaugeCard(),
                SizedBox(height: 16),
                PricingCostBreakdownCard(),
                SizedBox(height: 16),
                PricingAiAdvisorCard(),
                SizedBox(height: 16),
                PricingMarketIndicatorsGrid(),
                SizedBox(height: 20),
                PricingActionButtons(),
                SizedBox(height: 36),
              ],
            ),
          ),

          // Interactive Voice Assistant Bottom Sheet Overlay
          if (state.isVoiceOverlayOpen)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: const PricingVoiceSheet(),
            ),
        ],
      ),
    );
  }
}
