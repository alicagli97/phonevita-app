// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Testa, pulisci e cura il tuo dispositivo.';

  @override
  String get ready => 'Pronto';

  @override
  String get start => 'Avvia';

  @override
  String get stop => 'Ferma';

  @override
  String get cancel => 'Annulla';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Ho capito';

  @override
  String get waitingData => 'In attesa di dati…';

  @override
  String get on => 'Attivo';

  @override
  String get off => 'Disattivo';

  @override
  String get unknown => 'Sconosciuto';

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
  String get toolSpeakerTitle => 'Pulizia altoparlante';

  @override
  String get toolSpeakerSub => 'Espelli acqua e polvere con il suono';

  @override
  String get toolPixelTitle => 'Riparazione pixel';

  @override
  String get toolPixelSub => 'Riattiva i pixel bloccati con cicli di colore';

  @override
  String get toolScreenTitle => 'Test dello schermo';

  @override
  String get toolScreenSub => 'Controllo touch e pixel morti';

  @override
  String get toolCameraTitle => 'Test fotocamera';

  @override
  String get toolCameraSub => 'Fotocamera anteriore/posteriore e lente';

  @override
  String get toolMicTitle => 'Test microfono';

  @override
  String get toolMicSub => 'Registra, riascolta, guarda il livello';

  @override
  String get toolPortTitle => 'Pulizia porta di ricarica';

  @override
  String get toolPortSub => 'Vibrazione + suono a bassa frequenza';

  @override
  String get toolVibrationTitle => 'Test vibrazione';

  @override
  String get toolVibrationSub => 'Prova il motore di vibrazione';

  @override
  String get toolSensorTitle => 'Test sensori';

  @override
  String get toolSensorSub => 'Accelerometro, giroscopio, bussola, impronta';

  @override
  String get toolBatteryTitle => 'Stato batteria';

  @override
  String get toolBatterySub => 'Livello, salute, temperatura';

  @override
  String get toolHardwareTitle => 'Info hardware';

  @override
  String get toolHardwareSub => 'Processore, RAM, memoria, schermo';

  @override
  String get toolRootTitle => 'Controllo root';

  @override
  String get toolRootSub => 'Analizza la sicurezza del dispositivo';

  @override
  String get flashWarningTitle => 'Avviso di fotosensibilità';

  @override
  String get flashWarningBody =>
      'Questo strumento mostra colori che lampeggiano rapidamente. Non usarlo se soffri di epilessia fotosensibile. Evita di guardare direttamente lo schermo mentre è in funzione.';

  @override
  String get speakerModeStandard => 'Standard · 165 Hz';

  @override
  String get speakerModeIntense => 'Intenso · Sweep';

  @override
  String get speakerStart => 'Avvia pulizia';

  @override
  String get speakerDone =>
      'Pulizia completata. Ripeti 2-3 volte se necessario.';

  @override
  String get speakerInfo =>
      'Alza il volume al massimo e tieni il telefono con l\'altoparlante rivolto verso il basso. La vibrazione a bassa frequenza aiuta a espellere acqua e polvere dall\'altoparlante. Scollega le cuffie.';

  @override
  String get pixelInfo =>
      'I pixel bloccati (punti sempre dello stesso colore) a volte si riattivano con rapidi cambi di colore. I pixel \"morti\" completamente neri sono di solito un guasto hardware e non si riparano via software. Usa prima il test dello schermo per trovare il pixel difettoso.';

  @override
  String get pixelDuration => 'Durata';

  @override
  String get pixelMethod => 'Metodo';

  @override
  String get pixelCycleTitle => 'Ciclo di colori';

  @override
  String get pixelCycleSub =>
      'L\'intero schermo alterna rosso, verde, blu, bianco e nero';

  @override
  String get pixelNoiseTitle => 'Rumore';

  @override
  String get pixelNoiseSub => 'Blocchi colorati casuali a ogni fotogramma';

  @override
  String get pixelStart => 'Avvia riparazione';

  @override
  String get pixelTapToStop => 'Tocca lo schermo per fermare.';

  @override
  String pixelRunning(String time) {
    return '$time · tocca per fermare';
  }

  @override
  String get screenTouchTitle => 'Test touch';

  @override
  String get screenTouchSub =>
      'Passa il dito su ogni quadrato. Un quadrato che non diventa verde indica che il touchscreen non risponde in quella zona.';

  @override
  String get screenDeadPixelTitle => 'Test pixel morti / bloccati';

  @override
  String get screenDeadPixelSub =>
      'Lo schermo si riempie di colori pieni uno alla volta. Cerca punti di colore diverso. Tocca per passare al colore successivo.';

  @override
  String get screenGradientTitle => 'Sfumatura di colore';

  @override
  String get screenGradientSub =>
      'Controlla bande di colore e tonalità non uniformi.';

  @override
  String get screenInfo =>
      'I problemi si vedono meglio con la luminosità al massimo in una stanza buia.';

  @override
  String get touchDoneTitle => 'Il touchscreen funziona';

  @override
  String get touchDoneBody =>
      'Tutte le zone dello schermo hanno rilevato il tuo tocco.';

  @override
  String get colorBlack => 'Nero';

  @override
  String get colorWhite => 'Bianco';

  @override
  String get colorRed => 'Rosso';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorBlue => 'Blu';

  @override
  String get colorGray => 'Grigio';

  @override
  String get cameraNotFound =>
      'Nessuna fotocamera trovata su questo dispositivo.';

  @override
  String get cameraPermissionDenied =>
      'Permesso fotocamera non concesso. Puoi consentirlo in Impostazioni > App.';

  @override
  String cameraOpenError(String error) {
    return 'Impossibile aprire la fotocamera: $error';
  }

  @override
  String get cameraFront => 'Fotocamera anteriore';

  @override
  String get cameraBack => 'Fotocamera posteriore';

  @override
  String get cameraExternal => 'Fotocamera esterna';

  @override
  String get cameraNoFlash => 'Questa fotocamera non ha il flash.';

  @override
  String get flashTest => 'Prova flash';

  @override
  String get flashOff => 'Spegni flash';

  @override
  String get cameraInfo =>
      'Se l\'immagine è sfocata o velata, pulisci la lente con un panno in microfibra con movimenti circolari. Carta assorbente e magliette possono graffiarla. Se le macchie restano dopo la pulizia, potrebbe esserci umidità interna o un guasto.';

  @override
  String get micPermission =>
      'È necessario il permesso del microfono. Puoi consentirlo nelle Impostazioni.';

  @override
  String micIdle(int seconds) {
    return 'Registra una clip di $seconds secondi e riascoltala.';
  }

  @override
  String micRecording(int seconds) {
    return 'Registrazione… $seconds s';
  }

  @override
  String get micRecorded =>
      'Registrazione pronta. Ascoltala per verificarne la chiarezza.';

  @override
  String get micPlaying => 'Riproduzione…';

  @override
  String get micStartRecording => 'Avvia registrazione';

  @override
  String get micRecordAgain => 'Registra di nuovo';

  @override
  String get micStopRecording => 'Ferma registrazione';

  @override
  String get micListen => 'Ascolta registrazione';

  @override
  String get micVerdictLow =>
      'È stato rilevato pochissimo suono. Il foro del microfono potrebbe essere ostruito; puliscilo delicatamente con uno spazzolino morbido e riprova.';

  @override
  String get micVerdictMedium =>
      'Il microfono funziona, ma il livello è un po\' basso.';

  @override
  String get micVerdictGood => 'Il microfono capta il suono in modo chiaro.';

  @override
  String get micInfo =>
      'Tieni il telefono alla normale distanza di conversazione e parla. La registrazione resta sul dispositivo e non viene mai caricata.';

  @override
  String portRunning(int seconds) {
    return 'Vibrazione in corso… $seconds s';
  }

  @override
  String get portInfo =>
      'Tieni il telefono con la porta rivolta verso il basso. La vibrazione aiuta a staccare polvere e gocce d\'acqua. Per lanugine o sporco incastrati, spegni il telefono e pulisci delicatamente la porta con uno stuzzicadenti di plastica o uno spazzolino asciutto e morbido. Non usare mai oggetti metallici o liquidi.';

  @override
  String get portWetInfo =>
      'Se la porta è bagnata, attendi almeno 30 minuti che si asciughi prima di ricaricare.';

  @override
  String get vibNoVibrator =>
      'Nessun motore di vibrazione rilevato oppure la vibrazione è disattivata.';

  @override
  String get vibBasicTests => 'Test di base';

  @override
  String get vibShort => 'Vibrazione breve';

  @override
  String get vibLong => 'Vibrazione lunga (2 s)';

  @override
  String get vibHeartbeat => 'Schema battito cardiaco';

  @override
  String get vibSos => 'Schema SOS';

  @override
  String get vibSuccess => 'Notifica di successo';

  @override
  String get vibStrength => 'Intensità vibrazione';

  @override
  String get vibStrengthHint =>
      'Vibra all\'intensità scelta quando rilasci il cursore.';

  @override
  String get vibInfo =>
      'Se la vibrazione è debole, rumorosa o assente, controlla prima la modalità silenziosa e le opzioni di vibrazione in accessibilità. Se sono corrette, il motore di vibrazione potrebbe essere guasto.';

  @override
  String get sensorUnavailable =>
      'Questo sensore non è disponibile su questo dispositivo.';

  @override
  String get compass => 'Bussola';

  @override
  String get compassUnavailable =>
      'Questo dispositivo non ha un sensore magnetico (bussola).';

  @override
  String get compassHint =>
      'Tieni il telefono in piano. Se devia, calibralo muovendo il telefono a forma di 8.';

  @override
  String get compassDirections => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String get accelerometer => 'Accelerometro';

  @override
  String get gyroscope => 'Giroscopio';

  @override
  String get magnetometer => 'Magnetometro';

  @override
  String get total => 'Totale';

  @override
  String get biometricTitle => 'Impronta / Riconoscimento facciale';

  @override
  String get biometricTest => 'Prova sensore biometrico';

  @override
  String get biometricWaiting => 'In attesa…';

  @override
  String get biometricNone =>
      'Nessuna impronta o volto registrato. Aggiungi un blocco biometrico nelle impostazioni del dispositivo e riprova.';

  @override
  String get biometricReason => 'Autenticati per provare il sensore biometrico';

  @override
  String biometricSuccess(String types) {
    return 'Riuscito. Il sensore funziona ($types).';
  }

  @override
  String get biometricFailed => 'Autenticazione non completata. Riprova.';

  @override
  String biometricError(String error) {
    return 'Impossibile avviare il test: $error';
  }

  @override
  String get bioFingerprint => 'impronta';

  @override
  String get bioFace => 'riconoscimento facciale';

  @override
  String get bioIris => 'iride';

  @override
  String get bioGeneric => 'biometrico';

  @override
  String get sensorInfo =>
      'Con il telefono fermo su un tavolo, il totale dell\'accelerometro dovrebbe essere circa 9,8 m/s² e i valori del giroscopio vicini a 0. Se i valori non cambiano ruotando il telefono, il sensore potrebbe essere guasto.';

  @override
  String get batteryCharging => 'In carica';

  @override
  String get batteryFull => 'Carica';

  @override
  String get batteryDischarging => 'Non in carica';

  @override
  String get batteryNotCharging => 'Collegato, non in carica';

  @override
  String get batteryDetails => 'Dettagli';

  @override
  String get batteryStatus => 'Stato';

  @override
  String get batterySaver => 'Risparmio energetico';

  @override
  String get batteryHealth => 'Salute batteria';

  @override
  String get healthGood => 'Buona';

  @override
  String get healthOverheat => 'Surriscaldata';

  @override
  String get healthDead => 'Esaurita (da sostituire)';

  @override
  String get healthOverVoltage => 'Sovratensione';

  @override
  String get healthCold => 'Troppo fredda';

  @override
  String get healthFailure => 'Guasto';

  @override
  String get powerSource => 'Alimentazione';

  @override
  String get plugAc => 'Caricatore da muro';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Wireless';

  @override
  String get plugNone => 'Non collegato';

  @override
  String get temperature => 'Temperatura';

  @override
  String get voltage => 'Tensione';

  @override
  String get current => 'Corrente';

  @override
  String get technology => 'Tecnologia';

  @override
  String get batteryIosInfo =>
      'iOS non condivide la percentuale di salute della batteria con le app. Per vederla: Impostazioni > Batteria > Stato e ricarica della batteria.';

  @override
  String get tips => 'Consigli';

  @override
  String tipHot(String temp) {
    return 'La batteria è calda ($temp °C). Togli il telefono dal sole e dalla custodia e lascialo raffreddare; non ricaricarlo mentre è caldo.';
  }

  @override
  String get tipLow =>
      'Batteria scarica. Scaricare spesso la batteria fino allo 0% ne riduce la durata.';

  @override
  String get tip2080 =>
      'Per allungare la vita della batteria, tieni la carica tra il 20% e l\'80% quando possibile.';

  @override
  String get tipCharger =>
      'Usa un caricabatterie originale o certificato; non ricaricare mai il telefono sotto un cuscino.';

  @override
  String hwLoadError(String error) {
    return 'Impossibile leggere le informazioni: $error';
  }

  @override
  String get hwEmulator => 'Emulatore';

  @override
  String get hwSimulator => 'Simulatore';

  @override
  String get hwSystem => 'Sistema';

  @override
  String get hwAndroidVersion => 'Versione Android';

  @override
  String get hwApiLevel => 'Livello API';

  @override
  String get hwSecurityPatch => 'Patch di sicurezza';

  @override
  String get hwKernel => 'Kernel';

  @override
  String get hwBuild => 'Numero build';

  @override
  String get hwUptime => 'Tempo di attività';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days g $hours h';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get hwProcessor => 'Processore';

  @override
  String get hwChipset => 'Chipset';

  @override
  String get hwHardwareCode => 'Codice hardware';

  @override
  String get hwCores => 'Core';

  @override
  String get hwMaxFreq => 'Frequenza max';

  @override
  String get hwArch => 'Architettura';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Memoria';

  @override
  String hwUsed(String amount) {
    return '$amount in uso';
  }

  @override
  String hwTotal(String amount) {
    return 'Totale $amount';
  }

  @override
  String get hwScreen => 'Schermo';

  @override
  String get hwResolution => 'Risoluzione';

  @override
  String get hwSizeApprox => 'Dimensione (circa)';

  @override
  String get hwDensity => 'Densità';

  @override
  String get hwRefresh => 'Frequenza di aggiornamento';

  @override
  String get hwFeatures => 'Funzioni hardware';

  @override
  String hwSensors(int count) {
    return 'Sensori ($count)';
  }

  @override
  String get hwInfo =>
      'I valori vengono letti dal sistema operativo del dispositivo. Alcuni produttori non condividono informazioni su chipset o frequenza.';

  @override
  String get hwVersion => 'Versione';

  @override
  String get hwDeviceName => 'Nome dispositivo';

  @override
  String get hwModelCode => 'Codice modello';

  @override
  String get featMobile => 'Rete mobile';

  @override
  String get featFingerprint => 'Impronta digitale';

  @override
  String get featFace => 'Sblocco col volto';

  @override
  String get featFlash => 'Flash';

  @override
  String get featFrontCamera => 'Fotocamera anteriore';

  @override
  String get featBarometer => 'Barometro';

  @override
  String get featStepCounter => 'Contapassi';

  @override
  String get featHeartRate => 'Sensore battito';

  @override
  String get featIr => 'Infrarossi (IR)';

  @override
  String get featCompass => 'Bussola';

  @override
  String get rootScanning => 'Analisi del dispositivo…';

  @override
  String get rootEmulatorInfo =>
      'L\'app è in esecuzione su un emulatore. Gli emulatori hanno spesso impostazioni di test, quindi alcuni avvisi sono normali.';

  @override
  String get rootChecksTitle => 'Controlli eseguiti';

  @override
  String get rootRescan => 'Ripeti analisi';

  @override
  String rootSummary(int count, int found) {
    return 'Controlli: $count · Avvisi: $found';
  }

  @override
  String get checkFound => 'Rilevato';

  @override
  String get checkClean => 'Pulito';

  @override
  String get rootCleanTitle => 'Nessun root trovato';

  @override
  String get rootWarnTitle => 'Nessun root, ma attenzione';

  @override
  String get rootDetectedTitle => 'Root rilevato';

  @override
  String get verdictCleanSub => 'Il tuo dispositivo sembra originale e sicuro.';

  @override
  String get verdictWarnSub =>
      'Nessun segno chiaro di root, ma alcune impostazioni di sicurezza sono state modificate.';

  @override
  String get verdictDetectedSub =>
      'Le restrizioni di sicurezza di questo dispositivo sembrano essere state rimosse.';

  @override
  String get rootInfoAndroid =>
      'Il root offre accesso completo da amministratore su Android. Sui dispositivi con root, app bancarie, Google Wallet e alcuni giochi potrebbero non funzionare e i malware possono fare più danni. Il root nascosto con strumenti come Magisk DenyList non è sempre rilevabile.';

  @override
  String get chkSuBinaryT => 'File su';

  @override
  String get chkSuBinaryD =>
      'Ricerca nel sistema del file su per l\'elevazione dei privilegi.';

  @override
  String get chkWhichSuT => 'Comando su';

  @override
  String get chkWhichSuD =>
      'Verificato se il comando \"su\" può essere eseguito.';

  @override
  String get chkTracesT => 'Tracce di Magisk / KernelSU';

  @override
  String get chkTracesD =>
      'Ricerca di cartelle lasciate dagli strumenti di root.';

  @override
  String get chkAppsT => 'App di gestione root';

  @override
  String get chkAppsD => 'Ricerca di app come Magisk, KernelSU e SuperSU.';

  @override
  String get chkTestKeysT => 'Sistema firmato con chiavi di test';

  @override
  String get chkTestKeysD => 'Il sistema è firmato con chiavi non ufficiali?';

  @override
  String get chkPropsT => 'Impostazioni di sistema non sicure';

  @override
  String get chkPropsD => 'Impostazioni di sistema debuggable e secure.';

  @override
  String get chkSystemRwT => 'Partizione di sistema scrivibile';

  @override
  String get chkSystemRwD => 'La partizione di sistema è montata in scrittura?';

  @override
  String get chkBootloaderT => 'Blocco del bootloader';

  @override
  String get chkBootloaderD =>
      'Il bootloader è sbloccato? (Necessario per il root.)';
}
