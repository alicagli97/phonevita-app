import 'package:flutter/foundation.dart';

/// Mağaza ekran görüntüsü derlemeleri için bayraklar. Normal derlemelerde ikisi de false.
///
/// `--dart-define=SCREENSHOT=true`      -> yalnızca emülatörde görünen notları gizler
/// `--dart-define=SCREENSHOT_IOS=true`  -> arayüzü iOS görünümünde çizer (App Store görselleri)
const kScreenshot = bool.fromEnvironment('SCREENSHOT') || kScreenshotIos;
const kScreenshotIos = bool.fromEnvironment('SCREENSHOT_IOS');

/// Arayüz iOS gibi mi görünmeli? (gerçek iOS veya iOS ekran görüntüsü modu)
bool get isIosUi => kScreenshotIos || defaultTargetPlatform == TargetPlatform.iOS;
