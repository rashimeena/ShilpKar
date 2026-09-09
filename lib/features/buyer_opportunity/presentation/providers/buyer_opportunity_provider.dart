import 'package:flutter_riverpod/flutter_riverpod.dart';

class BuyerOpportunityState {
  final double unitRate;
  final int quantity;
  final double baseCostPerSet;
  final bool isQuoteSent;
  final bool isSendingQuote;
  final bool showSuccessToast;

  BuyerOpportunityState({
    this.unitRate = 820.0,
    this.quantity = 200,
    this.baseCostPerSet = 540.0,
    this.isQuoteSent = false,
    this.isSendingQuote = false,
    this.showSuccessToast = false,
  });

  double get totalDealValue => unitRate * quantity;
  double get totalNetProfit => (unitRate - baseCostPerSet) * quantity;

  BuyerOpportunityState copyWith({
    double? unitRate,
    int? quantity,
    double? baseCostPerSet,
    bool? isQuoteSent,
    bool? isSendingQuote,
    bool? showSuccessToast,
  }) {
    return BuyerOpportunityState(
      unitRate: unitRate ?? this.unitRate,
      quantity: quantity ?? this.quantity,
      baseCostPerSet: baseCostPerSet ?? this.baseCostPerSet,
      isQuoteSent: isQuoteSent ?? this.isQuoteSent,
      isSendingQuote: isSendingQuote ?? this.isSendingQuote,
      showSuccessToast: showSuccessToast ?? this.showSuccessToast,
    );
  }
}

class BuyerOpportunityNotifier extends StateNotifier<BuyerOpportunityState> {
  BuyerOpportunityNotifier() : super(BuyerOpportunityState());

  void incrementRate() {
    if (state.unitRate < 950) {
      state = state.copyWith(unitRate: state.unitRate + 10);
    }
  }

  void decrementRate() {
    if (state.unitRate > 720) {
      state = state.copyWith(unitRate: state.unitRate - 10);
    }
  }

  Future<void> sendQuote() async {
    state = state.copyWith(isSendingQuote: true);
    await Future.delayed(const Duration(milliseconds: 800));
    state = state.copyWith(
      isSendingQuote: false,
      isQuoteSent: true,
      showSuccessToast: true,
    );
  }

  void dismissToast() {
    state = state.copyWith(showSuccessToast: false);
  }
}

final buyerOpportunityProvider = StateNotifierProvider<
    BuyerOpportunityNotifier, BuyerOpportunityState>((ref) {
  return BuyerOpportunityNotifier();
});
