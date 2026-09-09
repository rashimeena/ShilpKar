import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../widgets/product_spotlight_banner.dart';
import '../widgets/product_tactile_metric_strip.dart';
import '../widgets/product_ai_advisor_card.dart';
import '../widgets/product_marketplaces_section.dart';
import '../widgets/product_dual_action_dock.dart';

/// Screen: Product Details (Clean modular Flutter architecture with custom AppColors palette)
class ProductDetailsScreen extends ConsumerWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: ShilpkaarTopBar(
        screenLabel: 'Product',
        subtitle: 'Craft Details & Marketplace Sync',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.deepBronze),
          onPressed: () => Navigator.maybePop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ProductSpotlightBanner(),
            SizedBox(height: 12),
            ProductTactileMetricStrip(),
            SizedBox(height: 16),
            ProductAiAdvisorCard(),
            SizedBox(height: 20),
            ProductMarketplacesSection(),
            SizedBox(height: 24),
            ProductDualActionDock(),
            SizedBox(height: 36),
          ],
        ),
      ),
    );
  }
}
