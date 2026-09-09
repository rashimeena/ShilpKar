import 'package:flutter_riverpod/flutter_riverpod.dart';

class SmartPricingState {
  static const String defaultAdvisorText =
      'Festival demand is rising. ₹850 gives you a healthy ₹280 margin per item while staying 12% more competitive than machine-made alternatives.';
  static const String defaultDemandLevel = 'High ↑';

  final double suggestedPrice;
  final double? customPrice;
  final double materialCost;
  final double packagingCost;
  final double minMarketPrice;
  final double maxMarketPrice;
  final bool isPriceAccepted;
  final bool isVoiceOverlayOpen;
  final String advisorText;
  final String demandLevel;
  final String growthPercentage;

  SmartPricingState({
    this.suggestedPrice = 850.0,
    this.customPrice,
    this.materialCost = 470.0,
    this.packagingCost = 100.0,
    this.minMarketPrice = 750.0,
    this.maxMarketPrice = 920.0,
    this.isPriceAccepted = false,
    this.isVoiceOverlayOpen = false,
    this.advisorText = defaultAdvisorText,
    this.demandLevel = defaultDemandLevel,
    this.growthPercentage = '+31%',
  });

  double get activePrice => customPrice ?? suggestedPrice;
  double get profitMargin => activePrice - (materialCost + packagingCost);
  int get marginPercentage => ((profitMargin / activePrice) * 100).round();

  SmartPricingState copyWith({
    double? suggestedPrice,
    double? customPrice,
    double? materialCost,
    double? packagingCost,
    double? minMarketPrice,
    double? maxMarketPrice,
    bool? isPriceAccepted,
    bool? isVoiceOverlayOpen,
    String? advisorText,
    String? demandLevel,
    String? growthPercentage,
  }) {
    return SmartPricingState(
      suggestedPrice: suggestedPrice ?? this.suggestedPrice,
      customPrice: customPrice ?? this.customPrice,
      materialCost: materialCost ?? this.materialCost,
      packagingCost: packagingCost ?? this.packagingCost,
      minMarketPrice: minMarketPrice ?? this.minMarketPrice,
      maxMarketPrice: maxMarketPrice ?? this.maxMarketPrice,
      isPriceAccepted: isPriceAccepted ?? this.isPriceAccepted,
      isVoiceOverlayOpen: isVoiceOverlayOpen ?? this.isVoiceOverlayOpen,
      advisorText: advisorText ?? this.advisorText,
      demandLevel: demandLevel ?? this.demandLevel,
      growthPercentage: growthPercentage ?? this.growthPercentage,
    );
  }
}

class SmartPricingNotifier extends StateNotifier<SmartPricingState> {
  SmartPricingNotifier() : super(SmartPricingState());

  void acceptPrice() {
    state = state.copyWith(isPriceAccepted: true);
  }

  void openVoiceOverlay() {
    state = state.copyWith(isVoiceOverlayOpen: true);
  }

  void closeVoiceOverlay() {
    state = state.copyWith(isVoiceOverlayOpen: false);
  }

  void setCustomPrice(double price) {
    state = state.copyWith(
      customPrice: price,
      isPriceAccepted: true,
      isVoiceOverlayOpen: false,
    );
  }
}

final smartPricingProvider =
    StateNotifierProvider<SmartPricingNotifier, SmartPricingState>((ref) {
  return SmartPricingNotifier();
});
