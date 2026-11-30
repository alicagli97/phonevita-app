// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Cihazını test et, temizle, bakımını yap.';

  @override
  String get ready => 'Hazır';

  @override
  String get start => 'Başlat';

  @override
  String get stop => 'Durdur';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get ok => 'Tamam';

  @override
  String get gotIt => 'Anladım';

  @override
  String get waitingData => 'Veri bekleniyor…';

  @override
  String get on => 'Açık';

  @override
  String get off => 'Kapalı';

  @override
  String get unknown => 'Bilinmiyor';

  @override
  String secondsShort(int n) {
    return '$n sn';
  }

  @override
  String percent(int n) {
    return '%$n';
  }

  @override
  String minutesShort(int n) {
    return '$n dk';
  }

  @override
  String get toolSpeakerTitle => 'Hoparlör Temizleyici';

  @override
  String get toolSpeakerSub => 'Ses titreşimiyle su ve toz atma';

  @override
  String get toolPixelTitle => 'Piksel Onarımı';

  @override
  String get toolPixelSub => 'Takılı pikselleri renk döngüsüyle çalıştır';

  @override
  String get toolScreenTitle => 'Ekran Testi';

  @override
  String get toolScreenSub => 'Dokunmatik ve ölü piksel kontrolü';

  @override
  String get toolCameraTitle => 'Kamera Testi';

  @override
  String get toolCameraSub => 'Ön/arka kamera ve lens kontrolü';

  @override
  String get toolMicTitle => 'Mikrofon Testi';

  @override
  String get toolMicSub => 'Kaydet, dinle, ses seviyesini gör';

  @override
  String get toolPortTitle => 'Şarj Portu Temizleyici';

  @override
  String get toolPortSub => 'Titreşim + düşük frekanslı ses';

  @override
  String get toolVibrationTitle => 'Titreşim Testi';

  @override
  String get toolVibrationSub => 'Titreşim motorunu dene';

  @override
  String get toolSensorTitle => 'Sensör Testi';

  @override
  String get toolSensorSub => 'İvme, jiroskop, pusula, parmak izi';

  @override
  String get toolBatteryTitle => 'Pil Durumu';

  @override
  String get toolBatterySub => 'Seviye, sağlık, sıcaklık';

  @override
  String get toolHardwareTitle => 'Donanım Bilgisi';

  @override
  String get toolHardwareSub => 'İşlemci, RAM, depolama, ekran';

  @override
  String get toolRootTitle => 'Root Kontrolü';

  @override
  String get toolRootSub => 'Cihaz güvenliğini tara';

  @override
  String get flashWarningTitle => 'Işık hassasiyeti uyarısı';

  @override
  String get flashWarningBody =>
      'Bu araç ekranda hızlı yanıp sönen renkler gösterir. Işığa duyarlı epilepsi geçmişiniz varsa kullanmayın. Çalışırken ekrana doğrudan bakmayın.';

  @override
  String get speakerModeStandard => 'Standart · 165 Hz';

  @override
  String get speakerModeIntense => 'Yoğun · Tarama';

  @override
  String get speakerStart => 'Temizlemeyi Başlat';

  @override
  String get speakerDone =>
      'Temizlik tamamlandı. Gerekirse 2-3 kez tekrarlayın.';

  @override
  String get speakerInfo =>
      'Ses seviyesini sonuna kadar açın ve telefonu hoparlör aşağı bakacak şekilde tutun. Düşük frekanslı titreşim hoparlör zarındaki suyun ve tozun dışarı atılmasına yardımcı olur. Kulaklık bağlıysa çıkarın.';

  @override
  String get pixelInfo =>
      'Takılı pikseller (sürekli tek renkte yanan noktalar) hızlı renk değişimiyle tekrar çalışabilir. Tamamen siyah \"ölü\" pikseller genellikle donanım arızasıdır ve yazılımla düzelmez. Önce Ekran Testi ile sorunlu pikseli bulun.';

  @override
  String get pixelDuration => 'Süre';

  @override
  String get pixelMethod => 'Yöntem';

  @override
  String get pixelCycleTitle => 'Renk döngüsü';

  @override
  String get pixelCycleSub =>
      'Tüm ekran kırmızı, yeşil, mavi, beyaz ve siyah arasında geçer';

  @override
  String get pixelNoiseTitle => 'Gürültü (noise)';

  @override
  String get pixelNoiseSub => 'Her karede rastgele renkli bloklar';

  @override
  String get pixelStart => 'Onarımı Başlat';

  @override
  String get pixelTapToStop => 'Durdurmak için ekrana dokunun.';

  @override
  String pixelRunning(String time) {
    return '$time · durdurmak için dokun';
  }

  @override
  String get screenTouchTitle => 'Dokunmatik Testi';

  @override
  String get screenTouchSub =>
      'Parmağınızı tüm karelerin üzerinden geçirin. Boyanmayan kare, o bölgede dokunmatiğin algılamadığını gösterir.';

  @override
  String get screenDeadPixelTitle => 'Ölü / Takılı Piksel Testi';

  @override
  String get screenDeadPixelSub =>
      'Ekran sırayla düz renklerle dolar. Farklı renkte kalan noktaları arayın. Sonraki renge geçmek için dokunun.';

  @override
  String get screenGradientTitle => 'Renk Geçişi (Gradyan)';

  @override
  String get screenGradientSub =>
      'Renk bantlaşmasını ve ekran tonundaki lekeleri kontrol edin.';

  @override
  String get screenInfo =>
      'Testleri ekran parlaklığı en yüksekteyken ve karanlık bir ortamda yapmak sorunları görmeyi kolaylaştırır.';

  @override
  String get touchDoneTitle => 'Dokunmatik sorunsuz';

  @override
  String get touchDoneBody => 'Ekranın tüm bölgeleri dokunuşu algıladı.';

  @override
  String get colorBlack => 'Siyah';

  @override
  String get colorWhite => 'Beyaz';

  @override
  String get colorRed => 'Kırmızı';

  @override
  String get colorGreen => 'Yeşil';

  @override
  String get colorBlue => 'Mavi';

  @override
  String get colorGray => 'Gri';

  @override
  String get cameraNotFound => 'Bu cihazda kamera bulunamadı.';

  @override
  String get cameraPermissionDenied =>
      'Kamera izni verilmedi. Ayarlar > Uygulamalar bölümünden izin verebilirsiniz.';

  @override
  String cameraOpenError(String error) {
    return 'Kamera açılamadı: $error';
  }

  @override
  String get cameraFront => 'Ön kamera';

  @override
  String get cameraBack => 'Arka kamera';

  @override
  String get cameraExternal => 'Harici kamera';

  @override
  String get cameraNoFlash => 'Bu kamerada flaş yok.';

  @override
  String get flashTest => 'Flaşı Test Et';

  @override
  String get flashOff => 'Flaşı Kapat';

  @override
  String get cameraInfo =>
      'Görüntü bulanık veya puslu ise lensi mikrofiber bezle, dairesel hareketlerle silin. Kâğıt havlu ve tişört lensi çizebilir. Lekeler silindikten sonra da kalıyorsa iç yüzeyde nem veya arıza olabilir.';

  @override
  String get micPermission =>
      'Mikrofon izni gerekli. Ayarlardan izin verebilirsiniz.';

  @override
  String micIdle(int seconds) {
    return '$seconds saniyelik bir kayıt alın ve geri dinleyin.';
  }

  @override
  String micRecording(int seconds) {
    return 'Kaydediliyor… $seconds sn';
  }

  @override
  String get micRecorded => 'Kayıt hazır. Dinleyerek netliği kontrol edin.';

  @override
  String get micPlaying => 'Çalınıyor…';

  @override
  String get micStartRecording => 'Kaydı Başlat';

  @override
  String get micRecordAgain => 'Yeniden Kaydet';

  @override
  String get micStopRecording => 'Kaydı Durdur';

  @override
  String get micListen => 'Kaydı Dinle';

  @override
  String get micVerdictLow =>
      'Ses çok düşük algılandı. Mikrofon deliği tıkalı olabilir; yumuşak bir fırçayla temizleyip tekrar deneyin.';

  @override
  String get micVerdictMedium =>
      'Mikrofon çalışıyor ancak ses seviyesi biraz düşük.';

  @override
  String get micVerdictGood => 'Mikrofon sesi net algılıyor.';

  @override
  String get micInfo =>
      'Telefonu normal konuşma mesafesinde tutup konuşun. Kayıt yalnızca cihazınızda tutulur ve hiçbir yere gönderilmez.';

  @override
  String portRunning(int seconds) {
    return 'Titreşim uygulanıyor… $seconds sn';
  }

  @override
  String get portInfo =>
      'Telefonu port aşağı bakacak şekilde tutun. Titreşim gevşek toz ve su damlacıklarını yerinden oynatmaya yardımcı olur. Sıkışmış tüy ve kir için telefonu kapatıp portu plastik bir kürdan veya kuru, yumuşak bir fırçayla nazikçe temizleyin. Metal cisim ve sıvı kullanmayın.';

  @override
  String get portWetInfo =>
      'Port ıslaksa şarja takmadan önce en az 30 dakika kurumasını bekleyin.';

  @override
  String get vibNoVibrator =>
      'Bu cihazda titreşim motoru algılanamadı veya titreşim kapalı.';

  @override
  String get vibBasicTests => 'Temel testler';

  @override
  String get vibShort => 'Kısa titreşim';

  @override
  String get vibLong => 'Uzun titreşim (2 sn)';

  @override
  String get vibHeartbeat => 'Kalp atışı deseni';

  @override
  String get vibSos => 'SOS deseni';

  @override
  String get vibSuccess => 'Başarı bildirimi';

  @override
  String get vibStrength => 'Titreşim gücü';

  @override
  String get vibStrengthHint =>
      'Kaydırıcıyı bıraktığınızda seçilen güçte titreşir.';

  @override
  String get vibInfo =>
      'Titreşim zayıf, tıkırtılı veya hiç yoksa önce sessiz mod ve erişilebilirlik ayarlarındaki titreşim seçeneklerini kontrol edin. Ayarlar doğruysa titreşim motoru arızalı olabilir.';

  @override
  String get sensorUnavailable => 'Bu sensör cihazda yok.';

  @override
  String get compass => 'Pusula';

  @override
  String get compassUnavailable => 'Manyetik sensör (pusula) cihazda yok.';

  @override
  String get compassHint =>
      'Telefonu düz tutun. Sapma varsa telefonu havada 8 çizerek kalibre edin.';

  @override
  String get compassDirections => 'K,KD,D,GD,G,GB,B,KB';

  @override
  String get accelerometer => 'İvmeölçer';

  @override
  String get gyroscope => 'Jiroskop';

  @override
  String get magnetometer => 'Manyetometre';

  @override
  String get total => 'Toplam';

  @override
  String get biometricTitle => 'Parmak izi / Yüz tanıma';

  @override
  String get biometricTest => 'Biyometrik Sensörü Test Et';

  @override
  String get biometricWaiting => 'Bekleniyor…';

  @override
  String get biometricNone =>
      'Kayıtlı parmak izi / yüz tanıma bulunamadı. Cihaz ayarlarından biyometrik kilit ekleyip tekrar deneyin.';

  @override
  String get biometricReason => 'Biyometrik sensörü test etmek için doğrulayın';

  @override
  String biometricSuccess(String types) {
    return 'Başarılı. Sensör çalışıyor ($types).';
  }

  @override
  String get biometricFailed => 'Doğrulama tamamlanmadı. Tekrar deneyin.';

  @override
  String biometricError(String error) {
    return 'Test başlatılamadı: $error';
  }

  @override
  String get bioFingerprint => 'parmak izi';

  @override
  String get bioFace => 'yüz tanıma';

  @override
  String get bioIris => 'iris';

  @override
  String get bioGeneric => 'biyometrik';

  @override
  String get sensorInfo =>
      'Telefon masada dururken ivmeölçerin toplamı yaklaşık 9,8 m/s² ve jiroskop değerleri 0\'a yakın olmalıdır. Telefonu döndürdüğünüzde değerler değişmiyorsa sensör arızalı olabilir.';

  @override
  String get batteryCharging => 'Şarj oluyor';

  @override
  String get batteryFull => 'Dolu';

  @override
  String get batteryDischarging => 'Şarjda değil';

  @override
  String get batteryNotCharging => 'Takılı, şarj olmuyor';

  @override
  String get batteryDetails => 'Ayrıntılar';

  @override
  String get batteryStatus => 'Durum';

  @override
  String get batterySaver => 'Güç tasarrufu';

  @override
  String get batteryHealth => 'Pil sağlığı';

  @override
  String get healthGood => 'İyi';

  @override
  String get healthOverheat => 'Aşırı ısınmış';

  @override
  String get healthDead => 'Ölü (değişmeli)';

  @override
  String get healthOverVoltage => 'Aşırı voltaj';

  @override
  String get healthCold => 'Çok soğuk';

  @override
  String get healthFailure => 'Arıza';

  @override
  String get powerSource => 'Güç kaynağı';

  @override
  String get plugAc => 'Duvar adaptörü';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Kablosuz';

  @override
  String get plugNone => 'Takılı değil';

  @override
  String get temperature => 'Sıcaklık';

  @override
  String get voltage => 'Voltaj';

  @override
  String get current => 'Anlık akım';

  @override
  String get technology => 'Teknoloji';

  @override
  String get batteryIosInfo =>
      'iOS pil sağlığı yüzdesini uygulamalarla paylaşmaz. Görmek için: Ayarlar > Pil > Pil Sağlığı ve Şarj Etme.';

  @override
  String get tips => 'Öneriler';

  @override
  String tipHot(String temp) {
    return 'Pil sıcak ($temp°C). Telefonu güneşten ve kılıftan çıkarıp soğumaya bırakın; sıcakken şarj etmeyin.';
  }

  @override
  String get tipLow =>
      'Pil düşük. Pili düzenli olarak %0\'a kadar boşaltmak ömrünü kısaltır.';

  @override
  String get tip2080 =>
      'Pil ömrü için şarjı mümkün olduğunca %20 ile %80 arasında tutun.';

  @override
  String get tipCharger =>
      'Orijinal veya sertifikalı şarj aleti kullanın; telefonu yastık altında şarj etmeyin.';

  @override
  String hwLoadError(String error) {
    return 'Bilgiler okunamadı: $error';
  }

  @override
  String get hwEmulator => 'Emülatör';

  @override
  String get hwSimulator => 'Simülatör';

  @override
  String get hwSystem => 'Sistem';

  @override
  String get hwAndroidVersion => 'Android sürümü';

  @override
  String get hwApiLevel => 'API seviyesi';

  @override
  String get hwSecurityPatch => 'Güvenlik yaması';

  @override
  String get hwKernel => 'Çekirdek (kernel)';

  @override
  String get hwBuild => 'Yapı numarası';

  @override
  String get hwUptime => 'Açık kalma süresi';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days gün $hours sa';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String get hwProcessor => 'İşlemci';

  @override
  String get hwChipset => 'Yonga seti';

  @override
  String get hwHardwareCode => 'Donanım kodu';

  @override
  String get hwCores => 'Çekirdek sayısı';

  @override
  String get hwMaxFreq => 'En yüksek frekans';

  @override
  String get hwArch => 'Mimari';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Depolama';

  @override
  String hwUsed(String amount) {
    return '$amount kullanılıyor';
  }

  @override
  String hwTotal(String amount) {
    return 'Toplam $amount';
  }

  @override
  String get hwScreen => 'Ekran';

  @override
  String get hwResolution => 'Çözünürlük';

  @override
  String get hwSizeApprox => 'Boyut (yaklaşık)';

  @override
  String get hwDensity => 'Yoğunluk';

  @override
  String get hwRefresh => 'Yenileme hızı';

  @override
  String get hwFeatures => 'Donanım özellikleri';

  @override
  String hwSensors(int count) {
    return 'Sensörler ($count)';
  }

  @override
  String get hwInfo =>
      'Değerler cihazın işletim sisteminden okunur. Bazı üreticiler yonga seti veya frekans bilgisini paylaşmaz.';

  @override
  String get hwVersion => 'Sürüm';

  @override
  String get hwDeviceName => 'Cihaz adı';

  @override
  String get hwModelCode => 'Model kodu';

  @override
  String get featMobile => 'Mobil şebeke';

  @override
  String get featFingerprint => 'Parmak izi';

  @override
  String get featFace => 'Yüz tanıma';

  @override
  String get featFlash => 'Flaş';

  @override
  String get featFrontCamera => 'Ön kamera';

  @override
  String get featBarometer => 'Barometre';

  @override
  String get featStepCounter => 'Adım sayar';

  @override
  String get featHeartRate => 'Nabız sensörü';

  @override
  String get featIr => 'Kızılötesi (IR)';

  @override
  String get featCompass => 'Pusula';

  @override
  String get rootScanning => 'Cihaz taranıyor…';

  @override
  String get rootEmulatorInfo =>
      'Uygulama bir emülatörde çalışıyor. Emülatörler genellikle test amaçlı ayarlarla gelir, bu yüzden bazı uyarılar normaldir.';

  @override
  String get rootChecksTitle => 'Yapılan kontroller';

  @override
  String get rootRescan => 'Yeniden Tara';

  @override
  String rootSummary(int count, int found) {
    return 'Kontrol: $count · Uyarı: $found';
  }

  @override
  String get checkFound => 'Var';

  @override
  String get checkClean => 'Temiz';

  @override
  String get rootCleanTitle => 'Root bulunamadı';

  @override
  String get rootWarnTitle => 'Root yok, ancak dikkat';

  @override
  String get rootDetectedTitle => 'Root tespit edildi';

  @override
  String get verdictCleanSub => 'Cihazınız orijinal ve güvenli görünüyor.';

  @override
  String get verdictWarnSub =>
      'Kesin root belirtisi yok ama bazı güvenlik ayarları değiştirilmiş.';

  @override
  String get verdictDetectedSub =>
      'Bu cihazın güvenlik kısıtlamaları kaldırılmış görünüyor.';

  @override
  String get rootInfoAndroid =>
      'Root, Android\'de tam yönetici yetkisi demektir. Root\'lu cihazlarda banka uygulamaları, Google Wallet ve bazı oyunlar çalışmayabilir; kötü amaçlı yazılımlar daha fazla zarar verebilir. Magisk DenyList gibi araçlarla gizlenmiş root her zaman tespit edilemez.';

  @override
  String get chkSuBinaryT => 'su dosyası';

  @override
  String get chkSuBinaryD => 'Sistemde yetki yükseltme (su) dosyası arandı.';

  @override
  String get chkWhichSuT => 'su komutu';

  @override
  String get chkWhichSuD =>
      '\"su\" komutunun çalıştırılabilir olup olmadığı denendi.';

  @override
  String get chkTracesT => 'Magisk / KernelSU izleri';

  @override
  String get chkTracesD => 'Root araçlarının bıraktığı klasörler arandı.';

  @override
  String get chkAppsT => 'Root yönetici uygulaması';

  @override
  String get chkAppsD => 'Magisk, KernelSU, SuperSU gibi uygulamalar arandı.';

  @override
  String get chkTestKeysT => 'Test anahtarlı sistem';

  @override
  String get chkTestKeysD => 'Sistem resmi olmayan anahtarlarla imzalanmış mı?';

  @override
  String get chkPropsT => 'Güvensiz sistem ayarları';

  @override
  String get chkPropsD =>
      'Hata ayıklama (debuggable) ve güvenlik (secure) ayarları.';

  @override
  String get chkSystemRwT => 'Yazılabilir sistem bölümü';

  @override
  String get chkSystemRwD => 'Sistem bölümü değiştirilebilir şekilde bağlı mı?';

  @override
  String get chkBootloaderT => 'Bootloader kilidi';

  @override
  String get chkBootloaderD =>
      'Bootloader kilidi açık mı? (Root için ön koşuldur.)';
}
