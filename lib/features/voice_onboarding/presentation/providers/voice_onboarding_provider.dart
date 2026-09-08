import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/voice_onboarding/data/models/craft_tag.dart';

class VoiceOnboardingState {
  final bool isListening;
  final String recognizedCraft;
  final String transcription;
  final CraftTag? selectedTag;

  VoiceOnboardingState({
    this.isListening = false,
    this.recognizedCraft = '',
    this.transcription = '',
    this.selectedTag,
  });
}

class VoiceOnboardingNotifier extends StateNotifier<VoiceOnboardingState> {
  VoiceOnboardingNotifier() : super(VoiceOnboardingState());

  void toggleListening() {
    state = VoiceOnboardingState(
      isListening: !state.isListening,
      transcription: "Main Kumhar hoon, mitti ke bartan aur meenakari diya banata hoon",
      recognizedCraft: "Kumhar (Pottery)",
    );
  }
}

final voiceOnboardingProvider = StateNotifierProvider<VoiceOnboardingNotifier, VoiceOnboardingState>((ref) {
  return VoiceOnboardingNotifier();
});
