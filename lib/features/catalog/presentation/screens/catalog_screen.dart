import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/shilpkaar_top_bar.dart';
import '../widgets/catalog_top_announcement.dart';
import '../widgets/catalog_title_header.dart';
import '../widgets/catalog_hero_bento_card.dart';
import '../widgets/catalog_voice_banner.dart';
import '../widgets/catalog_form_fields.dart';
import '../widgets/catalog_actions_footer.dart';
import '../widgets/catalog_voice_hud.dart';

/// Screen: AI Catalog (Modular widgets, custom AppColors theme, voice editing & multi-language support)
class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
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
    return Scaffold(
      backgroundColor: AppColors.warmCream,
      appBar: const ShilpkaarTopBar(
        screenLabel: 'Products',
        subtitle: 'AI-Powered Catalog Manager',
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CatalogTopAnnouncement(),
                const SizedBox(height: 16),
                const CatalogTitleHeader(),
                const SizedBox(height: 16),
                const CatalogHeroBentoCard(),
                const SizedBox(height: 16),
                CatalogVoiceBanner(
                  onTapMic: () => _triggerVoiceHud('Voice Search / Edit'),
                ),
                const SizedBox(height: 16),
                CatalogFormFields(
                  onTriggerVoice: _triggerVoiceHud,
                ),
                const SizedBox(height: 24),
                const CatalogActionsFooter(),
                const SizedBox(height: 32),
              ],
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
    );
  }
}
