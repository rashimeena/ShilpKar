import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class WelcomeState {
  final String selectedLanguage;
  const WelcomeState({this.selectedLanguage = 'hi'});
}

class WelcomeNotifier extends StateNotifier<WelcomeState> {
  final Ref _ref;

  WelcomeNotifier(this._ref, [String initialLanguage = 'hi'])
      : super(WelcomeState(selectedLanguage: initialLanguage));

  void setLanguage(String langCode) {
    state = WelcomeState(selectedLanguage: langCode);
    _ref.read(localeProvider.notifier).setLocale(Locale(langCode));
  }
}

final welcomeProvider = StateNotifierProvider<WelcomeNotifier, WelcomeState>((ref) {
  final activeLocale = ref.watch(localeProvider);
  return WelcomeNotifier(ref, activeLocale.languageCode);
});
