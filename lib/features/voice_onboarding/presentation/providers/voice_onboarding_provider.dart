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

  void toggleListening({String? languageCode}) {
    final isHi = (languageCode ?? '') != 'en';
    if (state.isListening) {
      // Stop listening and populate fields
      state = state.copyWith(
        isListening: false,
        hasSpoken: true,
        transcription: isHi
            ? "मेरा नाम रामकिशोर प्रजापति है। मैं जयपुर से हूँ और मिट्टी के टेराकोटा बर्तन बनाता हूँ, 12 साल का अनुभव है।"
            : "My name is Ramkishore Prajapati. I am from Jaipur and make terracotta clay pottery, 12 years of experience.",
        artisanName: isHi ? "रामकिशोर प्रजापति" : "Ramkishore Prajapati",
        craftCategory: isHi ? "टेराकोटा एवं मिट्टी के बर्तन" : "Terracotta & Clay Pottery",
        location: isHi ? "जयपुर, राजस्थान" : "Jaipur, Rajasthan",
        experience: isHi ? "12+ वर्ष मास्टर शिल्पी" : "12+ Years Master Artisan",
        preferredLanguage: isHi ? "Hindi / हिंदी" : "English",
      );
    } else {
      // Start listening
      state = state.copyWith(
        isListening: true,
        transcription: isHi
            ? "सुन रहा हूँ... बोलिए (नाम, शिल्प, शहर)..."
            : "Listening... Speak (Name, Craft, City)...",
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

