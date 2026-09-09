import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../../../catalog/presentation/widgets/catalog_title_header.dart';
import '../../../catalog/presentation/widgets/catalog_hero_bento_card.dart';
import '../../../catalog/presentation/widgets/catalog_voice_banner.dart';
import '../../../catalog/presentation/widgets/catalog_form_fields.dart';
import '../../../catalog/presentation/widgets/catalog_actions_footer.dart';
import '../../../catalog/presentation/widgets/catalog_voice_hud.dart';

/// Screen: Product Catalog Details & Voice Editor
class ProductDetailsScreen extends ConsumerStatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  ConsumerState<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  bool _showVoiceHud = false;
  String _activeVoiceFieldName = 'Field';

  void _triggerVoiceHud(String fieldName) {
    setState(() {
      _activeVoiceFieldName = fieldName;
      _showVoiceHud = true;
    });
  }

  void _hideVoiceHud() {
    setState(() {
      _showVoiceHud = false;
    });
  }

  @override
  Widget build(BuildContext context) {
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
          screenLabel: 'Product Details',
          subtitle: 'Voice & AI Catalog Editor',
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.warmSand),
            onPressed: () => Navigator.maybePop(context),
          ),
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
                  padding: const EdgeInsets.fromLTRB(18.0, 16.0, 18.0, 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CatalogTitleHeader(),
                      const SizedBox(height: 14),
                      const CatalogHeroBentoCard(),
                      const SizedBox(height: 16),
                      CatalogVoiceBanner(
                        onTapMic: () => _triggerVoiceHud('Voice Search / Edit'),
                      ),
                      const SizedBox(height: 18),
                      CatalogFormFields(
                        onTriggerVoice: _triggerVoiceHud,
                      ),
                      const SizedBox(height: 24),
                      const CatalogActionsFooter(),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // Floating Voice HUD Feedback Overlay
              if (_showVoiceHud)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 20,
                  child: CatalogVoiceHud(
                    activeFieldName: _activeVoiceFieldName,
                    onClose: _hideVoiceHud,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
