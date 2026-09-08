import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomeState {
  final String selectedLanguage;
  const WelcomeState({this.selectedLanguage = 'en'});
}

class WelcomeNotifier extends StateNotifier<WelcomeState> {
  WelcomeNotifier() : super(const WelcomeState());

  void setLanguage(String langCode) {
    state = WelcomeState(selectedLanguage: langCode);
  }
}

final welcomeProvider = StateNotifierProvider<WelcomeNotifier, WelcomeState>((ref) {
  return WelcomeNotifier();
});
