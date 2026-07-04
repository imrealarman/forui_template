import 'package:flutter/material.dart';

import 'package:base_flutter/l10n/app_localizations.dart';

/// Locale and text-direction configuration for the app.
abstract final class AppLocale {
  /// Locale used when the device language is not supported by the app.
  static const Locale fallbackLocale = Locale('en');

  /// Locales supported by this app (generated from the `.arb` files).
  static const List<Locale> supported = AppLocalizations.supportedLocales;

  /// Resolves the device's preferred languages against [supportedLocales].
  ///
  /// Returns the first device language the app supports (matched by language
  /// code, so `fa_IR` still maps to `fa`), otherwise [fallbackLocale].
  ///
  /// Pass this to `MaterialApp.localeListResolutionCallback` and leave
  /// `MaterialApp.locale` unset so the app follows the system language.
  static Locale resolve(
    List<Locale>? deviceLocales,
    Iterable<Locale> supportedLocales,
  ) {
    for (final device in deviceLocales ?? const <Locale>[]) {
      for (final locale in supportedLocales) {
        if (locale.languageCode == device.languageCode) {
          return locale;
        }
      }
    }
    return fallbackLocale;
  }
}
