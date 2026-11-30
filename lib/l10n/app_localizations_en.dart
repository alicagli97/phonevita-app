// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Test, clean and care for your device.';

  @override
  String get ready => 'Ready';

  @override
  String get start => 'Start';

  @override
  String get stop => 'Stop';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Got it';

  @override
  String get waitingData => 'Waiting for data…';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String get unknown => 'Unknown';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String percent(int n) {
    return '$n%';
  }

  @override
  String minutesShort(int n) {
    return '$n min';
  }

  @override
  String get toolSpeakerTitle => 'Speaker Cleaner';

  @override
  String get toolSpeakerSub => 'Eject water and dust with sound';

  @override
  String get toolPixelTitle => 'Pixel Fixer';

  @override
  String get toolPixelSub => 'Revive stuck pixels with color cycling';

  @override
  String get toolScreenTitle => 'Screen Test';

  @override
  String get toolScreenSub => 'Touch and dead pixel check';

  @override
  String get toolCameraTitle => 'Camera Test';

  @override
  String get toolCameraSub => 'Front/rear camera and lens check';

  @override
  String get toolMicTitle => 'Microphone Test';

  @override
  String get toolMicSub => 'Record, play back, see the level';

  @override
  String get toolPortTitle => 'Charging Port Cleaner';

  @override
  String get toolPortSub => 'Vibration + low-frequency sound';

  @override
  String get toolVibrationTitle => 'Vibration Test';

  @override
  String get toolVibrationSub => 'Try the vibration motor';

  @override
  String get toolSensorTitle => 'Sensor Test';

  @override
  String get toolSensorSub => 'Accelerometer, gyroscope, compass, fingerprint';

  @override
  String get toolBatteryTitle => 'Battery Status';

  @override
  String get toolBatterySub => 'Level, health, temperature';

  @override
  String get toolHardwareTitle => 'Hardware Info';

  @override
  String get toolHardwareSub => 'Processor, RAM, storage, display';

  @override
  String get toolRootTitle => 'Root Check';

  @override
  String get toolRootSub => 'Scan your device\'s security';

  @override
  String get flashWarningTitle => 'Photosensitivity warning';

  @override
  String get flashWarningBody =>
      'This tool shows rapidly flashing colors. Do not use it if you have a history of photosensitive epilepsy. Avoid looking directly at the screen while it runs.';

  @override
  String get speakerModeStandard => 'Standard · 165 Hz';

  @override
  String get speakerModeIntense => 'Intense · Sweep';

  @override
  String get speakerStart => 'Start Cleaning';

  @override
  String get speakerDone => 'Cleaning complete. Repeat 2–3 times if needed.';

  @override
  String get speakerInfo =>
      'Turn the volume all the way up and hold the phone with the speaker facing down. Low-frequency vibration helps push water and dust out of the speaker. Unplug any headphones.';

  @override
  String get pixelInfo =>
      'Stuck pixels (dots that stay one color) can sometimes be revived by fast color changes. Fully black \"dead\" pixels are usually a hardware fault and cannot be fixed by software. Use the Screen Test first to find the faulty pixel.';

  @override
  String get pixelDuration => 'Duration';

  @override
  String get pixelMethod => 'Method';

  @override
  String get pixelCycleTitle => 'Color cycle';

  @override
  String get pixelCycleSub =>
      'The whole screen cycles through red, green, blue, white and black';

  @override
  String get pixelNoiseTitle => 'Noise';

  @override
  String get pixelNoiseSub => 'Random colored blocks on every frame';

  @override
  String get pixelStart => 'Start Repair';

  @override
  String get pixelTapToStop => 'Tap the screen to stop.';

  @override
  String pixelRunning(String time) {
    return '$time · tap to stop';
  }

  @override
  String get screenTouchTitle => 'Touch Test';

  @override
  String get screenTouchSub =>
      'Drag your finger over every square. A square that does not turn green means the touchscreen is not responding in that area.';

  @override
  String get screenDeadPixelTitle => 'Dead / Stuck Pixel Test';

  @override
  String get screenDeadPixelSub =>
      'The screen fills with solid colors one by one. Look for dots of a different color. Tap to go to the next color.';

  @override
  String get screenGradientTitle => 'Color Gradient';

  @override
  String get screenGradientSub => 'Check for color banding and uneven tint.';

  @override
  String get screenInfo =>
      'Problems are easier to see with maximum brightness in a dark room.';

  @override
  String get touchDoneTitle => 'Touchscreen works';

  @override
  String get touchDoneBody => 'Every area of the screen detected your touch.';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorWhite => 'White';

  @override
  String get colorRed => 'Red';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorGray => 'Gray';

  @override
  String get cameraNotFound => 'No camera was found on this device.';

  @override
  String get cameraPermissionDenied =>
      'Camera permission was not granted. You can allow it in Settings > Apps.';

  @override
  String cameraOpenError(String error) {
    return 'Could not open the camera: $error';
  }

  @override
  String get cameraFront => 'Front camera';

  @override
  String get cameraBack => 'Rear camera';

  @override
  String get cameraExternal => 'External camera';

  @override
  String get cameraNoFlash => 'This camera has no flash.';

  @override
  String get flashTest => 'Test Flash';

  @override
  String get flashOff => 'Turn Off Flash';

  @override
  String get cameraInfo =>
      'If the image is blurry or hazy, wipe the lens with a microfiber cloth in circular motions. Paper towels and t-shirts can scratch the lens. If spots remain after cleaning, there may be moisture inside or a hardware fault.';

  @override
  String get micPermission =>
      'Microphone permission is required. You can allow it in Settings.';

  @override
  String micIdle(int seconds) {
    return 'Record a $seconds-second clip and play it back.';
  }

  @override
  String micRecording(int seconds) {
    return 'Recording… $seconds s';
  }

  @override
  String get micRecorded => 'Recording ready. Listen to check the clarity.';

  @override
  String get micPlaying => 'Playing…';

  @override
  String get micStartRecording => 'Start Recording';

  @override
  String get micRecordAgain => 'Record Again';

  @override
  String get micStopRecording => 'Stop Recording';

  @override
  String get micListen => 'Play Recording';

  @override
  String get micVerdictLow =>
      'Very little sound was detected. The microphone hole may be blocked; clean it gently with a soft brush and try again.';

  @override
  String get micVerdictMedium =>
      'The microphone works, but the level is a bit low.';

  @override
  String get micVerdictGood => 'The microphone picks up sound clearly.';

  @override
  String get micInfo =>
      'Hold the phone at normal talking distance and speak. The recording stays on your device and is never uploaded.';

  @override
  String portRunning(int seconds) {
    return 'Applying vibration… $seconds s';
  }

  @override
  String get portInfo =>
      'Hold the phone with the port facing down. Vibration helps loosen dust and water droplets. For stuck lint and dirt, turn the phone off and gently clean the port with a plastic toothpick or a dry, soft brush. Never use metal objects or liquids.';

  @override
  String get portWetInfo =>
      'If the port is wet, wait at least 30 minutes for it to dry before charging.';

  @override
  String get vibNoVibrator =>
      'No vibration motor was detected, or vibration is turned off.';

  @override
  String get vibBasicTests => 'Basic tests';

  @override
  String get vibShort => 'Short vibration';

  @override
  String get vibLong => 'Long vibration (2 s)';

  @override
  String get vibHeartbeat => 'Heartbeat pattern';

  @override
  String get vibSos => 'SOS pattern';

  @override
  String get vibSuccess => 'Success notification';

  @override
  String get vibStrength => 'Vibration strength';

  @override
  String get vibStrengthHint =>
      'Releases a vibration at the selected strength when you let go of the slider.';

  @override
  String get vibInfo =>
      'If vibration is weak, rattling or missing, first check silent mode and the vibration options in accessibility settings. If those are correct, the vibration motor may be faulty.';

  @override
  String get sensorUnavailable =>
      'This sensor is not available on this device.';

  @override
  String get compass => 'Compass';

  @override
  String get compassUnavailable =>
      'This device has no magnetic sensor (compass).';

  @override
  String get compassHint =>
      'Hold the phone flat. If it drifts, calibrate by moving the phone in a figure 8.';

  @override
  String get compassDirections => 'N,NE,E,SE,S,SW,W,NW';

  @override
  String get accelerometer => 'Accelerometer';

  @override
  String get gyroscope => 'Gyroscope';

  @override
  String get magnetometer => 'Magnetometer';

  @override
  String get total => 'Total';

  @override
  String get biometricTitle => 'Fingerprint / Face recognition';

  @override
  String get biometricTest => 'Test Biometric Sensor';

  @override
  String get biometricWaiting => 'Waiting…';

  @override
  String get biometricNone =>
      'No fingerprint or face is enrolled. Add a biometric lock in your device settings and try again.';

  @override
  String get biometricReason => 'Authenticate to test the biometric sensor';

  @override
  String biometricSuccess(String types) {
    return 'Success. The sensor works ($types).';
  }

  @override
  String get biometricFailed =>
      'Authentication was not completed. Please try again.';

  @override
  String biometricError(String error) {
    return 'Could not start the test: $error';
  }

  @override
  String get bioFingerprint => 'fingerprint';

  @override
  String get bioFace => 'face recognition';

  @override
  String get bioIris => 'iris';

  @override
  String get bioGeneric => 'biometric';

  @override
  String get sensorInfo =>
      'With the phone lying still on a table, the accelerometer total should be about 9.8 m/s² and the gyroscope values close to 0. If the values do not change when you rotate the phone, the sensor may be faulty.';

  @override
  String get batteryCharging => 'Charging';

  @override
  String get batteryFull => 'Full';

  @override
  String get batteryDischarging => 'Not charging';

  @override
  String get batteryNotCharging => 'Plugged in, not charging';

  @override
  String get batteryDetails => 'Details';

  @override
  String get batteryStatus => 'Status';

  @override
  String get batterySaver => 'Battery saver';

  @override
  String get batteryHealth => 'Battery health';

  @override
  String get healthGood => 'Good';

  @override
  String get healthOverheat => 'Overheated';

  @override
  String get healthDead => 'Dead (replace)';

  @override
  String get healthOverVoltage => 'Over voltage';

  @override
  String get healthCold => 'Too cold';

  @override
  String get healthFailure => 'Failure';

  @override
  String get powerSource => 'Power source';

  @override
  String get plugAc => 'Wall adapter';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Wireless';

  @override
  String get plugNone => 'Not plugged in';

  @override
  String get temperature => 'Temperature';

  @override
  String get voltage => 'Voltage';

  @override
  String get current => 'Current';

  @override
  String get technology => 'Technology';

  @override
  String get batteryIosInfo =>
      'iOS does not share the battery health percentage with apps. To see it: Settings > Battery > Battery Health & Charging.';

  @override
  String get tips => 'Tips';

  @override
  String tipHot(String temp) {
    return 'The battery is hot ($temp°C). Take the phone out of the sun and its case and let it cool; don\'t charge it while hot.';
  }

  @override
  String get tipLow =>
      'Battery is low. Regularly draining the battery to 0% shortens its life.';

  @override
  String get tip2080 =>
      'For a longer battery life, keep the charge between 20% and 80% when possible.';

  @override
  String get tipCharger =>
      'Use an original or certified charger; never charge the phone under a pillow.';

  @override
  String hwLoadError(String error) {
    return 'Could not read the information: $error';
  }

  @override
  String get hwEmulator => 'Emulator';

  @override
  String get hwSimulator => 'Simulator';

  @override
  String get hwSystem => 'System';

  @override
  String get hwAndroidVersion => 'Android version';

  @override
  String get hwApiLevel => 'API level';

  @override
  String get hwSecurityPatch => 'Security patch';

  @override
  String get hwKernel => 'Kernel';

  @override
  String get hwBuild => 'Build number';

  @override
  String get hwUptime => 'Uptime';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get hwProcessor => 'Processor';

  @override
  String get hwChipset => 'Chipset';

  @override
  String get hwHardwareCode => 'Hardware code';

  @override
  String get hwCores => 'Cores';

  @override
  String get hwMaxFreq => 'Max frequency';

  @override
  String get hwArch => 'Architecture';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Storage';

  @override
  String hwUsed(String amount) {
    return '$amount used';
  }

  @override
  String hwTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String get hwScreen => 'Display';

  @override
  String get hwResolution => 'Resolution';

  @override
  String get hwSizeApprox => 'Size (approx.)';

  @override
  String get hwDensity => 'Density';

  @override
  String get hwRefresh => 'Refresh rate';

  @override
  String get hwFeatures => 'Hardware features';

  @override
  String hwSensors(int count) {
    return 'Sensors ($count)';
  }

  @override
  String get hwInfo =>
      'Values are read from the device\'s operating system. Some manufacturers do not share chipset or frequency information.';

  @override
  String get hwVersion => 'Version';

  @override
  String get hwDeviceName => 'Device name';

  @override
  String get hwModelCode => 'Model code';

  @override
  String get featMobile => 'Mobile network';

  @override
  String get featFingerprint => 'Fingerprint';

  @override
  String get featFace => 'Face unlock';

  @override
  String get featFlash => 'Flash';

  @override
  String get featFrontCamera => 'Front camera';

  @override
  String get featBarometer => 'Barometer';

  @override
  String get featStepCounter => 'Step counter';

  @override
  String get featHeartRate => 'Heart rate sensor';

  @override
  String get featIr => 'Infrared (IR)';

  @override
  String get featCompass => 'Compass';

  @override
  String get rootScanning => 'Scanning device…';

  @override
  String get rootEmulatorInfo =>
      'The app is running on an emulator. Emulators often ship with test settings, so some warnings are normal.';

  @override
  String get rootChecksTitle => 'Checks performed';

  @override
  String get rootRescan => 'Scan Again';

  @override
  String rootSummary(int count, int found) {
    return 'Checks: $count · Warnings: $found';
  }

  @override
  String get checkFound => 'Found';

  @override
  String get checkClean => 'Clean';

  @override
  String get rootCleanTitle => 'No root found';

  @override
  String get rootWarnTitle => 'No root, but be careful';

  @override
  String get rootDetectedTitle => 'Root detected';

  @override
  String get verdictCleanSub => 'Your device looks original and secure.';

  @override
  String get verdictWarnSub =>
      'No clear sign of root, but some security settings have been changed.';

  @override
  String get verdictDetectedSub =>
      'This device\'s security restrictions appear to have been removed.';

  @override
  String get rootInfoAndroid =>
      'Root means full administrator access on Android. On rooted devices, banking apps, Google Wallet and some games may not work, and malware can do more damage. Root hidden with tools such as Magisk DenyList cannot always be detected.';

  @override
  String get chkSuBinaryT => 'su binary';

  @override
  String get chkSuBinaryD =>
      'Searched the system for the privilege escalation (su) binary.';

  @override
  String get chkWhichSuT => 'su command';

  @override
  String get chkWhichSuD => 'Tried whether the \"su\" command can be run.';

  @override
  String get chkTracesT => 'Magisk / KernelSU traces';

  @override
  String get chkTracesD => 'Searched for folders left by root tools.';

  @override
  String get chkAppsT => 'Root manager app';

  @override
  String get chkAppsD =>
      'Searched for apps such as Magisk, KernelSU and SuperSU.';

  @override
  String get chkTestKeysT => 'Test-signed system';

  @override
  String get chkTestKeysD => 'Is the system signed with unofficial keys?';

  @override
  String get chkPropsT => 'Unsafe system settings';

  @override
  String get chkPropsD => 'Debuggable and secure system settings.';

  @override
  String get chkSystemRwT => 'Writable system partition';

  @override
  String get chkSystemRwD => 'Is the system partition mounted as writable?';

  @override
  String get chkBootloaderT => 'Bootloader lock';

  @override
  String get chkBootloaderD =>
      'Is the bootloader unlocked? (Required for rooting.)';
}
