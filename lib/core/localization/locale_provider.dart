import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/l10n/app_localizations.dart';

/// Available application locales
class AppLocales {
  static const hindi = Locale('hi');
  static const english = Locale('en');

  static const supported = [hindi, english];

  static bool isHindi(Locale locale) => locale.languageCode == 'hi';
  static bool isEnglish(Locale locale) => locale.languageCode == 'en';
}

/// State notifier managing current application locale
class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier([super.initialLocale = AppLocales.hindi]);

  void setLocale(Locale newLocale) {
    if (state != newLocale && AppLocales.supported.contains(newLocale)) {
      state = newLocale;
    }
  }

  void setLanguageCode(String code) {
    if (code == 'hi') {
      state = AppLocales.hindi;
    } else if (code == 'en') {
      state = AppLocales.english;
    }
  }

  void toggleLocale() {
    if (state == AppLocales.hindi) {
      state = AppLocales.english;
    } else {
      state = AppLocales.hindi;
    }
  }
}

/// Global provider for application active locale
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

/// Extension on BuildContext for quick access to AppLocalizations
extension LocalizedBuildContext on BuildContext {
  AppLocalizations get l10n {
    final localizations = AppLocalizations.of(this);
    assert(localizations != null, 'No AppLocalizations found in context');
    return localizations!;
  }
}
