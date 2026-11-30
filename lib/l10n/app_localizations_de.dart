// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Teste, reinige und pflege dein Gerät.';

  @override
  String get ready => 'Bereit';

  @override
  String get start => 'Starten';

  @override
  String get stop => 'Stopp';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Verstanden';

  @override
  String get waitingData => 'Warte auf Daten…';

  @override
  String get on => 'An';

  @override
  String get off => 'Aus';

  @override
  String get unknown => 'Unbekannt';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String percent(int n) {
    return '$n %';
  }

  @override
  String minutesShort(int n) {
    return '$n Min.';
  }

  @override
  String get toolSpeakerTitle => 'Lautsprecher-Reiniger';

  @override
  String get toolSpeakerSub => 'Wasser und Staub per Schall entfernen';

  @override
  String get toolPixelTitle => 'Pixel-Reparatur';

  @override
  String get toolPixelSub => 'Hängende Pixel mit Farbwechsel beleben';

  @override
  String get toolScreenTitle => 'Display-Test';

  @override
  String get toolScreenSub => 'Touch- und Pixelfehler-Prüfung';

  @override
  String get toolCameraTitle => 'Kamera-Test';

  @override
  String get toolCameraSub => 'Front-/Rückkamera und Linse prüfen';

  @override
  String get toolMicTitle => 'Mikrofon-Test';

  @override
  String get toolMicSub => 'Aufnehmen, abspielen, Pegel sehen';

  @override
  String get toolPortTitle => 'Ladebuchsen-Reiniger';

  @override
  String get toolPortSub => 'Vibration + tiefer Ton';

  @override
  String get toolVibrationTitle => 'Vibrations-Test';

  @override
  String get toolVibrationSub => 'Den Vibrationsmotor testen';

  @override
  String get toolSensorTitle => 'Sensor-Test';

  @override
  String get toolSensorSub =>
      'Beschleunigung, Gyroskop, Kompass, Fingerabdruck';

  @override
  String get toolBatteryTitle => 'Akkustatus';

  @override
  String get toolBatterySub => 'Ladestand, Zustand, Temperatur';

  @override
  String get toolHardwareTitle => 'Hardware-Info';

  @override
  String get toolHardwareSub => 'Prozessor, RAM, Speicher, Display';

  @override
  String get toolRootTitle => 'Root-Prüfung';

  @override
  String get toolRootSub => 'Gerätesicherheit prüfen';

  @override
  String get flashWarningTitle => 'Warnung zur Lichtempfindlichkeit';

  @override
  String get flashWarningBody =>
      'Dieses Tool zeigt schnell blinkende Farben. Nicht verwenden, wenn du an lichtempfindlicher Epilepsie leidest. Schau während des Laufs nicht direkt auf den Bildschirm.';

  @override
  String get speakerModeStandard => 'Standard · 165 Hz';

  @override
  String get speakerModeIntense => 'Intensiv · Sweep';

  @override
  String get speakerStart => 'Reinigung starten';

  @override
  String get speakerDone =>
      'Reinigung abgeschlossen. Bei Bedarf 2–3 Mal wiederholen.';

  @override
  String get speakerInfo =>
      'Stelle die Lautstärke ganz hoch und halte das Telefon mit dem Lautsprecher nach unten. Tieffrequente Vibration hilft, Wasser und Staub aus dem Lautsprecher zu drücken. Kopfhörer abstecken.';

  @override
  String get pixelInfo =>
      'Hängende Pixel (Punkte, die immer eine Farbe zeigen) lassen sich manchmal durch schnelle Farbwechsel wiederbeleben. Komplett schwarze „tote“ Pixel sind meist ein Hardwaredefekt und lassen sich per Software nicht beheben. Finde den fehlerhaften Pixel zuerst mit dem Display-Test.';

  @override
  String get pixelDuration => 'Dauer';

  @override
  String get pixelMethod => 'Methode';

  @override
  String get pixelCycleTitle => 'Farbwechsel';

  @override
  String get pixelCycleSub =>
      'Der ganze Bildschirm wechselt zwischen Rot, Grün, Blau, Weiß und Schwarz';

  @override
  String get pixelNoiseTitle => 'Rauschen';

  @override
  String get pixelNoiseSub => 'Zufällige farbige Blöcke in jedem Bild';

  @override
  String get pixelStart => 'Reparatur starten';

  @override
  String get pixelTapToStop => 'Zum Beenden auf den Bildschirm tippen.';

  @override
  String pixelRunning(String time) {
    return '$time · zum Beenden tippen';
  }

  @override
  String get screenTouchTitle => 'Touch-Test';

  @override
  String get screenTouchSub =>
      'Fahre mit dem Finger über jedes Feld. Ein Feld, das nicht grün wird, bedeutet, dass der Touchscreen dort nicht reagiert.';

  @override
  String get screenDeadPixelTitle => 'Test auf tote / hängende Pixel';

  @override
  String get screenDeadPixelSub =>
      'Der Bildschirm wird nacheinander einfarbig gefüllt. Suche nach Punkten in einer anderen Farbe. Tippe für die nächste Farbe.';

  @override
  String get screenGradientTitle => 'Farbverlauf';

  @override
  String get screenGradientSub =>
      'Auf Farbstreifen und ungleichmäßige Tönung prüfen.';

  @override
  String get screenInfo =>
      'Fehler sind bei maximaler Helligkeit in einem dunklen Raum leichter zu erkennen.';

  @override
  String get touchDoneTitle => 'Touchscreen funktioniert';

  @override
  String get touchDoneBody =>
      'Alle Bereiche des Bildschirms haben deine Berührung erkannt.';

  @override
  String get colorBlack => 'Schwarz';

  @override
  String get colorWhite => 'Weiß';

  @override
  String get colorRed => 'Rot';

  @override
  String get colorGreen => 'Grün';

  @override
  String get colorBlue => 'Blau';

  @override
  String get colorGray => 'Grau';

  @override
  String get cameraNotFound => 'Auf diesem Gerät wurde keine Kamera gefunden.';

  @override
  String get cameraPermissionDenied =>
      'Die Kameraberechtigung wurde nicht erteilt. Du kannst sie unter Einstellungen > Apps erlauben.';

  @override
  String cameraOpenError(String error) {
    return 'Kamera konnte nicht geöffnet werden: $error';
  }

  @override
  String get cameraFront => 'Frontkamera';

  @override
  String get cameraBack => 'Rückkamera';

  @override
  String get cameraExternal => 'Externe Kamera';

  @override
  String get cameraNoFlash => 'Diese Kamera hat keinen Blitz.';

  @override
  String get flashTest => 'Blitz testen';

  @override
  String get flashOff => 'Blitz ausschalten';

  @override
  String get cameraInfo =>
      'Ist das Bild unscharf oder trüb, wische die Linse mit einem Mikrofasertuch in kreisenden Bewegungen ab. Papiertücher und T-Shirts können die Linse zerkratzen. Bleiben Flecken nach der Reinigung, kann Feuchtigkeit im Inneren oder ein Defekt vorliegen.';

  @override
  String get micPermission =>
      'Mikrofonberechtigung erforderlich. Du kannst sie in den Einstellungen erlauben.';

  @override
  String micIdle(int seconds) {
    return 'Nimm einen $seconds-Sekunden-Clip auf und spiele ihn ab.';
  }

  @override
  String micRecording(int seconds) {
    return 'Aufnahme… $seconds s';
  }

  @override
  String get micRecorded =>
      'Aufnahme fertig. Hör sie an, um die Klarheit zu prüfen.';

  @override
  String get micPlaying => 'Wiedergabe…';

  @override
  String get micStartRecording => 'Aufnahme starten';

  @override
  String get micRecordAgain => 'Erneut aufnehmen';

  @override
  String get micStopRecording => 'Aufnahme stoppen';

  @override
  String get micListen => 'Aufnahme abspielen';

  @override
  String get micVerdictLow =>
      'Es wurde kaum Ton erkannt. Die Mikrofonöffnung könnte verstopft sein; reinige sie vorsichtig mit einer weichen Bürste und versuche es erneut.';

  @override
  String get micVerdictMedium =>
      'Das Mikrofon funktioniert, aber der Pegel ist etwas niedrig.';

  @override
  String get micVerdictGood => 'Das Mikrofon nimmt Ton klar auf.';

  @override
  String get micInfo =>
      'Halte das Telefon in normaler Sprechentfernung und sprich. Die Aufnahme bleibt auf deinem Gerät und wird nie hochgeladen.';

  @override
  String portRunning(int seconds) {
    return 'Vibration läuft… $seconds s';
  }

  @override
  String get portInfo =>
      'Halte das Telefon mit der Buchse nach unten. Vibration hilft, Staub und Wassertropfen zu lösen. Bei festsitzenden Fusseln das Telefon ausschalten und die Buchse vorsichtig mit einem Kunststoff-Zahnstocher oder einer trockenen, weichen Bürste reinigen. Niemals Metallgegenstände oder Flüssigkeiten verwenden.';

  @override
  String get portWetInfo =>
      'Ist die Buchse nass, warte mindestens 30 Minuten, bis sie trocken ist, bevor du lädst.';

  @override
  String get vibNoVibrator =>
      'Kein Vibrationsmotor erkannt oder Vibration ist ausgeschaltet.';

  @override
  String get vibBasicTests => 'Grundtests';

  @override
  String get vibShort => 'Kurze Vibration';

  @override
  String get vibLong => 'Lange Vibration (2 s)';

  @override
  String get vibHeartbeat => 'Herzschlag-Muster';

  @override
  String get vibSos => 'SOS-Muster';

  @override
  String get vibSuccess => 'Erfolgsmeldung';

  @override
  String get vibStrength => 'Vibrationsstärke';

  @override
  String get vibStrengthHint =>
      'Vibriert in der gewählten Stärke, wenn du den Regler loslässt.';

  @override
  String get vibInfo =>
      'Ist die Vibration schwach, klappernd oder fehlt sie, prüfe zuerst den Lautlos-Modus und die Vibrationsoptionen in den Bedienungshilfen. Stimmen die Einstellungen, ist der Vibrationsmotor möglicherweise defekt.';

  @override
  String get sensorUnavailable =>
      'Dieser Sensor ist auf diesem Gerät nicht vorhanden.';

  @override
  String get compass => 'Kompass';

  @override
  String get compassUnavailable =>
      'Dieses Gerät hat keinen Magnetsensor (Kompass).';

  @override
  String get compassHint =>
      'Halte das Telefon flach. Weicht es ab, kalibriere es, indem du eine 8 in die Luft zeichnest.';

  @override
  String get compassDirections => 'N,NO,O,SO,S,SW,W,NW';

  @override
  String get accelerometer => 'Beschleunigungssensor';

  @override
  String get gyroscope => 'Gyroskop';

  @override
  String get magnetometer => 'Magnetometer';

  @override
  String get total => 'Gesamt';

  @override
  String get biometricTitle => 'Fingerabdruck / Gesichtserkennung';

  @override
  String get biometricTest => 'Biometrischen Sensor testen';

  @override
  String get biometricWaiting => 'Warte…';

  @override
  String get biometricNone =>
      'Kein Fingerabdruck oder Gesicht registriert. Richte in den Geräteeinstellungen eine biometrische Sperre ein und versuche es erneut.';

  @override
  String get biometricReason =>
      'Authentifiziere dich, um den biometrischen Sensor zu testen';

  @override
  String biometricSuccess(String types) {
    return 'Erfolgreich. Der Sensor funktioniert ($types).';
  }

  @override
  String get biometricFailed =>
      'Authentifizierung nicht abgeschlossen. Bitte versuche es erneut.';

  @override
  String biometricError(String error) {
    return 'Test konnte nicht gestartet werden: $error';
  }

  @override
  String get bioFingerprint => 'Fingerabdruck';

  @override
  String get bioFace => 'Gesichtserkennung';

  @override
  String get bioIris => 'Iris';

  @override
  String get bioGeneric => 'biometrisch';

  @override
  String get sensorInfo =>
      'Liegt das Telefon ruhig auf einem Tisch, sollte der Gesamtwert des Beschleunigungssensors etwa 9,8 m/s² und die Gyroskopwerte nahe 0 sein. Ändern sich die Werte beim Drehen nicht, ist der Sensor möglicherweise defekt.';

  @override
  String get batteryCharging => 'Wird geladen';

  @override
  String get batteryFull => 'Voll';

  @override
  String get batteryDischarging => 'Wird nicht geladen';

  @override
  String get batteryNotCharging => 'Angeschlossen, lädt nicht';

  @override
  String get batteryDetails => 'Details';

  @override
  String get batteryStatus => 'Status';

  @override
  String get batterySaver => 'Energiesparmodus';

  @override
  String get batteryHealth => 'Akkuzustand';

  @override
  String get healthGood => 'Gut';

  @override
  String get healthOverheat => 'Überhitzt';

  @override
  String get healthDead => 'Defekt (ersetzen)';

  @override
  String get healthOverVoltage => 'Überspannung';

  @override
  String get healthCold => 'Zu kalt';

  @override
  String get healthFailure => 'Fehler';

  @override
  String get powerSource => 'Stromquelle';

  @override
  String get plugAc => 'Netzteil';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Kabellos';

  @override
  String get plugNone => 'Nicht angeschlossen';

  @override
  String get temperature => 'Temperatur';

  @override
  String get voltage => 'Spannung';

  @override
  String get current => 'Stromstärke';

  @override
  String get technology => 'Technologie';

  @override
  String get batteryIosInfo =>
      'iOS teilt den Akkuzustand in Prozent nicht mit Apps. So siehst du ihn: Einstellungen > Batterie > Batteriezustand & Laden.';

  @override
  String get tips => 'Tipps';

  @override
  String tipHot(String temp) {
    return 'Der Akku ist heiß ($temp °C). Nimm das Telefon aus der Sonne und aus der Hülle und lass es abkühlen; nicht im heißen Zustand laden.';
  }

  @override
  String get tipLow =>
      'Akku schwach. Den Akku regelmäßig auf 0 % zu entladen verkürzt seine Lebensdauer.';

  @override
  String get tip2080 =>
      'Für eine längere Lebensdauer den Ladestand möglichst zwischen 20 % und 80 % halten.';

  @override
  String get tipCharger =>
      'Verwende ein Original- oder zertifiziertes Ladegerät; lade das Telefon nie unter einem Kissen.';

  @override
  String hwLoadError(String error) {
    return 'Informationen konnten nicht gelesen werden: $error';
  }

  @override
  String get hwEmulator => 'Emulator';

  @override
  String get hwSimulator => 'Simulator';

  @override
  String get hwSystem => 'System';

  @override
  String get hwAndroidVersion => 'Android-Version';

  @override
  String get hwApiLevel => 'API-Level';

  @override
  String get hwSecurityPatch => 'Sicherheitspatch';

  @override
  String get hwKernel => 'Kernel';

  @override
  String get hwBuild => 'Build-Nummer';

  @override
  String get hwUptime => 'Betriebszeit';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days T $hours Std.';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String get hwProcessor => 'Prozessor';

  @override
  String get hwChipset => 'Chipsatz';

  @override
  String get hwHardwareCode => 'Hardware-Code';

  @override
  String get hwCores => 'Kerne';

  @override
  String get hwMaxFreq => 'Max. Frequenz';

  @override
  String get hwArch => 'Architektur';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Speicher';

  @override
  String hwUsed(String amount) {
    return '$amount belegt';
  }

  @override
  String hwTotal(String amount) {
    return 'Gesamt $amount';
  }

  @override
  String get hwScreen => 'Display';

  @override
  String get hwResolution => 'Auflösung';

  @override
  String get hwSizeApprox => 'Größe (ca.)';

  @override
  String get hwDensity => 'Pixeldichte';

  @override
  String get hwRefresh => 'Bildwiederholrate';

  @override
  String get hwFeatures => 'Hardware-Funktionen';

  @override
  String hwSensors(int count) {
    return 'Sensoren ($count)';
  }

  @override
  String get hwInfo =>
      'Die Werte stammen aus dem Betriebssystem des Geräts. Manche Hersteller geben Chipsatz- oder Frequenzdaten nicht preis.';

  @override
  String get hwVersion => 'Version';

  @override
  String get hwDeviceName => 'Gerätename';

  @override
  String get hwModelCode => 'Modellcode';

  @override
  String get featMobile => 'Mobilfunk';

  @override
  String get featFingerprint => 'Fingerabdruck';

  @override
  String get featFace => 'Gesichtsentsperrung';

  @override
  String get featFlash => 'Blitz';

  @override
  String get featFrontCamera => 'Frontkamera';

  @override
  String get featBarometer => 'Barometer';

  @override
  String get featStepCounter => 'Schrittzähler';

  @override
  String get featHeartRate => 'Herzfrequenzsensor';

  @override
  String get featIr => 'Infrarot (IR)';

  @override
  String get featCompass => 'Kompass';

  @override
  String get rootScanning => 'Gerät wird geprüft…';

  @override
  String get rootEmulatorInfo =>
      'Die App läuft in einem Emulator. Emulatoren haben oft Testeinstellungen, daher sind einige Warnungen normal.';

  @override
  String get rootChecksTitle => 'Durchgeführte Prüfungen';

  @override
  String get rootRescan => 'Erneut prüfen';

  @override
  String rootSummary(int count, int found) {
    return 'Prüfungen: $count · Warnungen: $found';
  }

  @override
  String get checkFound => 'Gefunden';

  @override
  String get checkClean => 'Sauber';

  @override
  String get rootCleanTitle => 'Kein Root gefunden';

  @override
  String get rootWarnTitle => 'Kein Root, aber Vorsicht';

  @override
  String get rootDetectedTitle => 'Root erkannt';

  @override
  String get verdictCleanSub => 'Dein Gerät wirkt original und sicher.';

  @override
  String get verdictWarnSub =>
      'Kein eindeutiges Root-Anzeichen, aber einige Sicherheitseinstellungen wurden geändert.';

  @override
  String get verdictDetectedSub =>
      'Die Sicherheitsbeschränkungen dieses Geräts scheinen aufgehoben zu sein.';

  @override
  String get rootInfoAndroid =>
      'Root bedeutet vollen Administratorzugriff auf Android. Auf gerooteten Geräten funktionieren Banking-Apps, Google Wallet und manche Spiele eventuell nicht, und Schadsoftware kann mehr Schaden anrichten. Mit Tools wie Magisk DenyList verstecktes Root lässt sich nicht immer erkennen.';

  @override
  String get chkSuBinaryT => 'su-Datei';

  @override
  String get chkSuBinaryD =>
      'Das System wurde nach der su-Datei zur Rechteerweiterung durchsucht.';

  @override
  String get chkWhichSuT => 'su-Befehl';

  @override
  String get chkWhichSuD =>
      'Es wurde geprüft, ob der Befehl „su“ ausgeführt werden kann.';

  @override
  String get chkTracesT => 'Magisk-/KernelSU-Spuren';

  @override
  String get chkTracesD => 'Nach Ordnern gesucht, die Root-Tools hinterlassen.';

  @override
  String get chkAppsT => 'Root-Manager-App';

  @override
  String get chkAppsD => 'Nach Apps wie Magisk, KernelSU und SuperSU gesucht.';

  @override
  String get chkTestKeysT => 'Mit Testschlüsseln signiertes System';

  @override
  String get chkTestKeysD =>
      'Ist das System mit inoffiziellen Schlüsseln signiert?';

  @override
  String get chkPropsT => 'Unsichere Systemeinstellungen';

  @override
  String get chkPropsD => 'Systemeinstellungen „debuggable“ und „secure“.';

  @override
  String get chkSystemRwT => 'Beschreibbare Systempartition';

  @override
  String get chkSystemRwD => 'Ist die Systempartition beschreibbar eingehängt?';

  @override
  String get chkBootloaderT => 'Bootloader-Sperre';

  @override
  String get chkBootloaderD =>
      'Ist der Bootloader entsperrt? (Voraussetzung für Root.)';
}
