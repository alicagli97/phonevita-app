// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'افحص جهازك ونظّفه واعتنِ به.';

  @override
  String get ready => 'جاهز';

  @override
  String get start => 'ابدأ';

  @override
  String get stop => 'إيقاف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'حسنًا';

  @override
  String get gotIt => 'فهمت';

  @override
  String get waitingData => 'بانتظار البيانات…';

  @override
  String get on => 'مفعّل';

  @override
  String get off => 'متوقف';

  @override
  String get unknown => 'غير معروف';

  @override
  String secondsShort(int n) {
    return '$n ث';
  }

  @override
  String percent(int n) {
    return '$n٪';
  }

  @override
  String minutesShort(int n) {
    return '$n د';
  }

  @override
  String get toolSpeakerTitle => 'منظّف السماعة';

  @override
  String get toolSpeakerSub => 'طرد الماء والغبار بالصوت';

  @override
  String get toolPixelTitle => 'إصلاح البكسلات';

  @override
  String get toolPixelSub => 'إنعاش البكسلات العالقة بتبديل الألوان';

  @override
  String get toolScreenTitle => 'فحص الشاشة';

  @override
  String get toolScreenSub => 'فحص اللمس والبكسلات الميتة';

  @override
  String get toolCameraTitle => 'فحص الكاميرا';

  @override
  String get toolCameraSub => 'الكاميرا الأمامية والخلفية والعدسة';

  @override
  String get toolMicTitle => 'فحص الميكروفون';

  @override
  String get toolMicSub => 'سجّل واستمع وشاهد مستوى الصوت';

  @override
  String get toolPortTitle => 'منظّف منفذ الشحن';

  @override
  String get toolPortSub => 'اهتزاز + صوت منخفض التردد';

  @override
  String get toolVibrationTitle => 'فحص الاهتزاز';

  @override
  String get toolVibrationSub => 'جرّب محرك الاهتزاز';

  @override
  String get toolSensorTitle => 'فحص المستشعرات';

  @override
  String get toolSensorSub => 'التسارع، الجيروسكوب، البوصلة، البصمة';

  @override
  String get toolBatteryTitle => 'حالة البطارية';

  @override
  String get toolBatterySub => 'المستوى، الصحة، الحرارة';

  @override
  String get toolHardwareTitle => 'معلومات العتاد';

  @override
  String get toolHardwareSub => 'المعالج، الذاكرة، التخزين، الشاشة';

  @override
  String get toolRootTitle => 'فحص الروت';

  @override
  String get toolRootSub => 'افحص أمان جهازك';

  @override
  String get flashWarningTitle => 'تحذير الحساسية للضوء';

  @override
  String get flashWarningBody =>
      'تعرض هذه الأداة ألوانًا تومض بسرعة. لا تستخدمها إذا كان لديك تاريخ من الصرع الحساس للضوء. تجنّب النظر مباشرة إلى الشاشة أثناء التشغيل.';

  @override
  String get speakerModeStandard => 'عادي · 165 هرتز';

  @override
  String get speakerModeIntense => 'مكثّف · مسح';

  @override
  String get speakerStart => 'ابدأ التنظيف';

  @override
  String get speakerDone => 'اكتمل التنظيف. كرّر 2–3 مرات عند الحاجة.';

  @override
  String get speakerInfo =>
      'ارفع الصوت إلى أقصى حد وأمسك الهاتف بحيث تتجه السماعة إلى الأسفل. يساعد الاهتزاز منخفض التردد على دفع الماء والغبار خارج السماعة. افصل سماعات الرأس.';

  @override
  String get pixelInfo =>
      'يمكن أحيانًا إنعاش البكسلات العالقة (نقاط تبقى بلون واحد) بتغيير الألوان بسرعة. أما البكسلات \"الميتة\" السوداء تمامًا فهي غالبًا عطل في العتاد ولا يصلحها البرنامج. استخدم فحص الشاشة أولًا للعثور على البكسل المعطوب.';

  @override
  String get pixelDuration => 'المدة';

  @override
  String get pixelMethod => 'الطريقة';

  @override
  String get pixelCycleTitle => 'دورة الألوان';

  @override
  String get pixelCycleSub =>
      'تتبدّل الشاشة كلها بين الأحمر والأخضر والأزرق والأبيض والأسود';

  @override
  String get pixelNoiseTitle => 'تشويش';

  @override
  String get pixelNoiseSub => 'كتل ملونة عشوائية في كل إطار';

  @override
  String get pixelStart => 'ابدأ الإصلاح';

  @override
  String get pixelTapToStop => 'المس الشاشة للإيقاف.';

  @override
  String pixelRunning(String time) {
    return '$time · المس للإيقاف';
  }

  @override
  String get screenTouchTitle => 'فحص اللمس';

  @override
  String get screenTouchSub =>
      'مرّر إصبعك على كل المربعات. المربع الذي لا يتحول إلى الأخضر يعني أن شاشة اللمس لا تستجيب في تلك المنطقة.';

  @override
  String get screenDeadPixelTitle => 'فحص البكسلات الميتة / العالقة';

  @override
  String get screenDeadPixelSub =>
      'تمتلئ الشاشة بألوان صلبة واحدًا تلو الآخر. ابحث عن نقاط بلون مختلف. المس للانتقال إلى اللون التالي.';

  @override
  String get screenGradientTitle => 'تدرّج الألوان';

  @override
  String get screenGradientSub =>
      'تحقق من وجود خطوط في التدرج أو تفاوت في الألوان.';

  @override
  String get screenInfo =>
      'تظهر المشكلات بوضوح أكبر عند أقصى سطوع وفي غرفة مظلمة.';

  @override
  String get touchDoneTitle => 'شاشة اللمس تعمل';

  @override
  String get touchDoneBody => 'اكتشفت كل مناطق الشاشة لمستك.';

  @override
  String get colorBlack => 'أسود';

  @override
  String get colorWhite => 'أبيض';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorGreen => 'أخضر';

  @override
  String get colorBlue => 'أزرق';

  @override
  String get colorGray => 'رمادي';

  @override
  String get cameraNotFound => 'لم يتم العثور على كاميرا في هذا الجهاز.';

  @override
  String get cameraPermissionDenied =>
      'لم يتم منح إذن الكاميرا. يمكنك السماح به من الإعدادات > التطبيقات.';

  @override
  String cameraOpenError(String error) {
    return 'تعذّر فتح الكاميرا: $error';
  }

  @override
  String get cameraFront => 'الكاميرا الأمامية';

  @override
  String get cameraBack => 'الكاميرا الخلفية';

  @override
  String get cameraExternal => 'كاميرا خارجية';

  @override
  String get cameraNoFlash => 'لا يوجد فلاش لهذه الكاميرا.';

  @override
  String get flashTest => 'اختبر الفلاش';

  @override
  String get flashOff => 'أطفئ الفلاش';

  @override
  String get cameraInfo =>
      'إذا كانت الصورة ضبابية أو باهتة، امسح العدسة بقطعة قماش من الألياف الدقيقة بحركات دائرية. المناديل الورقية والقمصان قد تخدش العدسة. إذا بقيت البقع بعد التنظيف فقد تكون هناك رطوبة داخلية أو عطل.';

  @override
  String get micPermission =>
      'يلزم إذن الميكروفون. يمكنك السماح به من الإعدادات.';

  @override
  String micIdle(int seconds) {
    return 'سجّل مقطعًا مدته $seconds ثوانٍ ثم استمع إليه.';
  }

  @override
  String micRecording(int seconds) {
    return 'جارٍ التسجيل… $seconds ث';
  }

  @override
  String get micRecorded => 'التسجيل جاهز. استمع إليه للتحقق من الوضوح.';

  @override
  String get micPlaying => 'جارٍ التشغيل…';

  @override
  String get micStartRecording => 'ابدأ التسجيل';

  @override
  String get micRecordAgain => 'سجّل مرة أخرى';

  @override
  String get micStopRecording => 'أوقف التسجيل';

  @override
  String get micListen => 'استمع إلى التسجيل';

  @override
  String get micVerdictLow =>
      'التُقط صوت ضعيف جدًا. قد تكون فتحة الميكروفون مسدودة؛ نظّفها برفق بفرشاة ناعمة وحاول مرة أخرى.';

  @override
  String get micVerdictMedium => 'الميكروفون يعمل لكن المستوى منخفض قليلًا.';

  @override
  String get micVerdictGood => 'الميكروفون يلتقط الصوت بوضوح.';

  @override
  String get micInfo =>
      'أمسك الهاتف على مسافة التحدث المعتادة وتكلّم. يبقى التسجيل على جهازك ولا يُرفع أبدًا.';

  @override
  String portRunning(int seconds) {
    return 'جارٍ تطبيق الاهتزاز… $seconds ث';
  }

  @override
  String get portInfo =>
      'أمسك الهاتف بحيث يتجه المنفذ إلى الأسفل. يساعد الاهتزاز على تحريك الغبار وقطرات الماء. لإزالة الوبر والأوساخ العالقة، أطفئ الهاتف ونظّف المنفذ برفق بعود أسنان بلاستيكي أو فرشاة ناعمة وجافة. لا تستخدم أبدًا أدوات معدنية أو سوائل.';

  @override
  String get portWetInfo =>
      'إذا كان المنفذ مبللًا، انتظر 30 دقيقة على الأقل حتى يجف قبل الشحن.';

  @override
  String get vibNoVibrator => 'لم يتم اكتشاف محرك اهتزاز أو أن الاهتزاز متوقف.';

  @override
  String get vibBasicTests => 'اختبارات أساسية';

  @override
  String get vibShort => 'اهتزاز قصير';

  @override
  String get vibLong => 'اهتزاز طويل (2 ث)';

  @override
  String get vibHeartbeat => 'نمط نبضات القلب';

  @override
  String get vibSos => 'نمط SOS';

  @override
  String get vibSuccess => 'إشعار نجاح';

  @override
  String get vibStrength => 'قوة الاهتزاز';

  @override
  String get vibStrengthHint => 'يهتز بالقوة المختارة عند ترك شريط التمرير.';

  @override
  String get vibInfo =>
      'إذا كان الاهتزاز ضعيفًا أو مصحوبًا بطقطقة أو غير موجود، تحقّق أولًا من الوضع الصامت وخيارات الاهتزاز في إعدادات إمكانية الوصول. إذا كانت صحيحة فقد يكون محرك الاهتزاز معطوبًا.';

  @override
  String get sensorUnavailable => 'هذا المستشعر غير متوفر في هذا الجهاز.';

  @override
  String get compass => 'البوصلة';

  @override
  String get compassUnavailable =>
      'لا يحتوي هذا الجهاز على مستشعر مغناطيسي (بوصلة).';

  @override
  String get compassHint =>
      'أمسك الهاتف بشكل مستوٍ. إذا انحرفت القراءة، عايرها بتحريك الهاتف على شكل الرقم 8.';

  @override
  String get compassDirections => 'ش,ش.ق,ق,ج.ق,ج,ج.غ,غ,ش.غ';

  @override
  String get accelerometer => 'مقياس التسارع';

  @override
  String get gyroscope => 'الجيروسكوب';

  @override
  String get magnetometer => 'مقياس المغناطيسية';

  @override
  String get total => 'الإجمالي';

  @override
  String get biometricTitle => 'البصمة / التعرف على الوجه';

  @override
  String get biometricTest => 'اختبر المستشعر الحيوي';

  @override
  String get biometricWaiting => 'جارٍ الانتظار…';

  @override
  String get biometricNone =>
      'لا توجد بصمة أو وجه مسجل. أضف قفلًا حيويًا من إعدادات الجهاز ثم حاول مرة أخرى.';

  @override
  String get biometricReason => 'تحقق من هويتك لاختبار المستشعر الحيوي';

  @override
  String biometricSuccess(String types) {
    return 'تم بنجاح. المستشعر يعمل ($types).';
  }

  @override
  String get biometricFailed => 'لم يكتمل التحقق. حاول مرة أخرى.';

  @override
  String biometricError(String error) {
    return 'تعذّر بدء الاختبار: $error';
  }

  @override
  String get bioFingerprint => 'البصمة';

  @override
  String get bioFace => 'التعرف على الوجه';

  @override
  String get bioIris => 'قزحية العين';

  @override
  String get bioGeneric => 'القياس الحيوي';

  @override
  String get sensorInfo =>
      'عندما يكون الهاتف ثابتًا على طاولة، يجب أن يكون إجمالي مقياس التسارع نحو 9.8 م/ث² وقيم الجيروسكوب قريبة من 0. إذا لم تتغير القيم عند تدوير الهاتف فقد يكون المستشعر معطوبًا.';

  @override
  String get batteryCharging => 'قيد الشحن';

  @override
  String get batteryFull => 'ممتلئة';

  @override
  String get batteryDischarging => 'غير موصول بالشاحن';

  @override
  String get batteryNotCharging => 'موصول، لا يشحن';

  @override
  String get batteryDetails => 'التفاصيل';

  @override
  String get batteryStatus => 'الحالة';

  @override
  String get batterySaver => 'توفير البطارية';

  @override
  String get batteryHealth => 'صحة البطارية';

  @override
  String get healthGood => 'جيدة';

  @override
  String get healthOverheat => 'ساخنة جدًا';

  @override
  String get healthDead => 'تالفة (استبدلها)';

  @override
  String get healthOverVoltage => 'جهد زائد';

  @override
  String get healthCold => 'باردة جدًا';

  @override
  String get healthFailure => 'عطل';

  @override
  String get powerSource => 'مصدر الطاقة';

  @override
  String get plugAc => 'شاحن جداري';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'لاسلكي';

  @override
  String get plugNone => 'غير موصول';

  @override
  String get temperature => 'درجة الحرارة';

  @override
  String get voltage => 'الجهد';

  @override
  String get current => 'التيار';

  @override
  String get technology => 'التقنية';

  @override
  String get batteryIosInfo =>
      'لا يشارك iOS نسبة صحة البطارية مع التطبيقات. لرؤيتها: الإعدادات > البطارية > صحة البطارية والشحن.';

  @override
  String get tips => 'نصائح';

  @override
  String tipHot(String temp) {
    return 'البطارية ساخنة ($temp°م). أبعد الهاتف عن الشمس وأخرجه من الغطاء واتركه يبرد؛ لا تشحنه وهو ساخن.';
  }

  @override
  String get tipLow =>
      'البطارية منخفضة. تفريغ البطارية إلى 0٪ بشكل متكرر يقصّر عمرها.';

  @override
  String get tip2080 =>
      'لإطالة عمر البطارية، حافظ على الشحن بين 20٪ و80٪ قدر الإمكان.';

  @override
  String get tipCharger =>
      'استخدم شاحنًا أصليًا أو معتمدًا؛ ولا تشحن الهاتف تحت الوسادة أبدًا.';

  @override
  String hwLoadError(String error) {
    return 'تعذّرت قراءة المعلومات: $error';
  }

  @override
  String get hwEmulator => 'محاكي';

  @override
  String get hwSimulator => 'محاكي';

  @override
  String get hwSystem => 'النظام';

  @override
  String get hwAndroidVersion => 'إصدار Android';

  @override
  String get hwApiLevel => 'مستوى API';

  @override
  String get hwSecurityPatch => 'تصحيح الأمان';

  @override
  String get hwKernel => 'النواة';

  @override
  String get hwBuild => 'رقم الإصدار';

  @override
  String get hwUptime => 'مدة التشغيل';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days ي $hours س';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get hwProcessor => 'المعالج';

  @override
  String get hwChipset => 'شريحة المعالج';

  @override
  String get hwHardwareCode => 'رمز العتاد';

  @override
  String get hwCores => 'الأنوية';

  @override
  String get hwMaxFreq => 'أقصى تردد';

  @override
  String get hwArch => 'البنية';

  @override
  String get hwRam => 'الذاكرة العشوائية';

  @override
  String get hwStorage => 'التخزين';

  @override
  String hwUsed(String amount) {
    return 'المستخدم $amount';
  }

  @override
  String hwTotal(String amount) {
    return 'الإجمالي $amount';
  }

  @override
  String get hwScreen => 'الشاشة';

  @override
  String get hwResolution => 'الدقة';

  @override
  String get hwSizeApprox => 'الحجم (تقريبًا)';

  @override
  String get hwDensity => 'الكثافة';

  @override
  String get hwRefresh => 'معدل التحديث';

  @override
  String get hwFeatures => 'ميزات العتاد';

  @override
  String hwSensors(int count) {
    return 'المستشعرات ($count)';
  }

  @override
  String get hwInfo =>
      'تُقرأ القيم من نظام تشغيل الجهاز. بعض الشركات المصنّعة لا تشارك معلومات الشريحة أو التردد.';

  @override
  String get hwVersion => 'الإصدار';

  @override
  String get hwDeviceName => 'اسم الجهاز';

  @override
  String get hwModelCode => 'رمز الطراز';

  @override
  String get featMobile => 'شبكة الجوال';

  @override
  String get featFingerprint => 'البصمة';

  @override
  String get featFace => 'فتح القفل بالوجه';

  @override
  String get featFlash => 'الفلاش';

  @override
  String get featFrontCamera => 'الكاميرا الأمامية';

  @override
  String get featBarometer => 'مقياس الضغط';

  @override
  String get featStepCounter => 'عدّاد الخطوات';

  @override
  String get featHeartRate => 'مستشعر النبض';

  @override
  String get featIr => 'الأشعة تحت الحمراء';

  @override
  String get featCompass => 'البوصلة';

  @override
  String get rootScanning => 'جارٍ فحص الجهاز…';

  @override
  String get rootEmulatorInfo =>
      'يعمل التطبيق على محاكي. غالبًا ما تأتي المحاكيات بإعدادات اختبار، لذا فإن بعض التحذيرات أمر طبيعي.';

  @override
  String get rootChecksTitle => 'الفحوصات المنفّذة';

  @override
  String get rootRescan => 'افحص مجددًا';

  @override
  String rootSummary(int count, int found) {
    return 'الفحوصات: $count · التحذيرات: $found';
  }

  @override
  String get checkFound => 'موجود';

  @override
  String get checkClean => 'سليم';

  @override
  String get rootCleanTitle => 'لم يتم العثور على روت';

  @override
  String get rootWarnTitle => 'لا يوجد روت، لكن انتبه';

  @override
  String get rootDetectedTitle => 'تم اكتشاف روت';

  @override
  String get verdictCleanSub => 'يبدو جهازك أصليًا وآمنًا.';

  @override
  String get verdictWarnSub =>
      'لا توجد علامة واضحة على الروت، لكن بعض إعدادات الأمان تغيّرت.';

  @override
  String get verdictDetectedSub =>
      'يبدو أن قيود الأمان في هذا الجهاز قد أُزيلت.';

  @override
  String get rootInfoAndroid =>
      'الروت يعني صلاحيات مسؤول كاملة في Android. على الأجهزة المروّتة قد لا تعمل تطبيقات البنوك وGoogle Wallet وبعض الألعاب، ويمكن للبرامج الضارة أن تُحدث ضررًا أكبر. لا يمكن دائمًا اكتشاف الروت المخفي بأدوات مثل Magisk DenyList.';

  @override
  String get chkSuBinaryT => 'ملف su';

  @override
  String get chkSuBinaryD => 'تم البحث في النظام عن ملف su لرفع الصلاحيات.';

  @override
  String get chkWhichSuT => 'أمر su';

  @override
  String get chkWhichSuD => 'تمت تجربة ما إذا كان يمكن تشغيل الأمر \"su\".';

  @override
  String get chkTracesT => 'آثار Magisk / KernelSU';

  @override
  String get chkTracesD => 'تم البحث عن مجلدات تتركها أدوات الروت.';

  @override
  String get chkAppsT => 'تطبيق إدارة الروت';

  @override
  String get chkAppsD => 'تم البحث عن تطبيقات مثل Magisk وKernelSU وSuperSU.';

  @override
  String get chkTestKeysT => 'نظام موقّع بمفاتيح اختبار';

  @override
  String get chkTestKeysD => 'هل النظام موقّع بمفاتيح غير رسمية؟';

  @override
  String get chkPropsT => 'إعدادات نظام غير آمنة';

  @override
  String get chkPropsD => 'إعدادات النظام debuggable وsecure.';

  @override
  String get chkSystemRwT => 'قسم النظام قابل للكتابة';

  @override
  String get chkSystemRwD => 'هل قسم النظام مركّب بصلاحية الكتابة؟';

  @override
  String get chkBootloaderT => 'قفل محمّل الإقلاع';

  @override
  String get chkBootloaderD => 'هل محمّل الإقلاع مفتوح؟ (شرط مسبق للروت.)';
}
