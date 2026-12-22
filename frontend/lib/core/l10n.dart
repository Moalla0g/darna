import 'package:flutter/material.dart';
import 'package:darna/l10n/app_localizations.dart';

export 'package:darna/l10n/app_localizations.dart';

enum AppLocale {
  en('en', 'English', Locale('en')),
  fr('fr', 'Français', Locale('fr')),
  ar('ar', 'العربية', Locale('ar'));

  const AppLocale(this.code, this.nativeName, this.locale);

  final String code;
  final String nativeName;
  final Locale locale;

  bool get isRtl => this == AppLocale.ar;

  static AppLocale fromCode(String? code) {
    return AppLocale.values.firstWhere(
      (l) => l.code == code,
      orElse: () => AppLocale.en,
    );
  }
}

final ValueNotifier<AppLocale> localeNotifier = ValueNotifier<AppLocale>(
  AppLocale.en,
);

class L10n {
  const L10n._();

  /// Compile-time typed [AppLocalizations] for the active [localeNotifier].
  /// Useful in services without a [BuildContext].
  static AppLocalizations get current =>
      lookupAppLocalizations(localeNotifier.value.locale);

  /// Returns [AppLocalizations] from [context] when inside a localized
  /// [MaterialApp], falling back to [current] in isolated widget tests.
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        current;
  }
}
