// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline =>
      'Тестируйте, очищайте и обслуживайте своё устройство.';

  @override
  String get ready => 'Готово';

  @override
  String get start => 'Старт';

  @override
  String get stop => 'Стоп';

  @override
  String get cancel => 'Отмена';

  @override
  String get ok => 'ОК';

  @override
  String get gotIt => 'Понятно';

  @override
  String get waitingData => 'Ожидание данных…';

  @override
  String get on => 'Вкл.';

  @override
  String get off => 'Выкл.';

  @override
  String get unknown => 'Неизвестно';

  @override
  String secondsShort(int n) {
    return '$n с';
  }

  @override
  String percent(int n) {
    return '$n%';
  }

  @override
  String minutesShort(int n) {
    return '$n мин';
  }

  @override
  String get toolSpeakerTitle => 'Очистка динамика';

  @override
  String get toolSpeakerSub => 'Удаление воды и пыли звуком';

  @override
  String get toolPixelTitle => 'Восстановление пикселей';

  @override
  String get toolPixelSub => 'Оживление застрявших пикселей сменой цветов';

  @override
  String get toolScreenTitle => 'Тест экрана';

  @override
  String get toolScreenSub => 'Проверка сенсора и битых пикселей';

  @override
  String get toolCameraTitle => 'Тест камеры';

  @override
  String get toolCameraSub => 'Фронтальная/основная камера и объектив';

  @override
  String get toolMicTitle => 'Тест микрофона';

  @override
  String get toolMicSub => 'Запись, прослушивание, уровень звука';

  @override
  String get toolPortTitle => 'Очистка разъёма зарядки';

  @override
  String get toolPortSub => 'Вибрация + низкочастотный звук';

  @override
  String get toolVibrationTitle => 'Тест вибрации';

  @override
  String get toolVibrationSub => 'Проверка вибромотора';

  @override
  String get toolSensorTitle => 'Тест датчиков';

  @override
  String get toolSensorSub => 'Акселерометр, гироскоп, компас, отпечаток';

  @override
  String get toolBatteryTitle => 'Состояние батареи';

  @override
  String get toolBatterySub => 'Заряд, износ, температура';

  @override
  String get toolHardwareTitle => 'Сведения о железе';

  @override
  String get toolHardwareSub => 'Процессор, ОЗУ, память, экран';

  @override
  String get toolRootTitle => 'Проверка root';

  @override
  String get toolRootSub => 'Проверка безопасности устройства';

  @override
  String get flashWarningTitle => 'Предупреждение о светочувствительности';

  @override
  String get flashWarningBody =>
      'Этот инструмент показывает быстро мигающие цвета. Не используйте его, если у вас была светочувствительная эпилепсия. Не смотрите прямо на экран во время работы.';

  @override
  String get speakerModeStandard => 'Стандарт · 165 Гц';

  @override
  String get speakerModeIntense => 'Интенсивно · Развёртка';

  @override
  String get speakerStart => 'Начать очистку';

  @override
  String get speakerDone =>
      'Очистка завершена. При необходимости повторите 2–3 раза.';

  @override
  String get speakerInfo =>
      'Увеличьте громкость до максимума и держите телефон динамиком вниз. Низкочастотная вибрация помогает вытолкнуть воду и пыль из динамика. Отключите наушники.';

  @override
  String get pixelInfo =>
      'Застрявшие пиксели (точки, постоянно горящие одним цветом) иногда удаётся оживить быстрой сменой цветов. Полностью чёрные «битые» пиксели обычно являются аппаратной неисправностью и программно не исправляются. Сначала найдите проблемный пиксель с помощью теста экрана.';

  @override
  String get pixelDuration => 'Длительность';

  @override
  String get pixelMethod => 'Метод';

  @override
  String get pixelCycleTitle => 'Смена цветов';

  @override
  String get pixelCycleSub =>
      'Весь экран поочерёдно становится красным, зелёным, синим, белым и чёрным';

  @override
  String get pixelNoiseTitle => 'Шум';

  @override
  String get pixelNoiseSub => 'Случайные цветные блоки в каждом кадре';

  @override
  String get pixelStart => 'Начать восстановление';

  @override
  String get pixelTapToStop => 'Коснитесь экрана, чтобы остановить.';

  @override
  String pixelRunning(String time) {
    return '$time · коснитесь, чтобы остановить';
  }

  @override
  String get screenTouchTitle => 'Тест сенсора';

  @override
  String get screenTouchSub =>
      'Проведите пальцем по всем квадратам. Квадрат, который не стал зелёным, означает, что сенсор в этой области не реагирует.';

  @override
  String get screenDeadPixelTitle => 'Тест битых / застрявших пикселей';

  @override
  String get screenDeadPixelSub =>
      'Экран по очереди заливается сплошными цветами. Ищите точки другого цвета. Коснитесь, чтобы перейти к следующему цвету.';

  @override
  String get screenGradientTitle => 'Цветовой градиент';

  @override
  String get screenGradientSub =>
      'Проверьте полосы на переходах и неравномерный оттенок.';

  @override
  String get screenInfo =>
      'Дефекты лучше видны на максимальной яркости в тёмной комнате.';

  @override
  String get touchDoneTitle => 'Сенсор работает';

  @override
  String get touchDoneBody => 'Все области экрана распознали касание.';

  @override
  String get colorBlack => 'Чёрный';

  @override
  String get colorWhite => 'Белый';

  @override
  String get colorRed => 'Красный';

  @override
  String get colorGreen => 'Зелёный';

  @override
  String get colorBlue => 'Синий';

  @override
  String get colorGray => 'Серый';

  @override
  String get cameraNotFound => 'На этом устройстве не найдена камера.';

  @override
  String get cameraPermissionDenied =>
      'Доступ к камере не предоставлен. Его можно разрешить в Настройки > Приложения.';

  @override
  String cameraOpenError(String error) {
    return 'Не удалось открыть камеру: $error';
  }

  @override
  String get cameraFront => 'Фронтальная камера';

  @override
  String get cameraBack => 'Основная камера';

  @override
  String get cameraExternal => 'Внешняя камера';

  @override
  String get cameraNoFlash => 'У этой камеры нет вспышки.';

  @override
  String get flashTest => 'Проверить вспышку';

  @override
  String get flashOff => 'Выключить вспышку';

  @override
  String get cameraInfo =>
      'Если изображение размыто или мутное, протрите объектив микрофиброй круговыми движениями. Бумажные полотенца и футболки могут поцарапать стекло. Если пятна остаются после чистки, возможна влага внутри или неисправность.';

  @override
  String get micPermission =>
      'Нужен доступ к микрофону. Его можно разрешить в настройках.';

  @override
  String micIdle(int seconds) {
    return 'Запишите фрагмент длиной $seconds с и прослушайте его.';
  }

  @override
  String micRecording(int seconds) {
    return 'Запись… $seconds с';
  }

  @override
  String get micRecorded =>
      'Запись готова. Прослушайте её, чтобы оценить чёткость.';

  @override
  String get micPlaying => 'Воспроизведение…';

  @override
  String get micStartRecording => 'Начать запись';

  @override
  String get micRecordAgain => 'Записать снова';

  @override
  String get micStopRecording => 'Остановить запись';

  @override
  String get micListen => 'Прослушать запись';

  @override
  String get micVerdictLow =>
      'Звук почти не уловлен. Отверстие микрофона может быть засорено: аккуратно очистите его мягкой щёткой и попробуйте снова.';

  @override
  String get micVerdictMedium =>
      'Микрофон работает, но уровень немного низкий.';

  @override
  String get micVerdictGood => 'Микрофон чётко улавливает звук.';

  @override
  String get micInfo =>
      'Держите телефон на обычном расстоянии для разговора и говорите. Запись остаётся на устройстве и никуда не отправляется.';

  @override
  String portRunning(int seconds) {
    return 'Вибрация… $seconds с';
  }

  @override
  String get portInfo =>
      'Держите телефон разъёмом вниз. Вибрация помогает стряхнуть пыль и капли воды. Застрявшие ворсинки и грязь удаляйте при выключенном телефоне пластиковой зубочисткой или сухой мягкой щёткой. Никогда не используйте металлические предметы и жидкости.';

  @override
  String get portWetInfo =>
      'Если разъём мокрый, подождите не менее 30 минут, пока он высохнет, прежде чем заряжать.';

  @override
  String get vibNoVibrator => 'Вибромотор не обнаружен или вибрация отключена.';

  @override
  String get vibBasicTests => 'Базовые тесты';

  @override
  String get vibShort => 'Короткая вибрация';

  @override
  String get vibLong => 'Длинная вибрация (2 с)';

  @override
  String get vibHeartbeat => 'Сердцебиение';

  @override
  String get vibSos => 'Сигнал SOS';

  @override
  String get vibSuccess => 'Уведомление об успехе';

  @override
  String get vibStrength => 'Сила вибрации';

  @override
  String get vibStrengthHint =>
      'Вибрирует с выбранной силой, когда вы отпускаете ползунок.';

  @override
  String get vibInfo =>
      'Если вибрация слабая, дребезжит или отсутствует, сначала проверьте беззвучный режим и параметры вибрации в специальных возможностях. Если всё настроено верно, вибромотор может быть неисправен.';

  @override
  String get sensorUnavailable => 'Этого датчика нет на устройстве.';

  @override
  String get compass => 'Компас';

  @override
  String get compassUnavailable =>
      'На устройстве нет магнитного датчика (компаса).';

  @override
  String get compassHint =>
      'Держите телефон горизонтально. Если показания сбиваются, откалибруйте компас, описав телефоном восьмёрку.';

  @override
  String get compassDirections => 'С,СВ,В,ЮВ,Ю,ЮЗ,З,СЗ';

  @override
  String get accelerometer => 'Акселерометр';

  @override
  String get gyroscope => 'Гироскоп';

  @override
  String get magnetometer => 'Магнитометр';

  @override
  String get total => 'Итого';

  @override
  String get biometricTitle => 'Отпечаток / Распознавание лица';

  @override
  String get biometricTest => 'Проверить биометрический датчик';

  @override
  String get biometricWaiting => 'Ожидание…';

  @override
  String get biometricNone =>
      'Отпечатки или лицо не зарегистрированы. Добавьте биометрическую блокировку в настройках устройства и попробуйте снова.';

  @override
  String get biometricReason =>
      'Подтвердите личность, чтобы проверить биометрический датчик';

  @override
  String biometricSuccess(String types) {
    return 'Успешно. Датчик работает ($types).';
  }

  @override
  String get biometricFailed => 'Проверка не завершена. Попробуйте ещё раз.';

  @override
  String biometricError(String error) {
    return 'Не удалось запустить тест: $error';
  }

  @override
  String get bioFingerprint => 'отпечаток пальца';

  @override
  String get bioFace => 'распознавание лица';

  @override
  String get bioIris => 'радужка';

  @override
  String get bioGeneric => 'биометрия';

  @override
  String get sensorInfo =>
      'Когда телефон неподвижно лежит на столе, итоговое значение акселерометра должно быть около 9,8 м/с², а значения гироскопа — близки к 0. Если значения не меняются при повороте телефона, датчик может быть неисправен.';

  @override
  String get batteryCharging => 'Заряжается';

  @override
  String get batteryFull => 'Полностью заряжена';

  @override
  String get batteryDischarging => 'Не заряжается';

  @override
  String get batteryNotCharging => 'Подключено, не заряжается';

  @override
  String get batteryDetails => 'Подробности';

  @override
  String get batteryStatus => 'Состояние';

  @override
  String get batterySaver => 'Энергосбережение';

  @override
  String get batteryHealth => 'Состояние батареи';

  @override
  String get healthGood => 'Хорошее';

  @override
  String get healthOverheat => 'Перегрев';

  @override
  String get healthDead => 'Изношена (замените)';

  @override
  String get healthOverVoltage => 'Перенапряжение';

  @override
  String get healthCold => 'Слишком холодная';

  @override
  String get healthFailure => 'Неисправность';

  @override
  String get powerSource => 'Источник питания';

  @override
  String get plugAc => 'Сетевой адаптер';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Беспроводная';

  @override
  String get plugNone => 'Не подключено';

  @override
  String get temperature => 'Температура';

  @override
  String get voltage => 'Напряжение';

  @override
  String get current => 'Ток';

  @override
  String get technology => 'Технология';

  @override
  String get batteryIosInfo =>
      'iOS не передаёт приложениям процент состояния батареи. Чтобы посмотреть его: Настройки > Аккумулятор > Состояние аккумулятора и зарядка.';

  @override
  String get tips => 'Советы';

  @override
  String tipHot(String temp) {
    return 'Батарея горячая ($temp °C). Уберите телефон с солнца, снимите чехол и дайте ему остыть; не заряжайте его горячим.';
  }

  @override
  String get tipLow =>
      'Низкий заряд. Регулярная разрядка до 0% сокращает срок службы батареи.';

  @override
  String get tip2080 =>
      'Чтобы батарея служила дольше, по возможности держите заряд между 20% и 80%.';

  @override
  String get tipCharger =>
      'Используйте оригинальное или сертифицированное зарядное устройство; никогда не заряжайте телефон под подушкой.';

  @override
  String hwLoadError(String error) {
    return 'Не удалось прочитать сведения: $error';
  }

  @override
  String get hwEmulator => 'Эмулятор';

  @override
  String get hwSimulator => 'Симулятор';

  @override
  String get hwSystem => 'Система';

  @override
  String get hwAndroidVersion => 'Версия Android';

  @override
  String get hwApiLevel => 'Уровень API';

  @override
  String get hwSecurityPatch => 'Патч безопасности';

  @override
  String get hwKernel => 'Ядро';

  @override
  String get hwBuild => 'Номер сборки';

  @override
  String get hwUptime => 'Время работы';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days д $hours ч';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get hwProcessor => 'Процессор';

  @override
  String get hwChipset => 'Чипсет';

  @override
  String get hwHardwareCode => 'Код оборудования';

  @override
  String get hwCores => 'Ядра';

  @override
  String get hwMaxFreq => 'Макс. частота';

  @override
  String get hwArch => 'Архитектура';

  @override
  String get hwRam => 'ОЗУ';

  @override
  String get hwStorage => 'Память';

  @override
  String hwUsed(String amount) {
    return 'Занято: $amount';
  }

  @override
  String hwTotal(String amount) {
    return 'Всего: $amount';
  }

  @override
  String get hwScreen => 'Экран';

  @override
  String get hwResolution => 'Разрешение';

  @override
  String get hwSizeApprox => 'Диагональ (прибл.)';

  @override
  String get hwDensity => 'Плотность';

  @override
  String get hwRefresh => 'Частота обновления';

  @override
  String get hwFeatures => 'Аппаратные возможности';

  @override
  String hwSensors(int count) {
    return 'Датчики ($count)';
  }

  @override
  String get hwInfo =>
      'Значения считываются из операционной системы устройства. Некоторые производители не сообщают чипсет или частоту.';

  @override
  String get hwVersion => 'Версия';

  @override
  String get hwDeviceName => 'Имя устройства';

  @override
  String get hwModelCode => 'Код модели';

  @override
  String get featMobile => 'Мобильная сеть';

  @override
  String get featFingerprint => 'Отпечаток пальца';

  @override
  String get featFace => 'Разблокировка по лицу';

  @override
  String get featFlash => 'Вспышка';

  @override
  String get featFrontCamera => 'Фронтальная камера';

  @override
  String get featBarometer => 'Барометр';

  @override
  String get featStepCounter => 'Шагомер';

  @override
  String get featHeartRate => 'Пульсометр';

  @override
  String get featIr => 'ИК-порт';

  @override
  String get featCompass => 'Компас';

  @override
  String get rootScanning => 'Проверка устройства…';

  @override
  String get rootEmulatorInfo =>
      'Приложение запущено в эмуляторе. В эмуляторах часто включены тестовые настройки, поэтому некоторые предупреждения нормальны.';

  @override
  String get rootChecksTitle => 'Выполненные проверки';

  @override
  String get rootRescan => 'Проверить снова';

  @override
  String rootSummary(int count, int found) {
    return 'Проверок: $count · Предупреждений: $found';
  }

  @override
  String get checkFound => 'Найдено';

  @override
  String get checkClean => 'Чисто';

  @override
  String get rootCleanTitle => 'Root не найден';

  @override
  String get rootWarnTitle => 'Root нет, но будьте осторожны';

  @override
  String get rootDetectedTitle => 'Обнаружен root';

  @override
  String get verdictCleanSub =>
      'Устройство выглядит оригинальным и защищённым.';

  @override
  String get verdictWarnSub =>
      'Явных признаков root нет, но некоторые настройки безопасности изменены.';

  @override
  String get verdictDetectedSub =>
      'Похоже, ограничения безопасности на этом устройстве сняты.';

  @override
  String get rootInfoAndroid =>
      'Root — это полный доступ администратора в Android. На рутированных устройствах банковские приложения, Google Wallet и некоторые игры могут не работать, а вредоносные программы способны причинить больше вреда. Root, скрытый с помощью Magisk DenyList и подобных инструментов, обнаружить удаётся не всегда.';

  @override
  String get chkSuBinaryT => 'Файл su';

  @override
  String get chkSuBinaryD =>
      'Поиск в системе файла su для повышения привилегий.';

  @override
  String get chkWhichSuT => 'Команда su';

  @override
  String get chkWhichSuD => 'Проверка, можно ли выполнить команду «su».';

  @override
  String get chkTracesT => 'Следы Magisk / KernelSU';

  @override
  String get chkTracesD => 'Поиск папок, оставленных root-инструментами.';

  @override
  String get chkAppsT => 'Приложение для управления root';

  @override
  String get chkAppsD =>
      'Поиск приложений Magisk, KernelSU, SuperSU и подобных.';

  @override
  String get chkTestKeysT => 'Система с тестовыми ключами';

  @override
  String get chkTestKeysD => 'Подписана ли система неофициальными ключами?';

  @override
  String get chkPropsT => 'Небезопасные системные настройки';

  @override
  String get chkPropsD => 'Системные параметры debuggable и secure.';

  @override
  String get chkSystemRwT => 'Системный раздел доступен для записи';

  @override
  String get chkSystemRwD => 'Смонтирован ли системный раздел с правом записи?';

  @override
  String get chkBootloaderT => 'Блокировка загрузчика';

  @override
  String get chkBootloaderD =>
      'Разблокирован ли загрузчик? (Необходимо для root.)';
}
