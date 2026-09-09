import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../providers/buyer_opportunity_provider.dart';
import '../widgets/opportunity_match_banner.dart';
import '../widgets/opportunity_buyer_profile_card.dart';
import '../widgets/opportunity_order_details_card.dart';
import '../widgets/opportunity_ai_quote_card.dart';
import '../widgets/opportunity_price_adjuster_card.dart';
import '../widgets/opportunity_action_buttons.dart';
import '../widgets/opportunity_success_modal.dart';

/// Screen: Buyer Opportunity & Quote Details (Clean modular Flutter code with custom AppColors palette)
class BuyerOpportunityScreen extends ConsumerWidget {
  const BuyerOpportunityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buyerOpportunityProvider);

    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const ShilpkaarTopBar(
        screenLabel: 'Opportunity',
        subtitle: 'Buyer Quote & Deal Details',
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                OpportunityMatchBanner(),
                SizedBox(height: 16),
                OpportunityBuyerProfileCard(),
                SizedBox(height: 16),
                OpportunityOrderDetailsCard(),
                SizedBox(height: 16),
                OpportunityAiQuoteCard(),
                SizedBox(height: 16),
                OpportunityPriceAdjusterCard(),
                SizedBox(height: 20),
                OpportunityActionButtons(),
                SizedBox(height: 36),
              ],
            ),
          ),

          // Success Toast Modal Overlay
          if (state.showSuccessToast)
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: const OpportunitySuccessModal(),
            ),
        ],
      ),
    );
  }
}
