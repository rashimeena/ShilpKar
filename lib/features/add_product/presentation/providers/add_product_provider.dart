import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddProductState {
  final bool isListening;
  final String imagePath;
  final String transcript;
  final String subtitleNote;
  final int aiStep;
  final Map<String, String> extractedTags;

  AddProductState({
    this.isListening = false,
    this.imagePath = '',
    this.transcript = '“It\'s a handmade 6-inch clay diya, selling for ₹850.”',
    this.subtitleNote = 'Natural terracotta finish, artisanal festive collection',
    this.aiStep = 2,
    this.extractedTags = const {
      'Item': 'Clay Diya',
      'Size': '6 Inch',
      'Price': '₹850',
    },
  });

  AddProductState copyWith({
    bool? isListening,
    String? imagePath,
    String? transcript,
    String? subtitleNote,
    int? aiStep,
    Map<String, String>? extractedTags,
  }) {
    return AddProductState(
      isListening: isListening ?? this.isListening,
      imagePath: imagePath ?? this.imagePath,
      transcript: transcript ?? this.transcript,
      subtitleNote: subtitleNote ?? this.subtitleNote,
      aiStep: aiStep ?? this.aiStep,
      extractedTags: extractedTags ?? this.extractedTags,
    );
  }
}

class AddProductNotifier extends StateNotifier<AddProductState> {
  AddProductNotifier() : super(AddProductState());

  void toggleListening() {
    state = state.copyWith(isListening: !state.isListening);
  }

  void startVoiceCapture() {
    state = state.copyWith(isListening: true, aiStep: 2);
  }

  void selectPhoto(String path) {
    state = state.copyWith(imagePath: path);
  }
}

final addProductProvider = StateNotifierProvider<AddProductNotifier, AddProductState>((ref) {
  return AddProductNotifier();
});
