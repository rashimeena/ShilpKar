import 'package:flutter_riverpod/flutter_riverpod.dart';

class AiStudioState {
  final double sliderValue;
  final String selectedBgStyle;
  final bool isSaved;
  final String beforeImagePath;
  final String afterImagePath;

  AiStudioState({
    this.sliderValue = 0.5,
    this.selectedBgStyle = 'Studio White',
    this.isSaved = false,
    this.beforeImagePath = 'https://lh3.googleusercontent.com/aida-public/AB6AXuCUbXiTYcR7Bg0Svr_nCqcvR3k2oVFY3Z9-ZQegrE9nExIkve2GqjhteoblUgCVBXtf1iRLKHZ3rtlyrlbpodPsuO-CfXPfvYAI6UtQBW899BTK6yeCIPK90ncW7tjfsYsR5a5bnMCFZI1NNHWywvAdXdGHaAXK2o3NZxDTchA79OQwrE38GnaV6Gp_VmLPnaVfKb1BgyHQflipRprkpBMHJ56o0NgtNs0L2YASnEiLFcOWpeacbV6d',
    this.afterImagePath = 'https://lh3.googleusercontent.com/aida-public/AB6AXuBphZbznfbUsSrG7IstxHgvyWmnPKv_BFnTBUSDBX4sTx9PRlAgGn5OenkPfF0x09GVrNqDenQ5oAB9vAmz6xJljOltP9-bx6__qeO99CVA79n7EKlkSrHUNUWRDLlGpzv3Q_M9v4nkh9EKdt1Gnriz6ZXcXPF4XZk2rOdoK3CvhYnKJiIFyOKXXojre5EMrotgUyl-pLkOblOX58iQn0siP4ML2PvbYyIo5_vk7PqwT6rf49fMBFqa',
  });

  AiStudioState copyWith({
    double? sliderValue,
    String? selectedBgStyle,
    bool? isSaved,
    String? beforeImagePath,
    String? afterImagePath,
  }) {
    return AiStudioState(
      sliderValue: sliderValue ?? this.sliderValue,
      selectedBgStyle: selectedBgStyle ?? this.selectedBgStyle,
      isSaved: isSaved ?? this.isSaved,
      beforeImagePath: beforeImagePath ?? this.beforeImagePath,
      afterImagePath: afterImagePath ?? this.afterImagePath,
    );
  }
}

class AiStudioNotifier extends StateNotifier<AiStudioState> {
  AiStudioNotifier() : super(AiStudioState());

  void setSliderValue(double val) {
    state = state.copyWith(sliderValue: val.clamp(0.0, 1.0));
  }

  void selectBackgroundStyle(String style) {
    state = state.copyWith(selectedBgStyle: style);
  }

  void toggleSave() {
    state = state.copyWith(isSaved: !state.isSaved);
  }
}

final aiStudioProvider = StateNotifierProvider<AiStudioNotifier, AiStudioState>((ref) {
  return AiStudioNotifier();
});
