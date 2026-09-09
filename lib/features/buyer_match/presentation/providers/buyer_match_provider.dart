import 'package:flutter_riverpod/flutter_riverpod.dart';

class BuyerMatchState {
  final bool isListeningAudio;
  final bool isQuoteSentCraftsOfBharat;
  final bool isQuoteSending;
  final String aiInsightText;

  BuyerMatchState({
    this.isListeningAudio = false,
    this.isQuoteSentCraftsOfBharat = false,
    this.isQuoteSending = false,
    this.aiInsightText =
        'Terracotta festive demand is spiking 3x over last quarter driven by upcoming Diwali festivities.',
  });

  BuyerMatchState copyWith({
    bool? isListeningAudio,
    bool? isQuoteSentCraftsOfBharat,
    bool? isQuoteSending,
    String? aiInsightText,
  }) {
    return BuyerMatchState(
      isListeningAudio: isListeningAudio ?? this.isListeningAudio,
      isQuoteSentCraftsOfBharat:
          isQuoteSentCraftsOfBharat ?? this.isQuoteSentCraftsOfBharat,
      isQuoteSending: isQuoteSending ?? this.isQuoteSending,
      aiInsightText: aiInsightText ?? this.aiInsightText,
    );
  }
}

class BuyerMatchNotifier extends StateNotifier<BuyerMatchState> {
  BuyerMatchNotifier() : super(BuyerMatchState());

  void toggleAudioListen() {
    state = state.copyWith(isListeningAudio: !state.isListeningAudio);
  }

  Future<void> sendQuote() async {
    state = state.copyWith(isQuoteSending: true);
    await Future.delayed(const Duration(milliseconds: 1000));
    state = state.copyWith(
      isQuoteSending: false,
      isQuoteSentCraftsOfBharat: true,
    );
  }
}

final buyerMatchProvider =
    StateNotifierProvider<BuyerMatchNotifier, BuyerMatchState>((ref) {
  return BuyerMatchNotifier();
});
