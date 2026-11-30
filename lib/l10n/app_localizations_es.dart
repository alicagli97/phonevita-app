// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Prueba, limpia y cuida tu dispositivo.';

  @override
  String get ready => 'Listo';

  @override
  String get start => 'Iniciar';

  @override
  String get stop => 'Detener';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'Aceptar';

  @override
  String get gotIt => 'Entendido';

  @override
  String get waitingData => 'Esperando datos…';

  @override
  String get on => 'Activado';

  @override
  String get off => 'Desactivado';

  @override
  String get unknown => 'Desconocido';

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
    return '$n min';
  }

  @override
  String get toolSpeakerTitle => 'Limpiador de altavoz';

  @override
  String get toolSpeakerSub => 'Expulsa agua y polvo con sonido';

  @override
  String get toolPixelTitle => 'Reparar píxeles';

  @override
  String get toolPixelSub => 'Reactiva píxeles atascados con ciclos de color';

  @override
  String get toolScreenTitle => 'Prueba de pantalla';

  @override
  String get toolScreenSub => 'Comprobación táctil y de píxeles muertos';

  @override
  String get toolCameraTitle => 'Prueba de cámara';

  @override
  String get toolCameraSub => 'Cámara frontal/trasera y lente';

  @override
  String get toolMicTitle => 'Prueba de micrófono';

  @override
  String get toolMicSub => 'Graba, reproduce y mira el nivel';

  @override
  String get toolPortTitle => 'Limpiador del puerto de carga';

  @override
  String get toolPortSub => 'Vibración + sonido de baja frecuencia';

  @override
  String get toolVibrationTitle => 'Prueba de vibración';

  @override
  String get toolVibrationSub => 'Prueba el motor de vibración';

  @override
  String get toolSensorTitle => 'Prueba de sensores';

  @override
  String get toolSensorSub => 'Acelerómetro, giroscopio, brújula, huella';

  @override
  String get toolBatteryTitle => 'Estado de la batería';

  @override
  String get toolBatterySub => 'Nivel, salud, temperatura';

  @override
  String get toolHardwareTitle => 'Info del hardware';

  @override
  String get toolHardwareSub => 'Procesador, RAM, almacenamiento, pantalla';

  @override
  String get toolRootTitle => 'Comprobar root';

  @override
  String get toolRootSub => 'Analiza la seguridad del dispositivo';

  @override
  String get flashWarningTitle => 'Aviso de fotosensibilidad';

  @override
  String get flashWarningBody =>
      'Esta herramienta muestra colores que parpadean rápidamente. No la uses si tienes antecedentes de epilepsia fotosensible. Evita mirar directamente la pantalla mientras funciona.';

  @override
  String get speakerModeStandard => 'Estándar · 165 Hz';

  @override
  String get speakerModeIntense => 'Intenso · Barrido';

  @override
  String get speakerStart => 'Iniciar limpieza';

  @override
  String get speakerDone =>
      'Limpieza completada. Repite 2 o 3 veces si es necesario.';

  @override
  String get speakerInfo =>
      'Sube el volumen al máximo y sujeta el teléfono con el altavoz hacia abajo. La vibración de baja frecuencia ayuda a expulsar el agua y el polvo del altavoz. Desconecta los auriculares.';

  @override
  String get pixelInfo =>
      'Los píxeles atascados (puntos que siempre muestran un color) a veces se reactivan con cambios rápidos de color. Los píxeles \"muertos\" totalmente negros suelen ser un fallo de hardware y no se arreglan por software. Usa primero la prueba de pantalla para encontrar el píxel defectuoso.';

  @override
  String get pixelDuration => 'Duración';

  @override
  String get pixelMethod => 'Método';

  @override
  String get pixelCycleTitle => 'Ciclo de color';

  @override
  String get pixelCycleSub =>
      'Toda la pantalla alterna entre rojo, verde, azul, blanco y negro';

  @override
  String get pixelNoiseTitle => 'Ruido';

  @override
  String get pixelNoiseSub => 'Bloques de colores aleatorios en cada fotograma';

  @override
  String get pixelStart => 'Iniciar reparación';

  @override
  String get pixelTapToStop => 'Toca la pantalla para detener.';

  @override
  String pixelRunning(String time) {
    return '$time · toca para detener';
  }

  @override
  String get screenTouchTitle => 'Prueba táctil';

  @override
  String get screenTouchSub =>
      'Desliza el dedo por todas las casillas. Una casilla que no se vuelve verde indica que la pantalla táctil no responde en esa zona.';

  @override
  String get screenDeadPixelTitle => 'Prueba de píxeles muertos / atascados';

  @override
  String get screenDeadPixelSub =>
      'La pantalla se llena de colores sólidos uno a uno. Busca puntos de otro color. Toca para pasar al siguiente color.';

  @override
  String get screenGradientTitle => 'Degradado de color';

  @override
  String get screenGradientSub =>
      'Comprueba si hay bandas de color o tonos irregulares.';

  @override
  String get screenInfo =>
      'Los problemas se ven mejor con el brillo al máximo en una habitación oscura.';

  @override
  String get touchDoneTitle => 'La pantalla táctil funciona';

  @override
  String get touchDoneBody =>
      'Todas las zonas de la pantalla detectaron tu toque.';

  @override
  String get colorBlack => 'Negro';

  @override
  String get colorWhite => 'Blanco';

  @override
  String get colorRed => 'Rojo';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorGray => 'Gris';

  @override
  String get cameraNotFound =>
      'No se encontró ninguna cámara en este dispositivo.';

  @override
  String get cameraPermissionDenied =>
      'No se concedió el permiso de cámara. Puedes permitirlo en Ajustes > Aplicaciones.';

  @override
  String cameraOpenError(String error) {
    return 'No se pudo abrir la cámara: $error';
  }

  @override
  String get cameraFront => 'Cámara frontal';

  @override
  String get cameraBack => 'Cámara trasera';

  @override
  String get cameraExternal => 'Cámara externa';

  @override
  String get cameraNoFlash => 'Esta cámara no tiene flash.';

  @override
  String get flashTest => 'Probar flash';

  @override
  String get flashOff => 'Apagar flash';

  @override
  String get cameraInfo =>
      'Si la imagen se ve borrosa o empañada, limpia la lente con un paño de microfibra con movimientos circulares. Las servilletas de papel y las camisetas pueden rayarla. Si las manchas siguen tras limpiar, puede haber humedad interna o una avería.';

  @override
  String get micPermission =>
      'Se necesita permiso de micrófono. Puedes permitirlo en Ajustes.';

  @override
  String micIdle(int seconds) {
    return 'Graba un clip de $seconds segundos y escúchalo.';
  }

  @override
  String micRecording(int seconds) {
    return 'Grabando… $seconds s';
  }

  @override
  String get micRecorded =>
      'Grabación lista. Escúchala para comprobar la claridad.';

  @override
  String get micPlaying => 'Reproduciendo…';

  @override
  String get micStartRecording => 'Iniciar grabación';

  @override
  String get micRecordAgain => 'Grabar de nuevo';

  @override
  String get micStopRecording => 'Detener grabación';

  @override
  String get micListen => 'Reproducir grabación';

  @override
  String get micVerdictLow =>
      'Se detectó muy poco sonido. El orificio del micrófono puede estar obstruido; límpialo con un cepillo suave y vuelve a intentarlo.';

  @override
  String get micVerdictMedium =>
      'El micrófono funciona, pero el nivel es algo bajo.';

  @override
  String get micVerdictGood => 'El micrófono capta el sonido con claridad.';

  @override
  String get micInfo =>
      'Sujeta el teléfono a la distancia normal de una conversación y habla. La grabación se queda en tu dispositivo y nunca se sube.';

  @override
  String portRunning(int seconds) {
    return 'Aplicando vibración… $seconds s';
  }

  @override
  String get portInfo =>
      'Sujeta el teléfono con el puerto hacia abajo. La vibración ayuda a soltar el polvo y las gotas de agua. Para pelusa o suciedad incrustada, apaga el teléfono y limpia el puerto con cuidado con un palillo de plástico o un cepillo seco y suave. Nunca uses objetos metálicos ni líquidos.';

  @override
  String get portWetInfo =>
      'Si el puerto está mojado, espera al menos 30 minutos a que se seque antes de cargar.';

  @override
  String get vibNoVibrator =>
      'No se detectó un motor de vibración o la vibración está desactivada.';

  @override
  String get vibBasicTests => 'Pruebas básicas';

  @override
  String get vibShort => 'Vibración corta';

  @override
  String get vibLong => 'Vibración larga (2 s)';

  @override
  String get vibHeartbeat => 'Patrón de latido';

  @override
  String get vibSos => 'Patrón SOS';

  @override
  String get vibSuccess => 'Notificación de éxito';

  @override
  String get vibStrength => 'Intensidad de vibración';

  @override
  String get vibStrengthHint =>
      'Vibra con la intensidad elegida al soltar el control deslizante.';

  @override
  String get vibInfo =>
      'Si la vibración es débil, ruidosa o no existe, revisa primero el modo silencio y las opciones de vibración en accesibilidad. Si están bien, el motor de vibración puede estar averiado.';

  @override
  String get sensorUnavailable =>
      'Este sensor no está disponible en este dispositivo.';

  @override
  String get compass => 'Brújula';

  @override
  String get compassUnavailable =>
      'Este dispositivo no tiene sensor magnético (brújula).';

  @override
  String get compassHint =>
      'Mantén el teléfono plano. Si se desvía, calíbralo moviendo el teléfono en forma de 8.';

  @override
  String get compassDirections => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String get accelerometer => 'Acelerómetro';

  @override
  String get gyroscope => 'Giroscopio';

  @override
  String get magnetometer => 'Magnetómetro';

  @override
  String get total => 'Total';

  @override
  String get biometricTitle => 'Huella / Reconocimiento facial';

  @override
  String get biometricTest => 'Probar sensor biométrico';

  @override
  String get biometricWaiting => 'Esperando…';

  @override
  String get biometricNone =>
      'No hay huella ni rostro registrados. Añade un bloqueo biométrico en los ajustes del dispositivo y vuelve a intentarlo.';

  @override
  String get biometricReason => 'Autentícate para probar el sensor biométrico';

  @override
  String biometricSuccess(String types) {
    return 'Correcto. El sensor funciona ($types).';
  }

  @override
  String get biometricFailed =>
      'La autenticación no se completó. Inténtalo de nuevo.';

  @override
  String biometricError(String error) {
    return 'No se pudo iniciar la prueba: $error';
  }

  @override
  String get bioFingerprint => 'huella';

  @override
  String get bioFace => 'reconocimiento facial';

  @override
  String get bioIris => 'iris';

  @override
  String get bioGeneric => 'biométrico';

  @override
  String get sensorInfo =>
      'Con el teléfono quieto sobre una mesa, el total del acelerómetro debe ser de unos 9,8 m/s² y los valores del giroscopio cercanos a 0. Si los valores no cambian al girar el teléfono, el sensor puede estar averiado.';

  @override
  String get batteryCharging => 'Cargando';

  @override
  String get batteryFull => 'Completa';

  @override
  String get batteryDischarging => 'Sin cargar';

  @override
  String get batteryNotCharging => 'Conectado, sin cargar';

  @override
  String get batteryDetails => 'Detalles';

  @override
  String get batteryStatus => 'Estado';

  @override
  String get batterySaver => 'Ahorro de batería';

  @override
  String get batteryHealth => 'Salud de la batería';

  @override
  String get healthGood => 'Buena';

  @override
  String get healthOverheat => 'Sobrecalentada';

  @override
  String get healthDead => 'Agotada (reemplazar)';

  @override
  String get healthOverVoltage => 'Sobretensión';

  @override
  String get healthCold => 'Demasiado fría';

  @override
  String get healthFailure => 'Fallo';

  @override
  String get powerSource => 'Fuente de energía';

  @override
  String get plugAc => 'Cargador de pared';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Inalámbrica';

  @override
  String get plugNone => 'Sin conectar';

  @override
  String get temperature => 'Temperatura';

  @override
  String get voltage => 'Voltaje';

  @override
  String get current => 'Corriente';

  @override
  String get technology => 'Tecnología';

  @override
  String get batteryIosInfo =>
      'iOS no comparte el porcentaje de salud de la batería con las apps. Para verlo: Ajustes > Batería > Salud y carga de la batería.';

  @override
  String get tips => 'Consejos';

  @override
  String tipHot(String temp) {
    return 'La batería está caliente ($temp °C). Saca el teléfono del sol y de la funda y deja que se enfríe; no lo cargues mientras está caliente.';
  }

  @override
  String get tipLow =>
      'Batería baja. Descargarla al 0 % con frecuencia acorta su vida útil.';

  @override
  String get tip2080 =>
      'Para alargar la vida de la batería, mantén la carga entre el 20 % y el 80 % cuando puedas.';

  @override
  String get tipCharger =>
      'Usa un cargador original o certificado; nunca cargues el teléfono bajo una almohada.';

  @override
  String hwLoadError(String error) {
    return 'No se pudo leer la información: $error';
  }

  @override
  String get hwEmulator => 'Emulador';

  @override
  String get hwSimulator => 'Simulador';

  @override
  String get hwSystem => 'Sistema';

  @override
  String get hwAndroidVersion => 'Versión de Android';

  @override
  String get hwApiLevel => 'Nivel de API';

  @override
  String get hwSecurityPatch => 'Parche de seguridad';

  @override
  String get hwKernel => 'Kernel';

  @override
  String get hwBuild => 'Número de compilación';

  @override
  String get hwUptime => 'Tiempo encendido';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get hwProcessor => 'Procesador';

  @override
  String get hwChipset => 'Chipset';

  @override
  String get hwHardwareCode => 'Código de hardware';

  @override
  String get hwCores => 'Núcleos';

  @override
  String get hwMaxFreq => 'Frecuencia máx.';

  @override
  String get hwArch => 'Arquitectura';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Almacenamiento';

  @override
  String hwUsed(String amount) {
    return '$amount en uso';
  }

  @override
  String hwTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String get hwScreen => 'Pantalla';

  @override
  String get hwResolution => 'Resolución';

  @override
  String get hwSizeApprox => 'Tamaño (aprox.)';

  @override
  String get hwDensity => 'Densidad';

  @override
  String get hwRefresh => 'Frecuencia de actualización';

  @override
  String get hwFeatures => 'Funciones de hardware';

  @override
  String hwSensors(int count) {
    return 'Sensores ($count)';
  }

  @override
  String get hwInfo =>
      'Los valores se leen del sistema operativo del dispositivo. Algunos fabricantes no comparten datos del chipset o de la frecuencia.';

  @override
  String get hwVersion => 'Versión';

  @override
  String get hwDeviceName => 'Nombre del dispositivo';

  @override
  String get hwModelCode => 'Código de modelo';

  @override
  String get featMobile => 'Red móvil';

  @override
  String get featFingerprint => 'Huella dactilar';

  @override
  String get featFace => 'Desbloqueo facial';

  @override
  String get featFlash => 'Flash';

  @override
  String get featFrontCamera => 'Cámara frontal';

  @override
  String get featBarometer => 'Barómetro';

  @override
  String get featStepCounter => 'Podómetro';

  @override
  String get featHeartRate => 'Sensor de ritmo cardíaco';

  @override
  String get featIr => 'Infrarrojos (IR)';

  @override
  String get featCompass => 'Brújula';

  @override
  String get rootScanning => 'Analizando el dispositivo…';

  @override
  String get rootEmulatorInfo =>
      'La app se está ejecutando en un emulador. Los emuladores suelen incluir ajustes de prueba, así que algunas advertencias son normales.';

  @override
  String get rootChecksTitle => 'Comprobaciones realizadas';

  @override
  String get rootRescan => 'Analizar de nuevo';

  @override
  String rootSummary(int count, int found) {
    return 'Comprobaciones: $count · Advertencias: $found';
  }

  @override
  String get checkFound => 'Detectado';

  @override
  String get checkClean => 'Limpio';

  @override
  String get rootCleanTitle => 'No se encontró root';

  @override
  String get rootWarnTitle => 'Sin root, pero con precaución';

  @override
  String get rootDetectedTitle => 'Root detectado';

  @override
  String get verdictCleanSub => 'Tu dispositivo parece original y seguro.';

  @override
  String get verdictWarnSub =>
      'No hay señales claras de root, pero se han cambiado algunos ajustes de seguridad.';

  @override
  String get verdictDetectedSub =>
      'Parece que se han eliminado las restricciones de seguridad de este dispositivo.';

  @override
  String get rootInfoAndroid =>
      'Root significa acceso total de administrador en Android. En dispositivos rooteados, las apps bancarias, Google Wallet y algunos juegos pueden no funcionar, y el malware puede causar más daño. El root oculto con herramientas como Magisk DenyList no siempre se puede detectar.';

  @override
  String get chkSuBinaryT => 'Archivo su';

  @override
  String get chkSuBinaryD =>
      'Se buscó en el sistema el archivo su de elevación de privilegios.';

  @override
  String get chkWhichSuT => 'Comando su';

  @override
  String get chkWhichSuD =>
      'Se comprobó si se puede ejecutar el comando \"su\".';

  @override
  String get chkTracesT => 'Rastros de Magisk / KernelSU';

  @override
  String get chkTracesD =>
      'Se buscaron carpetas dejadas por herramientas de root.';

  @override
  String get chkAppsT => 'App gestora de root';

  @override
  String get chkAppsD => 'Se buscaron apps como Magisk, KernelSU y SuperSU.';

  @override
  String get chkTestKeysT => 'Sistema firmado con claves de prueba';

  @override
  String get chkTestKeysD =>
      '¿Está el sistema firmado con claves no oficiales?';

  @override
  String get chkPropsT => 'Ajustes del sistema inseguros';

  @override
  String get chkPropsD => 'Ajustes del sistema debuggable y secure.';

  @override
  String get chkSystemRwT => 'Partición del sistema escribible';

  @override
  String get chkSystemRwD =>
      '¿Está montada la partición del sistema como escribible?';

  @override
  String get chkBootloaderT => 'Bloqueo del bootloader';

  @override
  String get chkBootloaderD =>
      '¿Está desbloqueado el bootloader? (Necesario para rootear.)';
}
