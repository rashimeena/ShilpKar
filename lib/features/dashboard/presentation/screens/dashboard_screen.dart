import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

import '../providers/dashboard_provider.dart';
import '../widgets/dashboard_bottom_nav_bar.dart';
import '../widgets/dashboard_greeting_bar.dart';
import '../widgets/dashboard_hero_voice_card.dart';
import '../widgets/dashboard_marketplaces_section.dart';
import '../widgets/dashboard_metrics_grid.dart';
import '../widgets/dashboard_products_section.dart';
import '../widgets/dashboard_quick_tip_banner.dart';
import '../widgets/dashboard_top_header.dart';

/// Screen 4: Home Dashboard for Shilpkaar (Voice-First Artisan OS)
/// Converted cleanly from HTML/CSS design into modular Flutter architecture.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);

    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const DashboardTopHeader(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Greeting Header ("Welcome, Rajesh! 🙏")
              DashboardGreetingBar(artisanName: state.artisanName),
              const SizedBox(height: 20),

              // 2. Hero Voice Card ("List by Voice")
              const DashboardHeroVoiceCard(),
              const SizedBox(height: 20),

              // 3. Business Metrics 3-Column Grid (Orders, Earnings, Stores)
              const DashboardMetricsGrid(),
              const SizedBox(height: 24),

              // 4. Artisan Products Section (Your Products)
              const DashboardProductsSection(),
              const SizedBox(height: 24),

              // 5. Marketplace Connections (Amazon, Flipkart, Meesho)
              const DashboardMarketplacesSection(),
              const SizedBox(height: 24),

              // 6. Artisan Voice Quick Tip Banner
              const DashboardQuickTipBanner(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const DashboardBottomNavBar(),
    );
  }
}
