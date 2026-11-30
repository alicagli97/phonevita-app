import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:telefon_bakim/core/l10n.dart';
import 'package:telefon_bakim/main.dart';

void main() {
  testWidgets('Ana ekran açılır ve araç kartları görünür', (tester) async {
    await tester.pumpWidget(const PhoneVitaApp());
    await tester.pumpAndSettle();

    expect(find.text('PhoneVita'), findsWidgets);
    expect(find.text('Speaker Cleaner'), findsOneWidget);
    expect(find.text('Pixel Fixer'), findsOneWidget);
  });

  testWidgets('Desteklenmeyen dilde İngilizceye düşer', (tester) async {
    final locale = resolveAppLocale(
      const [Locale('ko')],
      AppLocalizations.supportedLocales,
    );
    expect(locale, const Locale('en'));
  });

  testWidgets('Sistem dili Türkçe ise Türkçe seçilir', (tester) async {
    final locale = resolveAppLocale(
      const [Locale('tr', 'TR')],
      AppLocalizations.supportedLocales,
    );
    expect(locale.languageCode, 'tr');
  });

  test('12 dil destekleniyor', () {
    expect(AppLocalizations.supportedLocales.length, 12);
  });
}
