import 'package:flutter_riverpod/flutter_riverpod.dart';

class CatalogState {
  final String selectedLanguage;
  final String title;
  final String category;
  final String material;
  final String colorFinish;
  final String description;
  final List<String> tags;
  final bool isPlayingAudio;

  CatalogState({
    this.selectedLanguage = 'en',
    this.title = 'Handcrafted Clay Diya Set (Set of 4)',
    this.category = 'Home & Living → Festival Decor → Clay Diyas',
    this.material = 'Natural Clay & Organic Terracotta',
    this.colorFinish = 'Warm Terracotta with Ochre Accents',
    this.description = 'Handcrafted terracotta diya made by skilled artisans using traditional wheel throwing and natural kiln firing. Perfect for festive lighting and home decor.',
    this.tags = const ['#Handmade', '#ClayCraft', '#DiwaliDiyas', '#VocalForLocal', '#JaipurPottery'],
    this.isPlayingAudio = false,
  });

  CatalogState copyWith({
    String? selectedLanguage,
    String? title,
    String? category,
    String? material,
    String? colorFinish,
    String? description,
    List<String>? tags,
    bool? isPlayingAudio,
  }) {
    return CatalogState(
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      title: title ?? this.title,
      category: category ?? this.category,
      material: material ?? this.material,
      colorFinish: colorFinish ?? this.colorFinish,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      isPlayingAudio: isPlayingAudio ?? this.isPlayingAudio,
    );
  }
}

class CatalogNotifier extends StateNotifier<CatalogState> {
  CatalogNotifier() : super(CatalogState());

  void setLanguage(String langCode) {
    String updatedDesc = state.description;
    if (langCode == 'hi') {
      updatedDesc = 'पारंपरिक चाक और प्राकृतिक भट्ठी से तैयार हस्तनिर्मित मिट्टी के दीये। रोशनी के त्योहार, दिवाली और घर की सजावट हेतु अत्यंत उत्तम एवं शुद्ध।';
    } else {
      updatedDesc = 'Handcrafted terracotta diya made by skilled artisans using traditional wheel throwing and natural kiln firing. Perfect for festive lighting and home decor.';
    }
    state = state.copyWith(selectedLanguage: langCode, description: updatedDesc);
  }

  void updateField({
    String? title,
    String? category,
    String? material,
    String? colorFinish,
    String? description,
  }) {
    state = state.copyWith(
      title: title ?? state.title,
      category: category ?? state.category,
      material: material ?? state.material,
      colorFinish: colorFinish ?? state.colorFinish,
      description: description ?? state.description,
    );
  }

  void addTag(String tag) {
    if (!state.tags.contains(tag)) {
      state = state.copyWith(tags: [...state.tags, tag]);
    }
  }

  void removeTag(String tag) {
    state = state.copyWith(tags: state.tags.where((t) => t != tag).toList());
  }

  void toggleAudioPlayback() {
    state = state.copyWith(isPlayingAudio: !state.isPlayingAudio);
  }
}

final catalogProvider = StateNotifierProvider<CatalogNotifier, CatalogState>((ref) {
  return CatalogNotifier();
});
