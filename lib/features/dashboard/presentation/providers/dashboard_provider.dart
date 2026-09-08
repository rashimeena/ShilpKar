import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardState {
  final String artisanName;
  final bool isVoiceRecording;
  final int activeBottomTab;
  final int totalOrders;
  final String monthlyEarnings;
  final int activeStoresCount;

  DashboardState({
    this.artisanName = 'Rajesh',
    this.isVoiceRecording = false,
    this.activeBottomTab = 0,
    this.totalOrders = 24,
    this.monthlyEarnings = '₹12.4k',
    this.activeStoresCount = 3,
  });

  DashboardState copyWith({
    String? artisanName,
    bool? isVoiceRecording,
    int? activeBottomTab,
    int? totalOrders,
    String? monthlyEarnings,
    int? activeStoresCount,
  }) {
    return DashboardState(
      artisanName: artisanName ?? this.artisanName,
      isVoiceRecording: isVoiceRecording ?? this.isVoiceRecording,
      activeBottomTab: activeBottomTab ?? this.activeBottomTab,
      totalOrders: totalOrders ?? this.totalOrders,
      monthlyEarnings: monthlyEarnings ?? this.monthlyEarnings,
      activeStoresCount: activeStoresCount ?? this.activeStoresCount,
    );
  }
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  DashboardNotifier() : super(DashboardState());

  void toggleVoiceRecording() {
    state = state.copyWith(isVoiceRecording: !state.isVoiceRecording);
  }

  void setBottomTab(int index) {
    state = state.copyWith(activeBottomTab: index);
  }
}

final dashboardProvider = StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
  return DashboardNotifier();
});
