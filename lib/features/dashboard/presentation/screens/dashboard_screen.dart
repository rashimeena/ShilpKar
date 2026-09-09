import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';

import '../providers/dashboard_provider.dart';
import '../widgets/dashboard_greeting_bar.dart';
import '../widgets/dashboard_hero_voice_card.dart';
import '../widgets/dashboard_marketplaces_section.dart';
import '../widgets/dashboard_metrics_grid.dart';
import '../widgets/dashboard_products_section.dart';
import '../widgets/dashboard_quick_tip_banner.dart';


/// Screen 4: Home Dashboard for Shilpkaar (Voice-First Artisan OS)
/// Background: artisan texture tiled subtly across warm cream canvas.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: ShilpkaarTopBar(
        screenLabel: l10n.navHome,
        subtitle: l10n.appTagline,
      ),

      body: Stack(
        children: [
          // ── Full-screen artisan texture background (very subtle) ──
          Positioned.fill(
            child: Opacity(
              opacity: 0.07,
              child: Image.asset(
                'assets/images/artisan_texture.jpg',
                fit: BoxFit.cover,
                repeat: ImageRepeat.repeat,
                errorBuilder: (context, error, _) => const SizedBox.shrink(),
              ),
            ),
          ),

          // ── Scrollable content ──
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: 16.0,
                bottom: 24.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Greeting Card (नमस्ते, राजेश!)
                  DashboardGreetingBar(artisanName: state.artisanName),
                  const SizedBox(height: 16),

                  // 2. Hero Voice Card (Bolke List Karo)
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

                  // 6. Quick Tip Banner
                  const DashboardQuickTipBanner(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
