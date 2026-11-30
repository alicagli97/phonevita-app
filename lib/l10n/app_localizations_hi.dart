// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline =>
      'अपने डिवाइस की जाँच करें, साफ़ करें और देखभाल करें।';

  @override
  String get ready => 'तैयार';

  @override
  String get start => 'शुरू करें';

  @override
  String get stop => 'रोकें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get waitingData => 'डेटा की प्रतीक्षा…';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String get unknown => 'अज्ञात';

  @override
  String secondsShort(int n) {
    return '$n से.';
  }

  @override
  String percent(int n) {
    return '$n%';
  }

  @override
  String minutesShort(int n) {
    return '$n मि.';
  }

  @override
  String get toolSpeakerTitle => 'स्पीकर क्लीनर';

  @override
  String get toolSpeakerSub => 'ध्वनि से पानी और धूल निकालें';

  @override
  String get toolPixelTitle => 'पिक्सेल फ़िक्सर';

  @override
  String get toolPixelSub => 'रंग चक्र से अटके पिक्सेल ठीक करें';

  @override
  String get toolScreenTitle => 'स्क्रीन टेस्ट';

  @override
  String get toolScreenSub => 'टच और डेड पिक्सेल जाँच';

  @override
  String get toolCameraTitle => 'कैमरा टेस्ट';

  @override
  String get toolCameraSub => 'आगे/पीछे का कैमरा और लेंस';

  @override
  String get toolMicTitle => 'माइक्रोफ़ोन टेस्ट';

  @override
  String get toolMicSub => 'रिकॉर्ड करें, सुनें, स्तर देखें';

  @override
  String get toolPortTitle => 'चार्जिंग पोर्ट क्लीनर';

  @override
  String get toolPortSub => 'कंपन + कम आवृत्ति वाली ध्वनि';

  @override
  String get toolVibrationTitle => 'वाइब्रेशन टेस्ट';

  @override
  String get toolVibrationSub => 'वाइब्रेशन मोटर आज़माएँ';

  @override
  String get toolSensorTitle => 'सेंसर टेस्ट';

  @override
  String get toolSensorSub => 'एक्सेलेरोमीटर, जाइरोस्कोप, कम्पास, फ़िंगरप्रिंट';

  @override
  String get toolBatteryTitle => 'बैटरी स्थिति';

  @override
  String get toolBatterySub => 'स्तर, सेहत, तापमान';

  @override
  String get toolHardwareTitle => 'हार्डवेयर जानकारी';

  @override
  String get toolHardwareSub => 'प्रोसेसर, RAM, स्टोरेज, डिस्प्ले';

  @override
  String get toolRootTitle => 'रूट जाँच';

  @override
  String get toolRootSub => 'डिवाइस की सुरक्षा स्कैन करें';

  @override
  String get flashWarningTitle => 'प्रकाश-संवेदनशीलता चेतावनी';

  @override
  String get flashWarningBody =>
      'यह टूल तेज़ी से चमकते रंग दिखाता है। अगर आपको प्रकाश-संवेदनशील मिर्गी का इतिहास है तो इसका उपयोग न करें। चलते समय सीधे स्क्रीन की ओर न देखें।';

  @override
  String get speakerModeStandard => 'सामान्य · 165 Hz';

  @override
  String get speakerModeIntense => 'तीव्र · स्वीप';

  @override
  String get speakerStart => 'सफ़ाई शुरू करें';

  @override
  String get speakerDone => 'सफ़ाई पूरी हुई। ज़रूरत हो तो 2–3 बार दोहराएँ।';

  @override
  String get speakerInfo =>
      'वॉल्यूम पूरा बढ़ाएँ और फ़ोन को स्पीकर नीचे की ओर करके पकड़ें। कम आवृत्ति वाला कंपन स्पीकर से पानी और धूल बाहर निकालने में मदद करता है। हेडफ़ोन निकाल दें।';

  @override
  String get pixelInfo =>
      'अटके पिक्सेल (हमेशा एक ही रंग में दिखने वाले बिंदु) कभी-कभी तेज़ रंग बदलाव से ठीक हो जाते हैं। पूरी तरह काले \"डेड\" पिक्सेल आमतौर पर हार्डवेयर खराबी होते हैं और सॉफ़्टवेयर से ठीक नहीं होते। पहले स्क्रीन टेस्ट से खराब पिक्सेल ढूँढें।';

  @override
  String get pixelDuration => 'अवधि';

  @override
  String get pixelMethod => 'तरीका';

  @override
  String get pixelCycleTitle => 'रंग चक्र';

  @override
  String get pixelCycleSub =>
      'पूरी स्क्रीन लाल, हरे, नीले, सफ़ेद और काले रंग में बदलती है';

  @override
  String get pixelNoiseTitle => 'नॉइज़';

  @override
  String get pixelNoiseSub => 'हर फ़्रेम में यादृच्छिक रंगीन ब्लॉक';

  @override
  String get pixelStart => 'मरम्मत शुरू करें';

  @override
  String get pixelTapToStop => 'रोकने के लिए स्क्रीन पर टैप करें।';

  @override
  String pixelRunning(String time) {
    return '$time · रोकने के लिए टैप करें';
  }

  @override
  String get screenTouchTitle => 'टच टेस्ट';

  @override
  String get screenTouchSub =>
      'हर वर्ग पर अपनी उँगली फेरें। जो वर्ग हरा नहीं होता, वहाँ टचस्क्रीन प्रतिक्रिया नहीं दे रही है।';

  @override
  String get screenDeadPixelTitle => 'डेड / अटके पिक्सेल टेस्ट';

  @override
  String get screenDeadPixelSub =>
      'स्क्रीन एक-एक करके ठोस रंगों से भरती है। अलग रंग के बिंदु खोजें। अगले रंग के लिए टैप करें।';

  @override
  String get screenGradientTitle => 'रंग ग्रेडिएंट';

  @override
  String get screenGradientSub => 'रंग की पट्टियों और असमान टिंट की जाँच करें।';

  @override
  String get screenInfo =>
      'अँधेरे कमरे में अधिकतम चमक पर समस्याएँ आसानी से दिखती हैं।';

  @override
  String get touchDoneTitle => 'टचस्क्रीन ठीक काम कर रही है';

  @override
  String get touchDoneBody => 'स्क्रीन के हर हिस्से ने आपका टच पहचाना।';

  @override
  String get colorBlack => 'काला';

  @override
  String get colorWhite => 'सफ़ेद';

  @override
  String get colorRed => 'लाल';

  @override
  String get colorGreen => 'हरा';

  @override
  String get colorBlue => 'नीला';

  @override
  String get colorGray => 'स्लेटी';

  @override
  String get cameraNotFound => 'इस डिवाइस पर कोई कैमरा नहीं मिला।';

  @override
  String get cameraPermissionDenied =>
      'कैमरा अनुमति नहीं दी गई। आप इसे सेटिंग्स > ऐप्स में अनुमति दे सकते हैं।';

  @override
  String cameraOpenError(String error) {
    return 'कैमरा नहीं खुल सका: $error';
  }

  @override
  String get cameraFront => 'सामने का कैमरा';

  @override
  String get cameraBack => 'पीछे का कैमरा';

  @override
  String get cameraExternal => 'बाहरी कैमरा';

  @override
  String get cameraNoFlash => 'इस कैमरे में फ़्लैश नहीं है।';

  @override
  String get flashTest => 'फ़्लैश टेस्ट करें';

  @override
  String get flashOff => 'फ़्लैश बंद करें';

  @override
  String get cameraInfo =>
      'अगर तस्वीर धुँधली है, तो लेंस को माइक्रोफ़ाइबर कपड़े से गोल-गोल घुमाते हुए पोंछें। पेपर टॉवल और टी-शर्ट लेंस पर खरोंच डाल सकते हैं। सफ़ाई के बाद भी धब्बे रहें तो अंदर नमी या खराबी हो सकती है।';

  @override
  String get micPermission =>
      'माइक्रोफ़ोन अनुमति ज़रूरी है। आप इसे सेटिंग्स में अनुमति दे सकते हैं।';

  @override
  String micIdle(int seconds) {
    return '$seconds सेकंड की क्लिप रिकॉर्ड करें और सुनें।';
  }

  @override
  String micRecording(int seconds) {
    return 'रिकॉर्डिंग… $seconds से.';
  }

  @override
  String get micRecorded =>
      'रिकॉर्डिंग तैयार है। स्पष्टता जाँचने के लिए सुनें।';

  @override
  String get micPlaying => 'चल रहा है…';

  @override
  String get micStartRecording => 'रिकॉर्डिंग शुरू करें';

  @override
  String get micRecordAgain => 'फिर से रिकॉर्ड करें';

  @override
  String get micStopRecording => 'रिकॉर्डिंग रोकें';

  @override
  String get micListen => 'रिकॉर्डिंग सुनें';

  @override
  String get micVerdictLow =>
      'बहुत कम आवाज़ पकड़ी गई। माइक्रोफ़ोन का छेद बंद हो सकता है; इसे मुलायम ब्रश से धीरे से साफ़ करें और फिर कोशिश करें।';

  @override
  String get micVerdictMedium =>
      'माइक्रोफ़ोन काम करता है, लेकिन स्तर थोड़ा कम है।';

  @override
  String get micVerdictGood => 'माइक्रोफ़ोन आवाज़ को साफ़ पकड़ता है।';

  @override
  String get micInfo =>
      'फ़ोन को सामान्य बातचीत की दूरी पर रखें और बोलें। रिकॉर्डिंग आपके डिवाइस पर ही रहती है और कभी अपलोड नहीं होती।';

  @override
  String portRunning(int seconds) {
    return 'कंपन जारी… $seconds से.';
  }

  @override
  String get portInfo =>
      'फ़ोन को पोर्ट नीचे की ओर करके पकड़ें। कंपन धूल और पानी की बूँदों को ढीला करने में मदद करता है। फँसे रेशे और गंदगी के लिए फ़ोन बंद करें और पोर्ट को प्लास्टिक टूथपिक या सूखे, मुलायम ब्रश से धीरे से साफ़ करें। कभी भी धातु की चीज़ या तरल का उपयोग न करें।';

  @override
  String get portWetInfo =>
      'अगर पोर्ट गीला है, तो चार्ज करने से पहले कम से कम 30 मिनट सूखने दें।';

  @override
  String get vibNoVibrator =>
      'कोई वाइब्रेशन मोटर नहीं मिली या वाइब्रेशन बंद है।';

  @override
  String get vibBasicTests => 'बुनियादी टेस्ट';

  @override
  String get vibShort => 'छोटा वाइब्रेशन';

  @override
  String get vibLong => 'लंबा वाइब्रेशन (2 से.)';

  @override
  String get vibHeartbeat => 'धड़कन पैटर्न';

  @override
  String get vibSos => 'SOS पैटर्न';

  @override
  String get vibSuccess => 'सफलता सूचना';

  @override
  String get vibStrength => 'वाइब्रेशन की तीव्रता';

  @override
  String get vibStrengthHint =>
      'स्लाइडर छोड़ने पर चुनी गई तीव्रता से वाइब्रेट करता है।';

  @override
  String get vibInfo =>
      'अगर वाइब्रेशन कमज़ोर, खड़खड़ाता या बिल्कुल नहीं है, तो पहले साइलेंट मोड और एक्सेसिबिलिटी सेटिंग्स में वाइब्रेशन विकल्प जाँचें। अगर वे सही हैं, तो वाइब्रेशन मोटर खराब हो सकती है।';

  @override
  String get sensorUnavailable => 'यह सेंसर इस डिवाइस पर उपलब्ध नहीं है।';

  @override
  String get compass => 'कम्पास';

  @override
  String get compassUnavailable =>
      'इस डिवाइस में चुंबकीय सेंसर (कम्पास) नहीं है।';

  @override
  String get compassHint =>
      'फ़ोन को सपाट रखें। अगर दिशा भटके, तो फ़ोन को 8 के आकार में घुमाकर कैलिब्रेट करें।';

  @override
  String get compassDirections => 'उ,उपू,पू,दपू,द,दप,प,उप';

  @override
  String get accelerometer => 'एक्सेलेरोमीटर';

  @override
  String get gyroscope => 'जाइरोस्कोप';

  @override
  String get magnetometer => 'मैग्नेटोमीटर';

  @override
  String get total => 'कुल';

  @override
  String get biometricTitle => 'फ़िंगरप्रिंट / फ़ेस रिकग्निशन';

  @override
  String get biometricTest => 'बायोमेट्रिक सेंसर टेस्ट करें';

  @override
  String get biometricWaiting => 'प्रतीक्षा…';

  @override
  String get biometricNone =>
      'कोई फ़िंगरप्रिंट या चेहरा दर्ज नहीं है। डिवाइस सेटिंग्स में बायोमेट्रिक लॉक जोड़ें और फिर कोशिश करें।';

  @override
  String get biometricReason =>
      'बायोमेट्रिक सेंसर टेस्ट करने के लिए प्रमाणित करें';

  @override
  String biometricSuccess(String types) {
    return 'सफल। सेंसर काम कर रहा है ($types)।';
  }

  @override
  String get biometricFailed =>
      'प्रमाणीकरण पूरा नहीं हुआ। कृपया फिर कोशिश करें।';

  @override
  String biometricError(String error) {
    return 'टेस्ट शुरू नहीं हो सका: $error';
  }

  @override
  String get bioFingerprint => 'फ़िंगरप्रिंट';

  @override
  String get bioFace => 'फ़ेस रिकग्निशन';

  @override
  String get bioIris => 'आइरिस';

  @override
  String get bioGeneric => 'बायोमेट्रिक';

  @override
  String get sensorInfo =>
      'फ़ोन मेज़ पर स्थिर रखा हो तो एक्सेलेरोमीटर का कुल मान लगभग 9.8 m/s² और जाइरोस्कोप के मान 0 के क़रीब होने चाहिए। फ़ोन घुमाने पर मान न बदलें तो सेंसर खराब हो सकता है।';

  @override
  String get batteryCharging => 'चार्ज हो रहा है';

  @override
  String get batteryFull => 'पूरी चार्ज';

  @override
  String get batteryDischarging => 'चार्ज नहीं हो रहा';

  @override
  String get batteryNotCharging => 'प्लग इन, चार्ज नहीं हो रहा';

  @override
  String get batteryDetails => 'विवरण';

  @override
  String get batteryStatus => 'स्थिति';

  @override
  String get batterySaver => 'बैटरी सेवर';

  @override
  String get batteryHealth => 'बैटरी की सेहत';

  @override
  String get healthGood => 'अच्छी';

  @override
  String get healthOverheat => 'ज़्यादा गर्म';

  @override
  String get healthDead => 'खराब (बदलें)';

  @override
  String get healthOverVoltage => 'अधिक वोल्टेज';

  @override
  String get healthCold => 'बहुत ठंडी';

  @override
  String get healthFailure => 'विफल';

  @override
  String get powerSource => 'पावर स्रोत';

  @override
  String get plugAc => 'वॉल अडैप्टर';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'वायरलेस';

  @override
  String get plugNone => 'प्लग इन नहीं';

  @override
  String get temperature => 'तापमान';

  @override
  String get voltage => 'वोल्टेज';

  @override
  String get current => 'करंट';

  @override
  String get technology => 'तकनीक';

  @override
  String get batteryIosInfo =>
      'iOS ऐप्स के साथ बैटरी हेल्थ प्रतिशत साझा नहीं करता। इसे देखने के लिए: सेटिंग्स > बैटरी > बैटरी हेल्थ और चार्जिंग।';

  @override
  String get tips => 'सुझाव';

  @override
  String tipHot(String temp) {
    return 'बैटरी गर्म है ($temp°C)। फ़ोन को धूप और कवर से निकालें और ठंडा होने दें; गर्म होने पर चार्ज न करें।';
  }

  @override
  String get tipLow =>
      'बैटरी कम है। बार-बार बैटरी को 0% तक खत्म करने से उसकी उम्र घटती है।';

  @override
  String get tip2080 =>
      'बैटरी की लंबी उम्र के लिए, जहाँ तक हो सके चार्ज 20% से 80% के बीच रखें।';

  @override
  String get tipCharger =>
      'मूल या प्रमाणित चार्जर का उपयोग करें; फ़ोन को कभी तकिये के नीचे चार्ज न करें।';

  @override
  String hwLoadError(String error) {
    return 'जानकारी नहीं पढ़ी जा सकी: $error';
  }

  @override
  String get hwEmulator => 'एमुलेटर';

  @override
  String get hwSimulator => 'सिम्युलेटर';

  @override
  String get hwSystem => 'सिस्टम';

  @override
  String get hwAndroidVersion => 'Android वर्ज़न';

  @override
  String get hwApiLevel => 'API स्तर';

  @override
  String get hwSecurityPatch => 'सुरक्षा पैच';

  @override
  String get hwKernel => 'कर्नेल';

  @override
  String get hwBuild => 'बिल्ड नंबर';

  @override
  String get hwUptime => 'चालू रहने का समय';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days दिन $hours घं.';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours घं. $minutes मि.';
  }

  @override
  String get hwProcessor => 'प्रोसेसर';

  @override
  String get hwChipset => 'चिपसेट';

  @override
  String get hwHardwareCode => 'हार्डवेयर कोड';

  @override
  String get hwCores => 'कोर';

  @override
  String get hwMaxFreq => 'अधिकतम फ़्रीक्वेंसी';

  @override
  String get hwArch => 'आर्किटेक्चर';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'स्टोरेज';

  @override
  String hwUsed(String amount) {
    return '$amount उपयोग में';
  }

  @override
  String hwTotal(String amount) {
    return 'कुल $amount';
  }

  @override
  String get hwScreen => 'डिस्प्ले';

  @override
  String get hwResolution => 'रिज़ॉल्यूशन';

  @override
  String get hwSizeApprox => 'आकार (लगभग)';

  @override
  String get hwDensity => 'घनत्व';

  @override
  String get hwRefresh => 'रिफ़्रेश रेट';

  @override
  String get hwFeatures => 'हार्डवेयर सुविधाएँ';

  @override
  String hwSensors(int count) {
    return 'सेंसर ($count)';
  }

  @override
  String get hwInfo =>
      'मान डिवाइस के ऑपरेटिंग सिस्टम से पढ़े जाते हैं। कुछ निर्माता चिपसेट या फ़्रीक्वेंसी की जानकारी साझा नहीं करते।';

  @override
  String get hwVersion => 'वर्ज़न';

  @override
  String get hwDeviceName => 'डिवाइस का नाम';

  @override
  String get hwModelCode => 'मॉडल कोड';

  @override
  String get featMobile => 'मोबाइल नेटवर्क';

  @override
  String get featFingerprint => 'फ़िंगरप्रिंट';

  @override
  String get featFace => 'फ़ेस अनलॉक';

  @override
  String get featFlash => 'फ़्लैश';

  @override
  String get featFrontCamera => 'सामने का कैमरा';

  @override
  String get featBarometer => 'बैरोमीटर';

  @override
  String get featStepCounter => 'स्टेप काउंटर';

  @override
  String get featHeartRate => 'हार्ट रेट सेंसर';

  @override
  String get featIr => 'इन्फ्रारेड (IR)';

  @override
  String get featCompass => 'कम्पास';

  @override
  String get rootScanning => 'डिवाइस स्कैन हो रहा है…';

  @override
  String get rootEmulatorInfo =>
      'ऐप एमुलेटर पर चल रहा है। एमुलेटर में अक्सर टेस्ट सेटिंग्स होती हैं, इसलिए कुछ चेतावनियाँ सामान्य हैं।';

  @override
  String get rootChecksTitle => 'की गई जाँचें';

  @override
  String get rootRescan => 'फिर से स्कैन करें';

  @override
  String rootSummary(int count, int found) {
    return 'जाँचें: $count · चेतावनियाँ: $found';
  }

  @override
  String get checkFound => 'मिला';

  @override
  String get checkClean => 'साफ़';

  @override
  String get rootCleanTitle => 'रूट नहीं मिला';

  @override
  String get rootWarnTitle => 'रूट नहीं, पर सावधान';

  @override
  String get rootDetectedTitle => 'रूट मिला';

  @override
  String get verdictCleanSub => 'आपका डिवाइस मूल और सुरक्षित लगता है।';

  @override
  String get verdictWarnSub =>
      'रूट का कोई स्पष्ट संकेत नहीं है, लेकिन कुछ सुरक्षा सेटिंग्स बदली गई हैं।';

  @override
  String get verdictDetectedSub =>
      'लगता है इस डिवाइस की सुरक्षा पाबंदियाँ हटा दी गई हैं।';

  @override
  String get rootInfoAndroid =>
      'रूट का मतलब Android पर पूरा एडमिनिस्ट्रेटर एक्सेस है। रूट किए गए डिवाइस पर बैंकिंग ऐप्स, Google Wallet और कुछ गेम काम नहीं कर सकते, और मैलवेयर ज़्यादा नुकसान कर सकता है। Magisk DenyList जैसे टूल से छिपाया गया रूट हमेशा पकड़ा नहीं जा सकता।';

  @override
  String get chkSuBinaryT => 'su फ़ाइल';

  @override
  String get chkSuBinaryD =>
      'सिस्टम में विशेषाधिकार बढ़ाने वाली su फ़ाइल खोजी गई।';

  @override
  String get chkWhichSuT => 'su कमांड';

  @override
  String get chkWhichSuD => 'जाँचा गया कि \"su\" कमांड चल सकती है या नहीं।';

  @override
  String get chkTracesT => 'Magisk / KernelSU के निशान';

  @override
  String get chkTracesD => 'रूट टूल द्वारा छोड़े गए फ़ोल्डर खोजे गए।';

  @override
  String get chkAppsT => 'रूट मैनेजर ऐप';

  @override
  String get chkAppsD => 'Magisk, KernelSU और SuperSU जैसे ऐप्स खोजे गए।';

  @override
  String get chkTestKeysT => 'टेस्ट-की से साइन किया सिस्टम';

  @override
  String get chkTestKeysD => 'क्या सिस्टम अनौपचारिक की से साइन किया गया है?';

  @override
  String get chkPropsT => 'असुरक्षित सिस्टम सेटिंग्स';

  @override
  String get chkPropsD => 'debuggable और secure सिस्टम सेटिंग्स।';

  @override
  String get chkSystemRwT => 'लिखने योग्य सिस्टम पार्टिशन';

  @override
  String get chkSystemRwD =>
      'क्या सिस्टम पार्टिशन लिखने योग्य रूप में माउंट है?';

  @override
  String get chkBootloaderT => 'बूटलोडर लॉक';

  @override
  String get chkBootloaderD => 'क्या बूटलोडर अनलॉक है? (रूट के लिए ज़रूरी।)';
}
