import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../widgets/buyer_match_title_banner.dart';
import '../widgets/buyer_match_ai_insight_card.dart';
import '../widgets/buyer_match_high_demand_section.dart';
import '../widgets/buyer_match_verified_buyers_section.dart';
import '../widgets/buyer_match_voice_assistant_bar.dart';
import '../widgets/buyer_match_expo_showcase_card.dart';

/// Screen 9: Market & Buyer Match Screen (Modular clean architecture, AppColors palette)
class BuyerMatchScreen extends ConsumerWidget {
  const BuyerMatchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const ShilpkaarTopBar(
        screenLabel: 'Markets',
        subtitle: 'Buyer Match & Demand Insights',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            BuyerMatchTitleBanner(),
            SizedBox(height: 16),
            BuyerMatchAiInsightCard(),
            SizedBox(height: 20),
            BuyerMatchHighDemandSection(),
            SizedBox(height: 20),
            BuyerMatchVerifiedBuyersSection(),
            SizedBox(height: 20),
            BuyerMatchVoiceAssistantBar(),
            SizedBox(height: 20),
            BuyerMatchExpoShowcaseCard(),
            SizedBox(height: 36),
          ],
        ),
      ),
    );
  }
}
