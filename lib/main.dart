import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/app_theme.dart';
import 'core/l10n.dart';
import 'core/screenshot_mode.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const PhoneVitaApp());
}

class PhoneVitaApp extends StatelessWidget {
  const PhoneVitaApp({super.key});

  ThemeData _platform(ThemeData t) =>
      kScreenshotIos ? t.copyWith(platform: TargetPlatform.iOS) : t;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: _platform(AppTheme.light),
      darkTheme: _platform(AppTheme.dark),
      // `locale` verilmediği için uygulama sistem dilini izler; sistem dili
      // değiştiğinde yeniden başlatmaya gerek kalmadan anında güncellenir.
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: resolveAppLocale,
      home: const HomeScreen(),
    );
  }
}
