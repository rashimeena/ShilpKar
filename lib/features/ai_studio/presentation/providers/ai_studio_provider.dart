import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/ai_studio/data/models/studio_image_variant.dart';

final aiStudioProvider = Provider<List<StudioImageVariant>>((ref) {
  return [
    StudioImageVariant(title: 'White BG (Clean)', targetChannel: 'GeM Portal Standard', imagePath: 'assets/gem_white.jpg'),
    StudioImageVariant(title: 'Lifestyle Mandir Mockup', targetChannel: 'Amazon Karigar', imagePath: 'assets/amazon_lifestyle.jpg'),
    StudioImageVariant(title: 'Festival Theme (Diwali Light)', targetChannel: 'ONDC Festival Haat', imagePath: 'assets/diwali_theme.jpg'),
    StudioImageVariant(title: 'Square Catalog (1:1)', targetChannel: 'Instagram & WhatsApp', imagePath: 'assets/square_catalog.jpg'),
  ];
});
