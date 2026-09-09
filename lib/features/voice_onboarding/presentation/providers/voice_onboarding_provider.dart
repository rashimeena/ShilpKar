import 'package:flutter_riverpod/flutter_riverpod.dart';

class VoiceOnboardingState {
  final bool isListening;
  final bool hasSpoken;
  final String transcription;
  final String artisanName;
  final String craftCategory;
  final String location;
  final String experience;
  final String preferredLanguage;

  VoiceOnboardingState({
    this.isListening = false,
    this.hasSpoken = false,
    this.transcription = '',
    this.artisanName = '',
    this.craftCategory = '',
    this.location = '',
    this.experience = '',
    this.preferredLanguage = 'Hindi / हिंदी',
  });

  VoiceOnboardingState copyWith({
    bool? isListening,
    bool? hasSpoken,
    String? transcription,
    String? artisanName,
    String? craftCategory,
    String? location,
    String? experience,
    String? preferredLanguage,
  }) {
    return VoiceOnboardingState(
      isListening: isListening ?? this.isListening,
      hasSpoken: hasSpoken ?? this.hasSpoken,
      transcription: transcription ?? this.transcription,
      artisanName: artisanName ?? this.artisanName,
      craftCategory: craftCategory ?? this.craftCategory,
      location: location ?? this.location,
      experience: experience ?? this.experience,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
    );
  }
}

class VoiceOnboardingNotifier extends StateNotifier<VoiceOnboardingState> {
  VoiceOnboardingNotifier() : super(VoiceOnboardingState());

  void toggleListening() {
    if (state.isListening) {
      // Stop listening and populate fields
      state = state.copyWith(
        isListening: false,
        hasSpoken: true,
        transcription: "Mera naam Ramkishore Prajapati hai. Main Jaipur se hu aur mitti ke terracotta bartan banata hu, 12 saal ka anubhav hai.",
        artisanName: "Ramkishore Prajapati",
        craftCategory: "Terracotta & Clay Pottery",
        location: "Jaipur, Rajasthan",
        experience: "12+ Years Master Artisan",
        preferredLanguage: "Hindi / हिंदी",
      );
    } else {
      // Start listening
      state = state.copyWith(
        isListening: true,
        transcription: "Listening... Boliyen (Name, Craft, City)...",
      );
    }
  }

  void updateArtisanName(String val) => state = state.copyWith(artisanName: val);
  void updateCraftCategory(String val) => state = state.copyWith(craftCategory: val);
  void updateLocation(String val) => state = state.copyWith(location: val);
  void updateExperience(String val) => state = state.copyWith(experience: val);
  void updatePreferredLanguage(String val) => state = state.copyWith(preferredLanguage: val);
}

final voiceOnboardingProvider = StateNotifierProvider<VoiceOnboardingNotifier, VoiceOnboardingState>((ref) {
  return VoiceOnboardingNotifier();
});

