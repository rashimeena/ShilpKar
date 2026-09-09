import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailsState {
  final String title;
  final double price;
  final int stock;
  final int totalViews;
  final int unitsSold;
  final bool isSyncing;
  final bool isSyncedSuccess;
  final bool isAudioPlaying;
  final String advisorText;

  ProductDetailsState({
    this.title = 'Handcrafted Terracotta Jaali Lamp',
    this.price = 850.0,
    this.stock = 12,
    this.totalViews = 128,
    this.unitsSold = 24,
    this.isSyncing = false,
    this.isSyncedSuccess = false,
    this.isAudioPlaying = false,
    this.advisorText =
        '45% more buyers are viewing your terracotta lamp this week. Only 12 lamps remaining in stock. Consider increasing stock for peak festival demand.',
  });

  ProductDetailsState copyWith({
    String? title,
    double? price,
    int? stock,
    int? totalViews,
    int? unitsSold,
    bool? isSyncing,
    bool? isSyncedSuccess,
    bool? isAudioPlaying,
    String? advisorText,
  }) {
    return ProductDetailsState(
      title: title ?? this.title,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      totalViews: totalViews ?? this.totalViews,
      unitsSold: unitsSold ?? this.unitsSold,
      isSyncing: isSyncing ?? this.isSyncing,
      isSyncedSuccess: isSyncedSuccess ?? this.isSyncedSuccess,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      advisorText: advisorText ?? this.advisorText,
    );
  }
}

class ProductDetailsNotifier extends StateNotifier<ProductDetailsState> {
  ProductDetailsNotifier() : super(ProductDetailsState());

  void addStock(int count) {
    state = state.copyWith(stock: state.stock + count);
  }

  void toggleAudioPlayback() {
    state = state.copyWith(isAudioPlaying: !state.isAudioPlaying);
  }

  Future<void> syncAllMarketplaces() async {
    state = state.copyWith(isSyncing: true, isSyncedSuccess: false);
    await Future.delayed(const Duration(milliseconds: 1200));
    state = state.copyWith(isSyncing: false, isSyncedSuccess: true);
    await Future.delayed(const Duration(seconds: 3));
    state = state.copyWith(isSyncedSuccess: false);
  }
}

final productDetailsProvider =
    StateNotifierProvider<ProductDetailsNotifier, ProductDetailsState>((ref) {
  return ProductDetailsNotifier();
});
