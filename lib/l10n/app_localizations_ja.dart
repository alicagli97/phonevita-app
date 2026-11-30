// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => '端末をテスト・クリーニング・メンテナンス。';

  @override
  String get ready => '準備完了';

  @override
  String get start => '開始';

  @override
  String get stop => '停止';

  @override
  String get cancel => 'キャンセル';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => '了解';

  @override
  String get waitingData => 'データを待っています…';

  @override
  String get on => 'オン';

  @override
  String get off => 'オフ';

  @override
  String get unknown => '不明';

  @override
  String secondsShort(int n) {
    return '$n秒';
  }

  @override
  String percent(int n) {
    return '$n%';
  }

  @override
  String minutesShort(int n) {
    return '$n分';
  }

  @override
  String get toolSpeakerTitle => 'スピーカークリーナー';

  @override
  String get toolSpeakerSub => '音で水やホコリを排出';

  @override
  String get toolPixelTitle => 'ピクセル修復';

  @override
  String get toolPixelSub => '色の切り替えで固まったピクセルを修復';

  @override
  String get toolScreenTitle => '画面テスト';

  @override
  String get toolScreenSub => 'タッチとドット抜けのチェック';

  @override
  String get toolCameraTitle => 'カメラテスト';

  @override
  String get toolCameraSub => '前面/背面カメラとレンズ';

  @override
  String get toolMicTitle => 'マイクテスト';

  @override
  String get toolMicSub => '録音・再生・音量レベル';

  @override
  String get toolPortTitle => '充電ポートクリーナー';

  @override
  String get toolPortSub => '振動 + 低周波音';

  @override
  String get toolVibrationTitle => 'バイブレーションテスト';

  @override
  String get toolVibrationSub => '振動モーターを試す';

  @override
  String get toolSensorTitle => 'センサーテスト';

  @override
  String get toolSensorSub => '加速度、ジャイロ、コンパス、指紋';

  @override
  String get toolBatteryTitle => 'バッテリー状態';

  @override
  String get toolBatterySub => '残量、状態、温度';

  @override
  String get toolHardwareTitle => 'ハードウェア情報';

  @override
  String get toolHardwareSub => 'プロセッサ、RAM、ストレージ、画面';

  @override
  String get toolRootTitle => 'ルートチェック';

  @override
  String get toolRootSub => '端末のセキュリティをスキャン';

  @override
  String get flashWarningTitle => '光過敏性に関する注意';

  @override
  String get flashWarningBody =>
      'このツールは高速で点滅する色を表示します。光過敏性てんかんの既往がある場合は使用しないでください。動作中は画面を直接見ないでください。';

  @override
  String get speakerModeStandard => '標準 · 165 Hz';

  @override
  String get speakerModeIntense => '強力 · スイープ';

  @override
  String get speakerStart => 'クリーニング開始';

  @override
  String get speakerDone => 'クリーニングが完了しました。必要に応じて2〜3回繰り返してください。';

  @override
  String get speakerInfo =>
      '音量を最大にして、スピーカーを下に向けて持ってください。低周波の振動がスピーカーから水やホコリを押し出すのに役立ちます。イヤホンは外してください。';

  @override
  String get pixelInfo =>
      '固まったピクセル(常に同じ色で光る点)は、高速な色の切り替えで直ることがあります。完全に黒い「ドット抜け」は多くの場合ハードウェアの故障で、ソフトウェアでは直りません。まず画面テストで問題のピクセルを見つけてください。';

  @override
  String get pixelDuration => '時間';

  @override
  String get pixelMethod => '方法';

  @override
  String get pixelCycleTitle => 'カラーサイクル';

  @override
  String get pixelCycleSub => '画面全体が赤・緑・青・白・黒に切り替わります';

  @override
  String get pixelNoiseTitle => 'ノイズ';

  @override
  String get pixelNoiseSub => 'フレームごとにランダムな色のブロック';

  @override
  String get pixelStart => '修復開始';

  @override
  String get pixelTapToStop => '画面をタップすると停止します。';

  @override
  String pixelRunning(String time) {
    return '$time · タップで停止';
  }

  @override
  String get screenTouchTitle => 'タッチテスト';

  @override
  String get screenTouchSub =>
      'すべてのマスを指でなぞってください。緑にならないマスは、その部分のタッチが反応していないことを示します。';

  @override
  String get screenDeadPixelTitle => 'ドット抜け / 固まりテスト';

  @override
  String get screenDeadPixelSub =>
      '画面が単色で順番に塗りつぶされます。違う色の点を探してください。タップで次の色に進みます。';

  @override
  String get screenGradientTitle => 'カラーグラデーション';

  @override
  String get screenGradientSub => '色の帯や色ムラを確認します。';

  @override
  String get screenInfo => '暗い部屋で明るさを最大にすると問題を見つけやすくなります。';

  @override
  String get touchDoneTitle => 'タッチは正常です';

  @override
  String get touchDoneBody => '画面のすべての領域がタッチを検出しました。';

  @override
  String get colorBlack => '黒';

  @override
  String get colorWhite => '白';

  @override
  String get colorRed => '赤';

  @override
  String get colorGreen => '緑';

  @override
  String get colorBlue => '青';

  @override
  String get colorGray => 'グレー';

  @override
  String get cameraNotFound => 'この端末にカメラが見つかりません。';

  @override
  String get cameraPermissionDenied => 'カメラへのアクセスが許可されていません。設定 > アプリ で許可できます。';

  @override
  String cameraOpenError(String error) {
    return 'カメラを開けませんでした: $error';
  }

  @override
  String get cameraFront => '前面カメラ';

  @override
  String get cameraBack => '背面カメラ';

  @override
  String get cameraExternal => '外部カメラ';

  @override
  String get cameraNoFlash => 'このカメラにはフラッシュがありません。';

  @override
  String get flashTest => 'フラッシュをテスト';

  @override
  String get flashOff => 'フラッシュをオフ';

  @override
  String get cameraInfo =>
      '画像がぼやけたり曇ったりする場合は、マイクロファイバークロスで円を描くようにレンズを拭いてください。ペーパータオルやTシャツはレンズを傷つけることがあります。拭いても汚れが残る場合は、内部の結露や故障の可能性があります。';

  @override
  String get micPermission => 'マイクへのアクセス許可が必要です。設定で許可できます。';

  @override
  String micIdle(int seconds) {
    return '$seconds秒間録音して再生します。';
  }

  @override
  String micRecording(int seconds) {
    return '録音中… $seconds秒';
  }

  @override
  String get micRecorded => '録音できました。再生して音の明瞭さを確認してください。';

  @override
  String get micPlaying => '再生中…';

  @override
  String get micStartRecording => '録音開始';

  @override
  String get micRecordAgain => 'もう一度録音';

  @override
  String get micStopRecording => '録音を停止';

  @override
  String get micListen => '録音を再生';

  @override
  String get micVerdictLow =>
      'ほとんど音が拾えませんでした。マイクの穴が詰まっている可能性があります。柔らかいブラシでやさしく掃除して、もう一度お試しください。';

  @override
  String get micVerdictMedium => 'マイクは動作していますが、音量がやや低めです。';

  @override
  String get micVerdictGood => 'マイクは音をはっきり拾えています。';

  @override
  String get micInfo =>
      '普段の通話の距離で端末を持って話してください。録音は端末内にのみ保存され、アップロードされることはありません。';

  @override
  String portRunning(int seconds) {
    return '振動中… $seconds秒';
  }

  @override
  String get portInfo =>
      'ポートを下に向けて端末を持ってください。振動がホコリや水滴を浮かせるのに役立ちます。詰まった糸くずや汚れは、端末の電源を切ってからプラスチックのつまようじや乾いた柔らかいブラシでやさしく取り除いてください。金属や液体は絶対に使わないでください。';

  @override
  String get portWetInfo => 'ポートが濡れている場合は、充電する前に少なくとも30分乾かしてください。';

  @override
  String get vibNoVibrator => '振動モーターが検出されないか、バイブレーションがオフになっています。';

  @override
  String get vibBasicTests => '基本テスト';

  @override
  String get vibShort => '短い振動';

  @override
  String get vibLong => '長い振動(2秒)';

  @override
  String get vibHeartbeat => '心拍パターン';

  @override
  String get vibSos => 'SOSパターン';

  @override
  String get vibSuccess => '成功通知';

  @override
  String get vibStrength => '振動の強さ';

  @override
  String get vibStrengthHint => 'スライダーを離すと、選んだ強さで振動します。';

  @override
  String get vibInfo =>
      '振動が弱い、カタカタ鳴る、または振動しない場合は、まずマナーモードとアクセシビリティの振動設定を確認してください。設定に問題がなければ、振動モーターが故障している可能性があります。';

  @override
  String get sensorUnavailable => 'この端末にはこのセンサーがありません。';

  @override
  String get compass => 'コンパス';

  @override
  String get compassUnavailable => 'この端末には磁気センサー(コンパス)がありません。';

  @override
  String get compassHint => '端末を水平に持ってください。ずれる場合は端末で8の字を描いて補正してください。';

  @override
  String get compassDirections => '北,北東,東,南東,南,南西,西,北西';

  @override
  String get accelerometer => '加速度センサー';

  @override
  String get gyroscope => 'ジャイロスコープ';

  @override
  String get magnetometer => '磁気センサー';

  @override
  String get total => '合計';

  @override
  String get biometricTitle => '指紋 / 顔認証';

  @override
  String get biometricTest => '生体認証センサーをテスト';

  @override
  String get biometricWaiting => '待機中…';

  @override
  String get biometricNone =>
      '指紋や顔が登録されていません。端末の設定で生体認証ロックを追加してから、もう一度お試しください。';

  @override
  String get biometricReason => '生体認証センサーをテストするために認証してください';

  @override
  String biometricSuccess(String types) {
    return '成功しました。センサーは動作しています($types)。';
  }

  @override
  String get biometricFailed => '認証が完了しませんでした。もう一度お試しください。';

  @override
  String biometricError(String error) {
    return 'テストを開始できませんでした: $error';
  }

  @override
  String get bioFingerprint => '指紋';

  @override
  String get bioFace => '顔認証';

  @override
  String get bioIris => '虹彩';

  @override
  String get bioGeneric => '生体認証';

  @override
  String get sensorInfo =>
      '端末を机の上に静かに置いたとき、加速度センサーの合計は約9.8 m/s²、ジャイロスコープの値は0に近くなるはずです。端末を回しても値が変わらない場合、センサーが故障している可能性があります。';

  @override
  String get batteryCharging => '充電中';

  @override
  String get batteryFull => '満充電';

  @override
  String get batteryDischarging => '充電していません';

  @override
  String get batteryNotCharging => '接続中・充電停止';

  @override
  String get batteryDetails => '詳細';

  @override
  String get batteryStatus => '状態';

  @override
  String get batterySaver => 'バッテリーセーバー';

  @override
  String get batteryHealth => 'バッテリーの状態';

  @override
  String get healthGood => '良好';

  @override
  String get healthOverheat => '過熱';

  @override
  String get healthDead => '劣化(要交換)';

  @override
  String get healthOverVoltage => '過電圧';

  @override
  String get healthCold => '低温すぎ';

  @override
  String get healthFailure => '故障';

  @override
  String get powerSource => '電源';

  @override
  String get plugAc => 'コンセント';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'ワイヤレス';

  @override
  String get plugNone => '未接続';

  @override
  String get temperature => '温度';

  @override
  String get voltage => '電圧';

  @override
  String get current => '電流';

  @override
  String get technology => '種類';

  @override
  String get batteryIosInfo =>
      'iOSはバッテリーの最大容量をアプリに公開していません。確認するには: 設定 > バッテリー > バッテリーの状態と充電。';

  @override
  String get tips => 'ヒント';

  @override
  String tipHot(String temp) {
    return 'バッテリーが熱くなっています($temp°C)。直射日光を避け、ケースを外して冷ましてください。熱いうちは充電しないでください。';
  }

  @override
  String get tipLow => 'バッテリー残量が少なくなっています。頻繁に0%まで使い切るとバッテリーの寿命が縮みます。';

  @override
  String get tip2080 => 'バッテリーを長持ちさせるため、できるだけ20%〜80%の範囲で使いましょう。';

  @override
  String get tipCharger => '純正または認証済みの充電器を使い、枕の下で充電しないでください。';

  @override
  String hwLoadError(String error) {
    return '情報を読み取れませんでした: $error';
  }

  @override
  String get hwEmulator => 'エミュレーター';

  @override
  String get hwSimulator => 'シミュレーター';

  @override
  String get hwSystem => 'システム';

  @override
  String get hwAndroidVersion => 'Androidバージョン';

  @override
  String get hwApiLevel => 'APIレベル';

  @override
  String get hwSecurityPatch => 'セキュリティパッチ';

  @override
  String get hwKernel => 'カーネル';

  @override
  String get hwBuild => 'ビルド番号';

  @override
  String get hwUptime => '稼働時間';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days日$hours時間';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String get hwProcessor => 'プロセッサ';

  @override
  String get hwChipset => 'チップセット';

  @override
  String get hwHardwareCode => 'ハードウェアコード';

  @override
  String get hwCores => 'コア数';

  @override
  String get hwMaxFreq => '最大周波数';

  @override
  String get hwArch => 'アーキテクチャ';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'ストレージ';

  @override
  String hwUsed(String amount) {
    return '$amount 使用中';
  }

  @override
  String hwTotal(String amount) {
    return '合計 $amount';
  }

  @override
  String get hwScreen => 'ディスプレイ';

  @override
  String get hwResolution => '解像度';

  @override
  String get hwSizeApprox => 'サイズ(目安)';

  @override
  String get hwDensity => '画素密度';

  @override
  String get hwRefresh => 'リフレッシュレート';

  @override
  String get hwFeatures => 'ハードウェア機能';

  @override
  String hwSensors(int count) {
    return 'センサー($count)';
  }

  @override
  String get hwInfo => '値は端末のOSから読み取っています。チップセットや周波数を公開していないメーカーもあります。';

  @override
  String get hwVersion => 'バージョン';

  @override
  String get hwDeviceName => 'デバイス名';

  @override
  String get hwModelCode => 'モデルコード';

  @override
  String get featMobile => 'モバイル通信';

  @override
  String get featFingerprint => '指紋認証';

  @override
  String get featFace => '顔認証';

  @override
  String get featFlash => 'フラッシュ';

  @override
  String get featFrontCamera => '前面カメラ';

  @override
  String get featBarometer => '気圧計';

  @override
  String get featStepCounter => '歩数計';

  @override
  String get featHeartRate => '心拍センサー';

  @override
  String get featIr => '赤外線(IR)';

  @override
  String get featCompass => 'コンパス';

  @override
  String get rootScanning => '端末をスキャン中…';

  @override
  String get rootEmulatorInfo =>
      'アプリはエミュレーターで動作しています。エミュレーターにはテスト用の設定が含まれることが多いため、一部の警告は正常です。';

  @override
  String get rootChecksTitle => '実施したチェック';

  @override
  String get rootRescan => '再スキャン';

  @override
  String rootSummary(int count, int found) {
    return 'チェック: $count · 警告: $found';
  }

  @override
  String get checkFound => '検出';

  @override
  String get checkClean => '問題なし';

  @override
  String get rootCleanTitle => 'ルート化は見つかりません';

  @override
  String get rootWarnTitle => 'ルート化なし、ただし注意';

  @override
  String get rootDetectedTitle => 'ルート化を検出';

  @override
  String get verdictCleanSub => '端末は純正で安全な状態のようです。';

  @override
  String get verdictWarnSub => '明確なルート化の兆候はありませんが、一部のセキュリティ設定が変更されています。';

  @override
  String get verdictDetectedSub => 'この端末のセキュリティ制限が解除されているようです。';

  @override
  String get rootInfoAndroid =>
      'ルート化とはAndroidの完全な管理者権限のことです。ルート化された端末では、銀行アプリ、Googleウォレット、一部のゲームが動作しないことがあり、マルウェアによる被害も大きくなります。Magisk DenyListなどで隠されたルート化は検出できない場合があります。';

  @override
  String get chkSuBinaryT => 'suファイル';

  @override
  String get chkSuBinaryD => '権限昇格用のsuファイルをシステム内で検索しました。';

  @override
  String get chkWhichSuT => 'suコマンド';

  @override
  String get chkWhichSuD => '「su」コマンドを実行できるか確認しました。';

  @override
  String get chkTracesT => 'Magisk / KernelSUの痕跡';

  @override
  String get chkTracesD => 'ルート化ツールが残すフォルダを検索しました。';

  @override
  String get chkAppsT => 'ルート管理アプリ';

  @override
  String get chkAppsD => 'Magisk、KernelSU、SuperSUなどのアプリを検索しました。';

  @override
  String get chkTestKeysT => 'テストキー署名のシステム';

  @override
  String get chkTestKeysD => 'システムが非公式のキーで署名されていますか?';

  @override
  String get chkPropsT => '安全でないシステム設定';

  @override
  String get chkPropsD => 'debuggableおよびsecureのシステム設定。';

  @override
  String get chkSystemRwT => '書き込み可能なシステム領域';

  @override
  String get chkSystemRwD => 'システムパーティションが書き込み可能でマウントされていますか?';

  @override
  String get chkBootloaderT => 'ブートローダーのロック';

  @override
  String get chkBootloaderD => 'ブートローダーはアンロックされていますか?(ルート化の前提条件)';
}
