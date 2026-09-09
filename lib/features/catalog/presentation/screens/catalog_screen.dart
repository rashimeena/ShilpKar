import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../widgets/catalog_overview_hero_card.dart';
import '../widgets/catalog_category_filter_bar.dart';
import '../widgets/catalog_batch_action_bar.dart';
import '../widgets/catalog_product_grid.dart';
import '../widgets/catalog_overview_footer.dart';

/// Screen: AI Catalog Overview (Matching the user reference mockup)
class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.warmCream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.warmCream,
        appBar: ShilpkaarTopBar(
          screenLabel: l10n.catalogTitle,
          subtitle: l10n.catalogSubtitle,
          trailingActions: [
            IconButton(
              icon: const Icon(Icons.search, color: AppColors.warmSand, size: 22),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.auto_awesome, color: AppColors.warmSand, size: 20),
              onPressed: () {
                context.push('/add-product');
              },
            ),
          ],
        ),
        body: Container(
          color: AppColors.warmCream,
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              // Subtle artisan texture canvas background
              Positioned.fill(
                child: Container(
                  color: AppColors.warmCream,
                  child: Opacity(
                    opacity: 0.06,
                    child: Image.asset(
                      'assets/images/artisan_texture.jpg',
                      fit: BoxFit.cover,
                      repeat: ImageRepeat.repeat,
                      errorBuilder: (context, error, _) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),

              // Main scrollable content
              SafeArea(
                bottom: false,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 80.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      // 1. AI Auto-Categorized Hero Banner
                      CatalogOverviewHeroCard(),
                      SizedBox(height: 14),

                      // 2. Category Filter Pills Bar (All, Pottery, Textile...)
                      CatalogCategoryFilterBar(),
                      SizedBox(height: 14),

                      // 3. Selection & Batch Actions Bar (7 Selected, Publish All, Update Price)
                      CatalogBatchActionBar(),
                      SizedBox(height: 14),

                      // 4. 2-Column Product Grid
                      CatalogProductGrid(),
                      SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // 5. Sticky Bottom Footer Action Dock
              const Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: CatalogOverviewFooter(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


