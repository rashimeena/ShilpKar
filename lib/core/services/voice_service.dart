import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Voice Service Interface for Bhashini + Whisper Large v3
/// Supports speech-to-text, text-to-speech, and language recognition in Hinglish/Marathi/Bhojpuri.
abstract class VoiceService {
  Future<void> startListening({required String languageCode, required Function(String text) onResult});
  Future<void> stopListening();
  Future<void> speakText(String text, {String? languageCode});
}

class MockVoiceService implements VoiceService {
  @override
  Future<void> startListening({required String languageCode, required Function(String text) onResult}) async {
    // Simulated voice recognition for noisy haats with on-device VAD
    await Future.delayed(const Duration(seconds: 1));
    onResult("I make handcrafted terracotta pottery and clay lamps");
  }

  @override
  Future<void> stopListening() async {}

  @override
  Future<void> speakText(String text, {String? languageCode}) async {
    // Simulated TTS output for low-literacy artisans
  }
}

final voiceServiceProvider = Provider<VoiceService>((ref) {
  return MockVoiceService();
});
