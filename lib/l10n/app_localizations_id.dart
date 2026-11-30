// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Uji, bersihkan, dan rawat perangkat Anda.';

  @override
  String get ready => 'Siap';

  @override
  String get start => 'Mulai';

  @override
  String get stop => 'Berhenti';

  @override
  String get cancel => 'Batal';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Mengerti';

  @override
  String get waitingData => 'Menunggu data…';

  @override
  String get on => 'Aktif';

  @override
  String get off => 'Nonaktif';

  @override
  String get unknown => 'Tidak diketahui';

  @override
  String secondsShort(int n) {
    return '$n dtk';
  }

  @override
  String percent(int n) {
    return '$n%';
  }

  @override
  String minutesShort(int n) {
    return '$n mnt';
  }

  @override
  String get toolSpeakerTitle => 'Pembersih Speaker';

  @override
  String get toolSpeakerSub => 'Keluarkan air dan debu dengan suara';

  @override
  String get toolPixelTitle => 'Perbaikan Piksel';

  @override
  String get toolPixelSub => 'Hidupkan piksel macet dengan siklus warna';

  @override
  String get toolScreenTitle => 'Tes Layar';

  @override
  String get toolScreenSub => 'Cek sentuhan dan piksel mati';

  @override
  String get toolCameraTitle => 'Tes Kamera';

  @override
  String get toolCameraSub => 'Kamera depan/belakang dan lensa';

  @override
  String get toolMicTitle => 'Tes Mikrofon';

  @override
  String get toolMicSub => 'Rekam, putar ulang, lihat level suara';

  @override
  String get toolPortTitle => 'Pembersih Port Pengisian';

  @override
  String get toolPortSub => 'Getaran + suara frekuensi rendah';

  @override
  String get toolVibrationTitle => 'Tes Getaran';

  @override
  String get toolVibrationSub => 'Coba motor getar';

  @override
  String get toolSensorTitle => 'Tes Sensor';

  @override
  String get toolSensorSub => 'Akselerometer, giroskop, kompas, sidik jari';

  @override
  String get toolBatteryTitle => 'Status Baterai';

  @override
  String get toolBatterySub => 'Level, kesehatan, suhu';

  @override
  String get toolHardwareTitle => 'Info Perangkat Keras';

  @override
  String get toolHardwareSub => 'Prosesor, RAM, penyimpanan, layar';

  @override
  String get toolRootTitle => 'Cek Root';

  @override
  String get toolRootSub => 'Pindai keamanan perangkat';

  @override
  String get flashWarningTitle => 'Peringatan fotosensitivitas';

  @override
  String get flashWarningBody =>
      'Alat ini menampilkan warna yang berkedip cepat. Jangan gunakan jika Anda memiliki riwayat epilepsi fotosensitif. Hindari menatap layar secara langsung saat alat berjalan.';

  @override
  String get speakerModeStandard => 'Standar · 165 Hz';

  @override
  String get speakerModeIntense => 'Intens · Sapuan';

  @override
  String get speakerStart => 'Mulai Pembersihan';

  @override
  String get speakerDone => 'Pembersihan selesai. Ulangi 2–3 kali jika perlu.';

  @override
  String get speakerInfo =>
      'Naikkan volume maksimal dan pegang ponsel dengan speaker menghadap ke bawah. Getaran frekuensi rendah membantu mendorong air dan debu keluar dari speaker. Lepaskan headphone.';

  @override
  String get pixelInfo =>
      'Piksel macet (titik yang selalu satu warna) terkadang bisa hidup kembali dengan perubahan warna cepat. Piksel \"mati\" yang hitam total biasanya kerusakan perangkat keras dan tidak bisa diperbaiki dengan perangkat lunak. Gunakan Tes Layar terlebih dahulu untuk menemukan piksel yang rusak.';

  @override
  String get pixelDuration => 'Durasi';

  @override
  String get pixelMethod => 'Metode';

  @override
  String get pixelCycleTitle => 'Siklus warna';

  @override
  String get pixelCycleSub =>
      'Seluruh layar berganti antara merah, hijau, biru, putih, dan hitam';

  @override
  String get pixelNoiseTitle => 'Derau';

  @override
  String get pixelNoiseSub => 'Blok warna acak di setiap bingkai';

  @override
  String get pixelStart => 'Mulai Perbaikan';

  @override
  String get pixelTapToStop => 'Ketuk layar untuk berhenti.';

  @override
  String pixelRunning(String time) {
    return '$time · ketuk untuk berhenti';
  }

  @override
  String get screenTouchTitle => 'Tes Sentuhan';

  @override
  String get screenTouchSub =>
      'Geser jari Anda di atas setiap kotak. Kotak yang tidak berubah hijau berarti layar sentuh tidak merespons di area itu.';

  @override
  String get screenDeadPixelTitle => 'Tes Piksel Mati / Macet';

  @override
  String get screenDeadPixelSub =>
      'Layar diisi warna polos satu per satu. Cari titik dengan warna berbeda. Ketuk untuk lanjut ke warna berikutnya.';

  @override
  String get screenGradientTitle => 'Gradasi Warna';

  @override
  String get screenGradientSub =>
      'Periksa pita warna dan rona yang tidak merata.';

  @override
  String get screenInfo =>
      'Masalah lebih mudah terlihat dengan kecerahan maksimal di ruangan gelap.';

  @override
  String get touchDoneTitle => 'Layar sentuh berfungsi';

  @override
  String get touchDoneBody => 'Semua area layar mendeteksi sentuhan Anda.';

  @override
  String get colorBlack => 'Hitam';

  @override
  String get colorWhite => 'Putih';

  @override
  String get colorRed => 'Merah';

  @override
  String get colorGreen => 'Hijau';

  @override
  String get colorBlue => 'Biru';

  @override
  String get colorGray => 'Abu-abu';

  @override
  String get cameraNotFound =>
      'Tidak ada kamera yang ditemukan di perangkat ini.';

  @override
  String get cameraPermissionDenied =>
      'Izin kamera tidak diberikan. Anda dapat mengizinkannya di Setelan > Aplikasi.';

  @override
  String cameraOpenError(String error) {
    return 'Tidak dapat membuka kamera: $error';
  }

  @override
  String get cameraFront => 'Kamera depan';

  @override
  String get cameraBack => 'Kamera belakang';

  @override
  String get cameraExternal => 'Kamera eksternal';

  @override
  String get cameraNoFlash => 'Kamera ini tidak memiliki flash.';

  @override
  String get flashTest => 'Uji Flash';

  @override
  String get flashOff => 'Matikan Flash';

  @override
  String get cameraInfo =>
      'Jika gambar buram atau berkabut, lap lensa dengan kain mikrofiber dengan gerakan melingkar. Tisu dan kaus dapat menggores lensa. Jika noda tetap ada setelah dibersihkan, mungkin ada kelembapan di dalam atau kerusakan.';

  @override
  String get micPermission =>
      'Izin mikrofon diperlukan. Anda dapat mengizinkannya di Setelan.';

  @override
  String micIdle(int seconds) {
    return 'Rekam klip $seconds detik lalu putar ulang.';
  }

  @override
  String micRecording(int seconds) {
    return 'Merekam… $seconds dtk';
  }

  @override
  String get micRecorded =>
      'Rekaman siap. Dengarkan untuk memeriksa kejernihan.';

  @override
  String get micPlaying => 'Memutar…';

  @override
  String get micStartRecording => 'Mulai Merekam';

  @override
  String get micRecordAgain => 'Rekam Ulang';

  @override
  String get micStopRecording => 'Hentikan Rekaman';

  @override
  String get micListen => 'Putar Rekaman';

  @override
  String get micVerdictLow =>
      'Suara yang terdeteksi sangat kecil. Lubang mikrofon mungkin tersumbat; bersihkan perlahan dengan sikat lembut lalu coba lagi.';

  @override
  String get micVerdictMedium =>
      'Mikrofon berfungsi, tetapi levelnya agak rendah.';

  @override
  String get micVerdictGood => 'Mikrofon menangkap suara dengan jelas.';

  @override
  String get micInfo =>
      'Pegang ponsel pada jarak bicara normal dan berbicaralah. Rekaman tetap di perangkat Anda dan tidak pernah diunggah.';

  @override
  String portRunning(int seconds) {
    return 'Menerapkan getaran… $seconds dtk';
  }

  @override
  String get portInfo =>
      'Pegang ponsel dengan port menghadap ke bawah. Getaran membantu melepaskan debu dan tetesan air. Untuk serat dan kotoran yang menempel, matikan ponsel lalu bersihkan port perlahan dengan tusuk gigi plastik atau sikat kering yang lembut. Jangan pernah gunakan benda logam atau cairan.';

  @override
  String get portWetInfo =>
      'Jika port basah, tunggu setidaknya 30 menit hingga kering sebelum mengisi daya.';

  @override
  String get vibNoVibrator =>
      'Motor getar tidak terdeteksi atau getaran dimatikan.';

  @override
  String get vibBasicTests => 'Tes dasar';

  @override
  String get vibShort => 'Getaran singkat';

  @override
  String get vibLong => 'Getaran panjang (2 dtk)';

  @override
  String get vibHeartbeat => 'Pola detak jantung';

  @override
  String get vibSos => 'Pola SOS';

  @override
  String get vibSuccess => 'Notifikasi berhasil';

  @override
  String get vibStrength => 'Kekuatan getaran';

  @override
  String get vibStrengthHint =>
      'Bergetar dengan kekuatan yang dipilih saat Anda melepaskan penggeser.';

  @override
  String get vibInfo =>
      'Jika getaran lemah, berderak, atau tidak ada, periksa dulu mode senyap dan opsi getaran di setelan aksesibilitas. Jika setelan sudah benar, motor getar mungkin rusak.';

  @override
  String get sensorUnavailable => 'Sensor ini tidak tersedia di perangkat ini.';

  @override
  String get compass => 'Kompas';

  @override
  String get compassUnavailable =>
      'Perangkat ini tidak memiliki sensor magnetik (kompas).';

  @override
  String get compassHint =>
      'Pegang ponsel secara datar. Jika melenceng, kalibrasi dengan menggerakkan ponsel membentuk angka 8.';

  @override
  String get compassDirections => 'U,TL,T,TG,S,BD,B,BL';

  @override
  String get accelerometer => 'Akselerometer';

  @override
  String get gyroscope => 'Giroskop';

  @override
  String get magnetometer => 'Magnetometer';

  @override
  String get total => 'Total';

  @override
  String get biometricTitle => 'Sidik jari / Pengenalan wajah';

  @override
  String get biometricTest => 'Uji Sensor Biometrik';

  @override
  String get biometricWaiting => 'Menunggu…';

  @override
  String get biometricNone =>
      'Tidak ada sidik jari atau wajah yang terdaftar. Tambahkan kunci biometrik di setelan perangkat lalu coba lagi.';

  @override
  String get biometricReason => 'Autentikasi untuk menguji sensor biometrik';

  @override
  String biometricSuccess(String types) {
    return 'Berhasil. Sensor berfungsi ($types).';
  }

  @override
  String get biometricFailed => 'Autentikasi tidak selesai. Silakan coba lagi.';

  @override
  String biometricError(String error) {
    return 'Tidak dapat memulai tes: $error';
  }

  @override
  String get bioFingerprint => 'sidik jari';

  @override
  String get bioFace => 'pengenalan wajah';

  @override
  String get bioIris => 'iris';

  @override
  String get bioGeneric => 'biometrik';

  @override
  String get sensorInfo =>
      'Saat ponsel diam di atas meja, total akselerometer seharusnya sekitar 9,8 m/s² dan nilai giroskop mendekati 0. Jika nilainya tidak berubah saat ponsel diputar, sensor mungkin rusak.';

  @override
  String get batteryCharging => 'Mengisi daya';

  @override
  String get batteryFull => 'Penuh';

  @override
  String get batteryDischarging => 'Tidak mengisi daya';

  @override
  String get batteryNotCharging => 'Tercolok, tidak mengisi';

  @override
  String get batteryDetails => 'Detail';

  @override
  String get batteryStatus => 'Status';

  @override
  String get batterySaver => 'Penghemat baterai';

  @override
  String get batteryHealth => 'Kesehatan baterai';

  @override
  String get healthGood => 'Baik';

  @override
  String get healthOverheat => 'Terlalu panas';

  @override
  String get healthDead => 'Rusak (ganti)';

  @override
  String get healthOverVoltage => 'Tegangan berlebih';

  @override
  String get healthCold => 'Terlalu dingin';

  @override
  String get healthFailure => 'Gagal';

  @override
  String get powerSource => 'Sumber daya';

  @override
  String get plugAc => 'Adaptor dinding';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Nirkabel';

  @override
  String get plugNone => 'Tidak tercolok';

  @override
  String get temperature => 'Suhu';

  @override
  String get voltage => 'Tegangan';

  @override
  String get current => 'Arus';

  @override
  String get technology => 'Teknologi';

  @override
  String get batteryIosInfo =>
      'iOS tidak membagikan persentase kesehatan baterai kepada aplikasi. Untuk melihatnya: Pengaturan > Baterai > Kesehatan & Pengisian Baterai.';

  @override
  String get tips => 'Tips';

  @override
  String tipHot(String temp) {
    return 'Baterai panas ($temp°C). Jauhkan ponsel dari sinar matahari, lepas casingnya, dan biarkan dingin; jangan diisi saat panas.';
  }

  @override
  String get tipLow =>
      'Baterai lemah. Sering menghabiskan baterai hingga 0% memperpendek umurnya.';

  @override
  String get tip2080 =>
      'Agar baterai lebih awet, jaga daya antara 20% dan 80% bila memungkinkan.';

  @override
  String get tipCharger =>
      'Gunakan pengisi daya asli atau bersertifikat; jangan pernah mengisi ponsel di bawah bantal.';

  @override
  String hwLoadError(String error) {
    return 'Tidak dapat membaca informasi: $error';
  }

  @override
  String get hwEmulator => 'Emulator';

  @override
  String get hwSimulator => 'Simulator';

  @override
  String get hwSystem => 'Sistem';

  @override
  String get hwAndroidVersion => 'Versi Android';

  @override
  String get hwApiLevel => 'Level API';

  @override
  String get hwSecurityPatch => 'Patch keamanan';

  @override
  String get hwKernel => 'Kernel';

  @override
  String get hwBuild => 'Nomor build';

  @override
  String get hwUptime => 'Waktu aktif';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days h $hours j';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours j $minutes mnt';
  }

  @override
  String get hwProcessor => 'Prosesor';

  @override
  String get hwChipset => 'Chipset';

  @override
  String get hwHardwareCode => 'Kode perangkat keras';

  @override
  String get hwCores => 'Inti';

  @override
  String get hwMaxFreq => 'Frekuensi maks.';

  @override
  String get hwArch => 'Arsitektur';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Penyimpanan';

  @override
  String hwUsed(String amount) {
    return '$amount terpakai';
  }

  @override
  String hwTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String get hwScreen => 'Layar';

  @override
  String get hwResolution => 'Resolusi';

  @override
  String get hwSizeApprox => 'Ukuran (perkiraan)';

  @override
  String get hwDensity => 'Kerapatan';

  @override
  String get hwRefresh => 'Kecepatan refresh';

  @override
  String get hwFeatures => 'Fitur perangkat keras';

  @override
  String hwSensors(int count) {
    return 'Sensor ($count)';
  }

  @override
  String get hwInfo =>
      'Nilai dibaca dari sistem operasi perangkat. Beberapa produsen tidak membagikan info chipset atau frekuensi.';

  @override
  String get hwVersion => 'Versi';

  @override
  String get hwDeviceName => 'Nama perangkat';

  @override
  String get hwModelCode => 'Kode model';

  @override
  String get featMobile => 'Jaringan seluler';

  @override
  String get featFingerprint => 'Sidik jari';

  @override
  String get featFace => 'Buka dengan wajah';

  @override
  String get featFlash => 'Flash';

  @override
  String get featFrontCamera => 'Kamera depan';

  @override
  String get featBarometer => 'Barometer';

  @override
  String get featStepCounter => 'Penghitung langkah';

  @override
  String get featHeartRate => 'Sensor detak jantung';

  @override
  String get featIr => 'Inframerah (IR)';

  @override
  String get featCompass => 'Kompas';

  @override
  String get rootScanning => 'Memindai perangkat…';

  @override
  String get rootEmulatorInfo =>
      'Aplikasi berjalan di emulator. Emulator sering dilengkapi setelan uji, jadi beberapa peringatan adalah hal wajar.';

  @override
  String get rootChecksTitle => 'Pemeriksaan yang dilakukan';

  @override
  String get rootRescan => 'Pindai Ulang';

  @override
  String rootSummary(int count, int found) {
    return 'Pemeriksaan: $count · Peringatan: $found';
  }

  @override
  String get checkFound => 'Ditemukan';

  @override
  String get checkClean => 'Bersih';

  @override
  String get rootCleanTitle => 'Root tidak ditemukan';

  @override
  String get rootWarnTitle => 'Tanpa root, tapi hati-hati';

  @override
  String get rootDetectedTitle => 'Root terdeteksi';

  @override
  String get verdictCleanSub => 'Perangkat Anda tampak asli dan aman.';

  @override
  String get verdictWarnSub =>
      'Tidak ada tanda root yang jelas, tetapi beberapa setelan keamanan telah diubah.';

  @override
  String get verdictDetectedSub =>
      'Pembatasan keamanan perangkat ini tampaknya telah dihapus.';

  @override
  String get rootInfoAndroid =>
      'Root berarti akses administrator penuh di Android. Di perangkat yang di-root, aplikasi bank, Google Wallet, dan beberapa game mungkin tidak berfungsi, dan malware dapat menimbulkan kerusakan lebih besar. Root yang disembunyikan dengan alat seperti Magisk DenyList tidak selalu dapat terdeteksi.';

  @override
  String get chkSuBinaryT => 'File su';

  @override
  String get chkSuBinaryD =>
      'Sistem dipindai untuk mencari file su peningkat hak akses.';

  @override
  String get chkWhichSuT => 'Perintah su';

  @override
  String get chkWhichSuD => 'Diuji apakah perintah \"su\" dapat dijalankan.';

  @override
  String get chkTracesT => 'Jejak Magisk / KernelSU';

  @override
  String get chkTracesD => 'Mencari folder yang ditinggalkan alat root.';

  @override
  String get chkAppsT => 'Aplikasi pengelola root';

  @override
  String get chkAppsD =>
      'Mencari aplikasi seperti Magisk, KernelSU, dan SuperSU.';

  @override
  String get chkTestKeysT => 'Sistem bertanda tangan kunci uji';

  @override
  String get chkTestKeysD =>
      'Apakah sistem ditandatangani dengan kunci tidak resmi?';

  @override
  String get chkPropsT => 'Setelan sistem tidak aman';

  @override
  String get chkPropsD => 'Setelan sistem debuggable dan secure.';

  @override
  String get chkSystemRwT => 'Partisi sistem dapat ditulis';

  @override
  String get chkSystemRwD => 'Apakah partisi sistem dipasang dalam mode tulis?';

  @override
  String get chkBootloaderT => 'Kunci bootloader';

  @override
  String get chkBootloaderD =>
      'Apakah bootloader tidak terkunci? (Syarat untuk root.)';
}
