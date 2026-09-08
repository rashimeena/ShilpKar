import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/add_product/data/models/raw_product_input.dart';

class AddProductNotifier extends StateNotifier<RawProductInput> {
  AddProductNotifier() : super(RawProductInput());

  void setCapturedPhoto(String path) {
    state = RawProductInput(
      imagePath: path,
      voiceAudioPath: state.voiceAudioPath,
      detectedVoiceDescription: state.detectedVoiceDescription,
    );
  }

  void setVoiceNote(String text) {
    state = RawProductInput(
      imagePath: state.imagePath,
      voiceAudioPath: 'recorded_voice.wav',
      detectedVoiceDescription: text,
    );
  }
}

final addProductProvider = StateNotifierProvider<AddProductNotifier, RawProductInput>((ref) {
  return AddProductNotifier();
});
