import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

export '../l10n/app_localizations.dart';

extension L10nX on BuildContext {
  /// Geçerli dilin metinleri: `context.l10n.appTitle`
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Sistem dili destekleniyorsa onu, değilse İngilizceyi seçer.
/// Uygulama açıkken sistem dili değişirse Flutter bunu otomatik yeniden çağırır.
Locale resolveAppLocale(List<Locale>? deviceLocales, Iterable<Locale> supported) {
  for (final device in deviceLocales ?? const <Locale>[]) {
    for (final s in supported) {
      if (s.languageCode == device.languageCode) return s;
    }
  }
  return const Locale('en');
}
