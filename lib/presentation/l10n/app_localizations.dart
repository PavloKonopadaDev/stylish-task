import 'package:flutter/material.dart';
import 'package:stylish_task/generated/l10n/app_localizations.dart';

extension BuildContextExt on BuildContext {
  AppLocalizations get tr => AppLocalizations.of(this)!;
}

class AppLocalizationHelper {
  static const List<Locale> supportedLocales = [Locale('en', '')];

  static const Locale fallbackLocale = Locale('en', '');

  static Locale getLocaleFromLanguageCode(String languageCode) {
    for (final locale in supportedLocales) {
      if (locale.languageCode == languageCode) {
        return locale;
      }
    }
    return fallbackLocale;
  }

  static String getLanguageName(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      default:
        return 'English';
    }
  }

  static bool isLocaleSupported(Locale locale) {
    return supportedLocales.any(
      (supportedLocale) => supportedLocale.languageCode == locale.languageCode,
    );
  }
}
