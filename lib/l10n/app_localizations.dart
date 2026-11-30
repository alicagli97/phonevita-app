import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'PhoneVita'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Test, clean and care for your device.'**
  String get appTagline;

  /// No description provided for @ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ready;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @waitingData.
  ///
  /// In en, this message translates to:
  /// **'Waiting for data…'**
  String get waitingData;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @secondsShort.
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String secondsShort(int n);

  /// No description provided for @percent.
  ///
  /// In en, this message translates to:
  /// **'{n}%'**
  String percent(int n);

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String minutesShort(int n);

  /// No description provided for @toolSpeakerTitle.
  ///
  /// In en, this message translates to:
  /// **'Speaker Cleaner'**
  String get toolSpeakerTitle;

  /// No description provided for @toolSpeakerSub.
  ///
  /// In en, this message translates to:
  /// **'Eject water and dust with sound'**
  String get toolSpeakerSub;

  /// No description provided for @toolPixelTitle.
  ///
  /// In en, this message translates to:
  /// **'Pixel Fixer'**
  String get toolPixelTitle;

  /// No description provided for @toolPixelSub.
  ///
  /// In en, this message translates to:
  /// **'Revive stuck pixels with color cycling'**
  String get toolPixelSub;

  /// No description provided for @toolScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Screen Test'**
  String get toolScreenTitle;

  /// No description provided for @toolScreenSub.
  ///
  /// In en, this message translates to:
  /// **'Touch and dead pixel check'**
  String get toolScreenSub;

  /// No description provided for @toolCameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera Test'**
  String get toolCameraTitle;

  /// No description provided for @toolCameraSub.
  ///
  /// In en, this message translates to:
  /// **'Front/rear camera and lens check'**
  String get toolCameraSub;

  /// No description provided for @toolMicTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone Test'**
  String get toolMicTitle;

  /// No description provided for @toolMicSub.
  ///
  /// In en, this message translates to:
  /// **'Record, play back, see the level'**
  String get toolMicSub;

  /// No description provided for @toolPortTitle.
  ///
  /// In en, this message translates to:
  /// **'Charging Port Cleaner'**
  String get toolPortTitle;

  /// No description provided for @toolPortSub.
  ///
  /// In en, this message translates to:
  /// **'Vibration + low-frequency sound'**
  String get toolPortSub;

  /// No description provided for @toolVibrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Vibration Test'**
  String get toolVibrationTitle;

  /// No description provided for @toolVibrationSub.
  ///
  /// In en, this message translates to:
  /// **'Try the vibration motor'**
  String get toolVibrationSub;

  /// No description provided for @toolSensorTitle.
  ///
  /// In en, this message translates to:
  /// **'Sensor Test'**
  String get toolSensorTitle;

  /// No description provided for @toolSensorSub.
  ///
  /// In en, this message translates to:
  /// **'Accelerometer, gyroscope, compass, fingerprint'**
  String get toolSensorSub;

  /// No description provided for @toolBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery Status'**
  String get toolBatteryTitle;

  /// No description provided for @toolBatterySub.
  ///
  /// In en, this message translates to:
  /// **'Level, health, temperature'**
  String get toolBatterySub;

  /// No description provided for @toolHardwareTitle.
  ///
  /// In en, this message translates to:
  /// **'Hardware Info'**
  String get toolHardwareTitle;

  /// No description provided for @toolHardwareSub.
  ///
  /// In en, this message translates to:
  /// **'Processor, RAM, storage, display'**
  String get toolHardwareSub;

  /// No description provided for @toolRootTitle.
  ///
  /// In en, this message translates to:
  /// **'Root Check'**
  String get toolRootTitle;

  /// No description provided for @toolRootSub.
  ///
  /// In en, this message translates to:
  /// **'Scan your device\'s security'**
  String get toolRootSub;

  /// No description provided for @flashWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Photosensitivity warning'**
  String get flashWarningTitle;

  /// No description provided for @flashWarningBody.
  ///
  /// In en, this message translates to:
  /// **'This tool shows rapidly flashing colors. Do not use it if you have a history of photosensitive epilepsy. Avoid looking directly at the screen while it runs.'**
  String get flashWarningBody;

  /// No description provided for @speakerModeStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard · 165 Hz'**
  String get speakerModeStandard;

  /// No description provided for @speakerModeIntense.
  ///
  /// In en, this message translates to:
  /// **'Intense · Sweep'**
  String get speakerModeIntense;

  /// No description provided for @speakerStart.
  ///
  /// In en, this message translates to:
  /// **'Start Cleaning'**
  String get speakerStart;

  /// No description provided for @speakerDone.
  ///
  /// In en, this message translates to:
  /// **'Cleaning complete. Repeat 2–3 times if needed.'**
  String get speakerDone;

  /// No description provided for @speakerInfo.
  ///
  /// In en, this message translates to:
  /// **'Turn the volume all the way up and hold the phone with the speaker facing down. Low-frequency vibration helps push water and dust out of the speaker. Unplug any headphones.'**
  String get speakerInfo;

  /// No description provided for @pixelInfo.
  ///
  /// In en, this message translates to:
  /// **'Stuck pixels (dots that stay one color) can sometimes be revived by fast color changes. Fully black \"dead\" pixels are usually a hardware fault and cannot be fixed by software. Use the Screen Test first to find the faulty pixel.'**
  String get pixelInfo;

  /// No description provided for @pixelDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get pixelDuration;

  /// No description provided for @pixelMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get pixelMethod;

  /// No description provided for @pixelCycleTitle.
  ///
  /// In en, this message translates to:
  /// **'Color cycle'**
  String get pixelCycleTitle;

  /// No description provided for @pixelCycleSub.
  ///
  /// In en, this message translates to:
  /// **'The whole screen cycles through red, green, blue, white and black'**
  String get pixelCycleSub;

  /// No description provided for @pixelNoiseTitle.
  ///
  /// In en, this message translates to:
  /// **'Noise'**
  String get pixelNoiseTitle;

  /// No description provided for @pixelNoiseSub.
  ///
  /// In en, this message translates to:
  /// **'Random colored blocks on every frame'**
  String get pixelNoiseSub;

  /// No description provided for @pixelStart.
  ///
  /// In en, this message translates to:
  /// **'Start Repair'**
  String get pixelStart;

  /// No description provided for @pixelTapToStop.
  ///
  /// In en, this message translates to:
  /// **'Tap the screen to stop.'**
  String get pixelTapToStop;

  /// No description provided for @pixelRunning.
  ///
  /// In en, this message translates to:
  /// **'{time} · tap to stop'**
  String pixelRunning(String time);

  /// No description provided for @screenTouchTitle.
  ///
  /// In en, this message translates to:
  /// **'Touch Test'**
  String get screenTouchTitle;

  /// No description provided for @screenTouchSub.
  ///
  /// In en, this message translates to:
  /// **'Drag your finger over every square. A square that does not turn green means the touchscreen is not responding in that area.'**
  String get screenTouchSub;

  /// No description provided for @screenDeadPixelTitle.
  ///
  /// In en, this message translates to:
  /// **'Dead / Stuck Pixel Test'**
  String get screenDeadPixelTitle;

  /// No description provided for @screenDeadPixelSub.
  ///
  /// In en, this message translates to:
  /// **'The screen fills with solid colors one by one. Look for dots of a different color. Tap to go to the next color.'**
  String get screenDeadPixelSub;

  /// No description provided for @screenGradientTitle.
  ///
  /// In en, this message translates to:
  /// **'Color Gradient'**
  String get screenGradientTitle;

  /// No description provided for @screenGradientSub.
  ///
  /// In en, this message translates to:
  /// **'Check for color banding and uneven tint.'**
  String get screenGradientSub;

  /// No description provided for @screenInfo.
  ///
  /// In en, this message translates to:
  /// **'Problems are easier to see with maximum brightness in a dark room.'**
  String get screenInfo;

  /// No description provided for @touchDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Touchscreen works'**
  String get touchDoneTitle;

  /// No description provided for @touchDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Every area of the screen detected your touch.'**
  String get touchDoneBody;

  /// No description provided for @colorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get colorBlack;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorGray.
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get colorGray;

  /// No description provided for @cameraNotFound.
  ///
  /// In en, this message translates to:
  /// **'No camera was found on this device.'**
  String get cameraNotFound;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission was not granted. You can allow it in Settings > Apps.'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the camera: {error}'**
  String cameraOpenError(String error);

  /// No description provided for @cameraFront.
  ///
  /// In en, this message translates to:
  /// **'Front camera'**
  String get cameraFront;

  /// No description provided for @cameraBack.
  ///
  /// In en, this message translates to:
  /// **'Rear camera'**
  String get cameraBack;

  /// No description provided for @cameraExternal.
  ///
  /// In en, this message translates to:
  /// **'External camera'**
  String get cameraExternal;

  /// No description provided for @cameraNoFlash.
  ///
  /// In en, this message translates to:
  /// **'This camera has no flash.'**
  String get cameraNoFlash;

  /// No description provided for @flashTest.
  ///
  /// In en, this message translates to:
  /// **'Test Flash'**
  String get flashTest;

  /// No description provided for @flashOff.
  ///
  /// In en, this message translates to:
  /// **'Turn Off Flash'**
  String get flashOff;

  /// No description provided for @cameraInfo.
  ///
  /// In en, this message translates to:
  /// **'If the image is blurry or hazy, wipe the lens with a microfiber cloth in circular motions. Paper towels and t-shirts can scratch the lens. If spots remain after cleaning, there may be moisture inside or a hardware fault.'**
  String get cameraInfo;

  /// No description provided for @micPermission.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required. You can allow it in Settings.'**
  String get micPermission;

  /// No description provided for @micIdle.
  ///
  /// In en, this message translates to:
  /// **'Record a {seconds}-second clip and play it back.'**
  String micIdle(int seconds);

  /// No description provided for @micRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording… {seconds} s'**
  String micRecording(int seconds);

  /// No description provided for @micRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recording ready. Listen to check the clarity.'**
  String get micRecorded;

  /// No description provided for @micPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing…'**
  String get micPlaying;

  /// No description provided for @micStartRecording.
  ///
  /// In en, this message translates to:
  /// **'Start Recording'**
  String get micStartRecording;

  /// No description provided for @micRecordAgain.
  ///
  /// In en, this message translates to:
  /// **'Record Again'**
  String get micRecordAgain;

  /// No description provided for @micStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop Recording'**
  String get micStopRecording;

  /// No description provided for @micListen.
  ///
  /// In en, this message translates to:
  /// **'Play Recording'**
  String get micListen;

  /// No description provided for @micVerdictLow.
  ///
  /// In en, this message translates to:
  /// **'Very little sound was detected. The microphone hole may be blocked; clean it gently with a soft brush and try again.'**
  String get micVerdictLow;

  /// No description provided for @micVerdictMedium.
  ///
  /// In en, this message translates to:
  /// **'The microphone works, but the level is a bit low.'**
  String get micVerdictMedium;

  /// No description provided for @micVerdictGood.
  ///
  /// In en, this message translates to:
  /// **'The microphone picks up sound clearly.'**
  String get micVerdictGood;

  /// No description provided for @micInfo.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone at normal talking distance and speak. The recording stays on your device and is never uploaded.'**
  String get micInfo;

  /// No description provided for @portRunning.
  ///
  /// In en, this message translates to:
  /// **'Applying vibration… {seconds} s'**
  String portRunning(int seconds);

  /// No description provided for @portInfo.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone with the port facing down. Vibration helps loosen dust and water droplets. For stuck lint and dirt, turn the phone off and gently clean the port with a plastic toothpick or a dry, soft brush. Never use metal objects or liquids.'**
  String get portInfo;

  /// No description provided for @portWetInfo.
  ///
  /// In en, this message translates to:
  /// **'If the port is wet, wait at least 30 minutes for it to dry before charging.'**
  String get portWetInfo;

  /// No description provided for @vibNoVibrator.
  ///
  /// In en, this message translates to:
  /// **'No vibration motor was detected, or vibration is turned off.'**
  String get vibNoVibrator;

  /// No description provided for @vibBasicTests.
  ///
  /// In en, this message translates to:
  /// **'Basic tests'**
  String get vibBasicTests;

  /// No description provided for @vibShort.
  ///
  /// In en, this message translates to:
  /// **'Short vibration'**
  String get vibShort;

  /// No description provided for @vibLong.
  ///
  /// In en, this message translates to:
  /// **'Long vibration (2 s)'**
  String get vibLong;

  /// No description provided for @vibHeartbeat.
  ///
  /// In en, this message translates to:
  /// **'Heartbeat pattern'**
  String get vibHeartbeat;

  /// No description provided for @vibSos.
  ///
  /// In en, this message translates to:
  /// **'SOS pattern'**
  String get vibSos;

  /// No description provided for @vibSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success notification'**
  String get vibSuccess;

  /// No description provided for @vibStrength.
  ///
  /// In en, this message translates to:
  /// **'Vibration strength'**
  String get vibStrength;

  /// No description provided for @vibStrengthHint.
  ///
  /// In en, this message translates to:
  /// **'Releases a vibration at the selected strength when you let go of the slider.'**
  String get vibStrengthHint;

  /// No description provided for @vibInfo.
  ///
  /// In en, this message translates to:
  /// **'If vibration is weak, rattling or missing, first check silent mode and the vibration options in accessibility settings. If those are correct, the vibration motor may be faulty.'**
  String get vibInfo;

  /// No description provided for @sensorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This sensor is not available on this device.'**
  String get sensorUnavailable;

  /// No description provided for @compass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get compass;

  /// No description provided for @compassUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device has no magnetic sensor (compass).'**
  String get compassUnavailable;

  /// No description provided for @compassHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone flat. If it drifts, calibrate by moving the phone in a figure 8.'**
  String get compassHint;

  /// No description provided for @compassDirections.
  ///
  /// In en, this message translates to:
  /// **'N,NE,E,SE,S,SW,W,NW'**
  String get compassDirections;

  /// No description provided for @accelerometer.
  ///
  /// In en, this message translates to:
  /// **'Accelerometer'**
  String get accelerometer;

  /// No description provided for @gyroscope.
  ///
  /// In en, this message translates to:
  /// **'Gyroscope'**
  String get gyroscope;

  /// No description provided for @magnetometer.
  ///
  /// In en, this message translates to:
  /// **'Magnetometer'**
  String get magnetometer;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @biometricTitle.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint / Face recognition'**
  String get biometricTitle;

  /// No description provided for @biometricTest.
  ///
  /// In en, this message translates to:
  /// **'Test Biometric Sensor'**
  String get biometricTest;

  /// No description provided for @biometricWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting…'**
  String get biometricWaiting;

  /// No description provided for @biometricNone.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint or face is enrolled. Add a biometric lock in your device settings and try again.'**
  String get biometricNone;

  /// No description provided for @biometricReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to test the biometric sensor'**
  String get biometricReason;

  /// No description provided for @biometricSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success. The sensor works ({types}).'**
  String biometricSuccess(String types);

  /// No description provided for @biometricFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication was not completed. Please try again.'**
  String get biometricFailed;

  /// No description provided for @biometricError.
  ///
  /// In en, this message translates to:
  /// **'Could not start the test: {error}'**
  String biometricError(String error);

  /// No description provided for @bioFingerprint.
  ///
  /// In en, this message translates to:
  /// **'fingerprint'**
  String get bioFingerprint;

  /// No description provided for @bioFace.
  ///
  /// In en, this message translates to:
  /// **'face recognition'**
  String get bioFace;

  /// No description provided for @bioIris.
  ///
  /// In en, this message translates to:
  /// **'iris'**
  String get bioIris;

  /// No description provided for @bioGeneric.
  ///
  /// In en, this message translates to:
  /// **'biometric'**
  String get bioGeneric;

  /// No description provided for @sensorInfo.
  ///
  /// In en, this message translates to:
  /// **'With the phone lying still on a table, the accelerometer total should be about 9.8 m/s² and the gyroscope values close to 0. If the values do not change when you rotate the phone, the sensor may be faulty.'**
  String get sensorInfo;

  /// No description provided for @batteryCharging.
  ///
  /// In en, this message translates to:
  /// **'Charging'**
  String get batteryCharging;

  /// No description provided for @batteryFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get batteryFull;

  /// No description provided for @batteryDischarging.
  ///
  /// In en, this message translates to:
  /// **'Not charging'**
  String get batteryDischarging;

  /// No description provided for @batteryNotCharging.
  ///
  /// In en, this message translates to:
  /// **'Plugged in, not charging'**
  String get batteryNotCharging;

  /// No description provided for @batteryDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get batteryDetails;

  /// No description provided for @batteryStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get batteryStatus;

  /// No description provided for @batterySaver.
  ///
  /// In en, this message translates to:
  /// **'Battery saver'**
  String get batterySaver;

  /// No description provided for @batteryHealth.
  ///
  /// In en, this message translates to:
  /// **'Battery health'**
  String get batteryHealth;

  /// No description provided for @healthGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get healthGood;

  /// No description provided for @healthOverheat.
  ///
  /// In en, this message translates to:
  /// **'Overheated'**
  String get healthOverheat;

  /// No description provided for @healthDead.
  ///
  /// In en, this message translates to:
  /// **'Dead (replace)'**
  String get healthDead;

  /// No description provided for @healthOverVoltage.
  ///
  /// In en, this message translates to:
  /// **'Over voltage'**
  String get healthOverVoltage;

  /// No description provided for @healthCold.
  ///
  /// In en, this message translates to:
  /// **'Too cold'**
  String get healthCold;

  /// No description provided for @healthFailure.
  ///
  /// In en, this message translates to:
  /// **'Failure'**
  String get healthFailure;

  /// No description provided for @powerSource.
  ///
  /// In en, this message translates to:
  /// **'Power source'**
  String get powerSource;

  /// No description provided for @plugAc.
  ///
  /// In en, this message translates to:
  /// **'Wall adapter'**
  String get plugAc;

  /// No description provided for @plugUsb.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get plugUsb;

  /// No description provided for @plugWireless.
  ///
  /// In en, this message translates to:
  /// **'Wireless'**
  String get plugWireless;

  /// No description provided for @plugNone.
  ///
  /// In en, this message translates to:
  /// **'Not plugged in'**
  String get plugNone;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @voltage.
  ///
  /// In en, this message translates to:
  /// **'Voltage'**
  String get voltage;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @technology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get technology;

  /// No description provided for @batteryIosInfo.
  ///
  /// In en, this message translates to:
  /// **'iOS does not share the battery health percentage with apps. To see it: Settings > Battery > Battery Health & Charging.'**
  String get batteryIosInfo;

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @tipHot.
  ///
  /// In en, this message translates to:
  /// **'The battery is hot ({temp}°C). Take the phone out of the sun and its case and let it cool; don\'t charge it while hot.'**
  String tipHot(String temp);

  /// No description provided for @tipLow.
  ///
  /// In en, this message translates to:
  /// **'Battery is low. Regularly draining the battery to 0% shortens its life.'**
  String get tipLow;

  /// No description provided for @tip2080.
  ///
  /// In en, this message translates to:
  /// **'For a longer battery life, keep the charge between 20% and 80% when possible.'**
  String get tip2080;

  /// No description provided for @tipCharger.
  ///
  /// In en, this message translates to:
  /// **'Use an original or certified charger; never charge the phone under a pillow.'**
  String get tipCharger;

  /// No description provided for @hwLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read the information: {error}'**
  String hwLoadError(String error);

  /// No description provided for @hwEmulator.
  ///
  /// In en, this message translates to:
  /// **'Emulator'**
  String get hwEmulator;

  /// No description provided for @hwSimulator.
  ///
  /// In en, this message translates to:
  /// **'Simulator'**
  String get hwSimulator;

  /// No description provided for @hwSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get hwSystem;

  /// No description provided for @hwAndroidVersion.
  ///
  /// In en, this message translates to:
  /// **'Android version'**
  String get hwAndroidVersion;

  /// No description provided for @hwApiLevel.
  ///
  /// In en, this message translates to:
  /// **'API level'**
  String get hwApiLevel;

  /// No description provided for @hwSecurityPatch.
  ///
  /// In en, this message translates to:
  /// **'Security patch'**
  String get hwSecurityPatch;

  /// No description provided for @hwKernel.
  ///
  /// In en, this message translates to:
  /// **'Kernel'**
  String get hwKernel;

  /// No description provided for @hwBuild.
  ///
  /// In en, this message translates to:
  /// **'Build number'**
  String get hwBuild;

  /// No description provided for @hwUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get hwUptime;

  /// No description provided for @uptimeDaysHours.
  ///
  /// In en, this message translates to:
  /// **'{days} d {hours} h'**
  String uptimeDaysHours(int days, int hours);

  /// No description provided for @uptimeHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String uptimeHoursMinutes(int hours, int minutes);

  /// No description provided for @hwProcessor.
  ///
  /// In en, this message translates to:
  /// **'Processor'**
  String get hwProcessor;

  /// No description provided for @hwChipset.
  ///
  /// In en, this message translates to:
  /// **'Chipset'**
  String get hwChipset;

  /// No description provided for @hwHardwareCode.
  ///
  /// In en, this message translates to:
  /// **'Hardware code'**
  String get hwHardwareCode;

  /// No description provided for @hwCores.
  ///
  /// In en, this message translates to:
  /// **'Cores'**
  String get hwCores;

  /// No description provided for @hwMaxFreq.
  ///
  /// In en, this message translates to:
  /// **'Max frequency'**
  String get hwMaxFreq;

  /// No description provided for @hwArch.
  ///
  /// In en, this message translates to:
  /// **'Architecture'**
  String get hwArch;

  /// No description provided for @hwRam.
  ///
  /// In en, this message translates to:
  /// **'RAM'**
  String get hwRam;

  /// No description provided for @hwStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get hwStorage;

  /// No description provided for @hwUsed.
  ///
  /// In en, this message translates to:
  /// **'{amount} used'**
  String hwUsed(String amount);

  /// No description provided for @hwTotal.
  ///
  /// In en, this message translates to:
  /// **'Total {amount}'**
  String hwTotal(String amount);

  /// No description provided for @hwScreen.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get hwScreen;

  /// No description provided for @hwResolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get hwResolution;

  /// No description provided for @hwSizeApprox.
  ///
  /// In en, this message translates to:
  /// **'Size (approx.)'**
  String get hwSizeApprox;

  /// No description provided for @hwDensity.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get hwDensity;

  /// No description provided for @hwRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh rate'**
  String get hwRefresh;

  /// No description provided for @hwFeatures.
  ///
  /// In en, this message translates to:
  /// **'Hardware features'**
  String get hwFeatures;

  /// No description provided for @hwSensors.
  ///
  /// In en, this message translates to:
  /// **'Sensors ({count})'**
  String hwSensors(int count);

  /// No description provided for @hwInfo.
  ///
  /// In en, this message translates to:
  /// **'Values are read from the device\'s operating system. Some manufacturers do not share chipset or frequency information.'**
  String get hwInfo;

  /// No description provided for @hwVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get hwVersion;

  /// No description provided for @hwDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get hwDeviceName;

  /// No description provided for @hwModelCode.
  ///
  /// In en, this message translates to:
  /// **'Model code'**
  String get hwModelCode;

  /// No description provided for @featMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile network'**
  String get featMobile;

  /// No description provided for @featFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get featFingerprint;

  /// No description provided for @featFace.
  ///
  /// In en, this message translates to:
  /// **'Face unlock'**
  String get featFace;

  /// No description provided for @featFlash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get featFlash;

  /// No description provided for @featFrontCamera.
  ///
  /// In en, this message translates to:
  /// **'Front camera'**
  String get featFrontCamera;

  /// No description provided for @featBarometer.
  ///
  /// In en, this message translates to:
  /// **'Barometer'**
  String get featBarometer;

  /// No description provided for @featStepCounter.
  ///
  /// In en, this message translates to:
  /// **'Step counter'**
  String get featStepCounter;

  /// No description provided for @featHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart rate sensor'**
  String get featHeartRate;

  /// No description provided for @featIr.
  ///
  /// In en, this message translates to:
  /// **'Infrared (IR)'**
  String get featIr;

  /// No description provided for @featCompass.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get featCompass;

  /// No description provided for @rootScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning device…'**
  String get rootScanning;

  /// No description provided for @rootEmulatorInfo.
  ///
  /// In en, this message translates to:
  /// **'The app is running on an emulator. Emulators often ship with test settings, so some warnings are normal.'**
  String get rootEmulatorInfo;

  /// No description provided for @rootChecksTitle.
  ///
  /// In en, this message translates to:
  /// **'Checks performed'**
  String get rootChecksTitle;

  /// No description provided for @rootRescan.
  ///
  /// In en, this message translates to:
  /// **'Scan Again'**
  String get rootRescan;

  /// No description provided for @rootSummary.
  ///
  /// In en, this message translates to:
  /// **'Checks: {count} · Warnings: {found}'**
  String rootSummary(int count, int found);

  /// No description provided for @checkFound.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get checkFound;

  /// No description provided for @checkClean.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get checkClean;

  /// No description provided for @rootCleanTitle.
  ///
  /// In en, this message translates to:
  /// **'No root found'**
  String get rootCleanTitle;

  /// No description provided for @rootWarnTitle.
  ///
  /// In en, this message translates to:
  /// **'No root, but be careful'**
  String get rootWarnTitle;

  /// No description provided for @rootDetectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Root detected'**
  String get rootDetectedTitle;

  /// No description provided for @verdictCleanSub.
  ///
  /// In en, this message translates to:
  /// **'Your device looks original and secure.'**
  String get verdictCleanSub;

  /// No description provided for @verdictWarnSub.
  ///
  /// In en, this message translates to:
  /// **'No clear sign of root, but some security settings have been changed.'**
  String get verdictWarnSub;

  /// No description provided for @verdictDetectedSub.
  ///
  /// In en, this message translates to:
  /// **'This device\'s security restrictions appear to have been removed.'**
  String get verdictDetectedSub;

  /// No description provided for @rootInfoAndroid.
  ///
  /// In en, this message translates to:
  /// **'Root means full administrator access on Android. On rooted devices, banking apps, Google Wallet and some games may not work, and malware can do more damage. Root hidden with tools such as Magisk DenyList cannot always be detected.'**
  String get rootInfoAndroid;

  /// No description provided for @chkSuBinaryT.
  ///
  /// In en, this message translates to:
  /// **'su binary'**
  String get chkSuBinaryT;

  /// No description provided for @chkSuBinaryD.
  ///
  /// In en, this message translates to:
  /// **'Searched the system for the privilege escalation (su) binary.'**
  String get chkSuBinaryD;

  /// No description provided for @chkWhichSuT.
  ///
  /// In en, this message translates to:
  /// **'su command'**
  String get chkWhichSuT;

  /// No description provided for @chkWhichSuD.
  ///
  /// In en, this message translates to:
  /// **'Tried whether the \"su\" command can be run.'**
  String get chkWhichSuD;

  /// No description provided for @chkTracesT.
  ///
  /// In en, this message translates to:
  /// **'Magisk / KernelSU traces'**
  String get chkTracesT;

  /// No description provided for @chkTracesD.
  ///
  /// In en, this message translates to:
  /// **'Searched for folders left by root tools.'**
  String get chkTracesD;

  /// No description provided for @chkAppsT.
  ///
  /// In en, this message translates to:
  /// **'Root manager app'**
  String get chkAppsT;

  /// No description provided for @chkAppsD.
  ///
  /// In en, this message translates to:
  /// **'Searched for apps such as Magisk, KernelSU and SuperSU.'**
  String get chkAppsD;

  /// No description provided for @chkTestKeysT.
  ///
  /// In en, this message translates to:
  /// **'Test-signed system'**
  String get chkTestKeysT;

  /// No description provided for @chkTestKeysD.
  ///
  /// In en, this message translates to:
  /// **'Is the system signed with unofficial keys?'**
  String get chkTestKeysD;

  /// No description provided for @chkPropsT.
  ///
  /// In en, this message translates to:
  /// **'Unsafe system settings'**
  String get chkPropsT;

  /// No description provided for @chkPropsD.
  ///
  /// In en, this message translates to:
  /// **'Debuggable and secure system settings.'**
  String get chkPropsD;

  /// No description provided for @chkSystemRwT.
  ///
  /// In en, this message translates to:
  /// **'Writable system partition'**
  String get chkSystemRwT;

  /// No description provided for @chkSystemRwD.
  ///
  /// In en, this message translates to:
  /// **'Is the system partition mounted as writable?'**
  String get chkSystemRwD;

  /// No description provided for @chkBootloaderT.
  ///
  /// In en, this message translates to:
  /// **'Bootloader lock'**
  String get chkBootloaderT;

  /// No description provided for @chkBootloaderD.
  ///
  /// In en, this message translates to:
  /// **'Is the bootloader unlocked? (Required for rooting.)'**
  String get chkBootloaderD;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'pt',
    'ru',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
