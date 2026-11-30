// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Testez, nettoyez et entretenez votre appareil.';

  @override
  String get ready => 'Prêt';

  @override
  String get start => 'Démarrer';

  @override
  String get stop => 'Arrêter';

  @override
  String get cancel => 'Annuler';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Compris';

  @override
  String get waitingData => 'En attente de données…';

  @override
  String get on => 'Activé';

  @override
  String get off => 'Désactivé';

  @override
  String get unknown => 'Inconnu';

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
  String get toolSpeakerTitle => 'Nettoyeur de haut-parleur';

  @override
  String get toolSpeakerSub => 'Expulsez l\'eau et la poussière par le son';

  @override
  String get toolPixelTitle => 'Réparateur de pixels';

  @override
  String get toolPixelSub =>
      'Réveillez les pixels bloqués par cycles de couleurs';

  @override
  String get toolScreenTitle => 'Test de l\'écran';

  @override
  String get toolScreenSub => 'Tactile et pixels morts';

  @override
  String get toolCameraTitle => 'Test de l\'appareil photo';

  @override
  String get toolCameraSub => 'Caméra avant/arrière et objectif';

  @override
  String get toolMicTitle => 'Test du micro';

  @override
  String get toolMicSub => 'Enregistrez, réécoutez, voyez le niveau';

  @override
  String get toolPortTitle => 'Nettoyeur de port de charge';

  @override
  String get toolPortSub => 'Vibration + son basse fréquence';

  @override
  String get toolVibrationTitle => 'Test de vibration';

  @override
  String get toolVibrationSub => 'Essayez le moteur de vibration';

  @override
  String get toolSensorTitle => 'Test des capteurs';

  @override
  String get toolSensorSub => 'Accéléromètre, gyroscope, boussole, empreinte';

  @override
  String get toolBatteryTitle => 'État de la batterie';

  @override
  String get toolBatterySub => 'Niveau, santé, température';

  @override
  String get toolHardwareTitle => 'Infos matériel';

  @override
  String get toolHardwareSub => 'Processeur, RAM, stockage, écran';

  @override
  String get toolRootTitle => 'Vérification root';

  @override
  String get toolRootSub => 'Analysez la sécurité de l\'appareil';

  @override
  String get flashWarningTitle => 'Avertissement de photosensibilité';

  @override
  String get flashWarningBody =>
      'Cet outil affiche des couleurs qui clignotent rapidement. Ne l\'utilisez pas si vous avez des antécédents d\'épilepsie photosensible. Évitez de regarder l\'écran directement pendant l\'opération.';

  @override
  String get speakerModeStandard => 'Standard · 165 Hz';

  @override
  String get speakerModeIntense => 'Intense · Balayage';

  @override
  String get speakerStart => 'Lancer le nettoyage';

  @override
  String get speakerDone =>
      'Nettoyage terminé. Répétez 2 à 3 fois si nécessaire.';

  @override
  String get speakerInfo =>
      'Montez le volume au maximum et tenez le téléphone haut-parleur vers le bas. La vibration basse fréquence aide à expulser l\'eau et la poussière du haut-parleur. Débranchez les écouteurs.';

  @override
  String get pixelInfo =>
      'Les pixels bloqués (points toujours de la même couleur) peuvent parfois être réveillés par des changements de couleur rapides. Les pixels « morts » entièrement noirs sont généralement une panne matérielle et ne se réparent pas par logiciel. Utilisez d\'abord le test de l\'écran pour trouver le pixel défectueux.';

  @override
  String get pixelDuration => 'Durée';

  @override
  String get pixelMethod => 'Méthode';

  @override
  String get pixelCycleTitle => 'Cycle de couleurs';

  @override
  String get pixelCycleSub =>
      'Tout l\'écran alterne entre rouge, vert, bleu, blanc et noir';

  @override
  String get pixelNoiseTitle => 'Bruit';

  @override
  String get pixelNoiseSub => 'Blocs de couleurs aléatoires à chaque image';

  @override
  String get pixelStart => 'Lancer la réparation';

  @override
  String get pixelTapToStop => 'Touchez l\'écran pour arrêter.';

  @override
  String pixelRunning(String time) {
    return '$time · touchez pour arrêter';
  }

  @override
  String get screenTouchTitle => 'Test tactile';

  @override
  String get screenTouchSub =>
      'Passez le doigt sur chaque case. Une case qui ne devient pas verte signifie que l\'écran tactile ne répond pas à cet endroit.';

  @override
  String get screenDeadPixelTitle => 'Test des pixels morts / bloqués';

  @override
  String get screenDeadPixelSub =>
      'L\'écran se remplit de couleurs unies l\'une après l\'autre. Cherchez des points d\'une autre couleur. Touchez pour passer à la couleur suivante.';

  @override
  String get screenGradientTitle => 'Dégradé de couleurs';

  @override
  String get screenGradientSub =>
      'Vérifiez les bandes de couleur et les teintes irrégulières.';

  @override
  String get screenInfo =>
      'Les défauts se voient mieux avec la luminosité au maximum dans une pièce sombre.';

  @override
  String get touchDoneTitle => 'L\'écran tactile fonctionne';

  @override
  String get touchDoneBody =>
      'Toutes les zones de l\'écran ont détecté votre toucher.';

  @override
  String get colorBlack => 'Noir';

  @override
  String get colorWhite => 'Blanc';

  @override
  String get colorRed => 'Rouge';

  @override
  String get colorGreen => 'Vert';

  @override
  String get colorBlue => 'Bleu';

  @override
  String get colorGray => 'Gris';

  @override
  String get cameraNotFound => 'Aucune caméra trouvée sur cet appareil.';

  @override
  String get cameraPermissionDenied =>
      'L\'autorisation de la caméra n\'a pas été accordée. Vous pouvez l\'autoriser dans Réglages > Applications.';

  @override
  String cameraOpenError(String error) {
    return 'Impossible d\'ouvrir la caméra : $error';
  }

  @override
  String get cameraFront => 'Caméra avant';

  @override
  String get cameraBack => 'Caméra arrière';

  @override
  String get cameraExternal => 'Caméra externe';

  @override
  String get cameraNoFlash => 'Cette caméra n\'a pas de flash.';

  @override
  String get flashTest => 'Tester le flash';

  @override
  String get flashOff => 'Éteindre le flash';

  @override
  String get cameraInfo =>
      'Si l\'image est floue ou voilée, essuyez l\'objectif avec un chiffon microfibre en mouvements circulaires. Le papier essuie-tout et les t-shirts peuvent le rayer. Si des taches persistent après nettoyage, il peut y avoir de l\'humidité à l\'intérieur ou une panne.';

  @override
  String get micPermission =>
      'L\'autorisation du micro est requise. Vous pouvez l\'autoriser dans les Réglages.';

  @override
  String micIdle(int seconds) {
    return 'Enregistrez un extrait de $seconds secondes et réécoutez-le.';
  }

  @override
  String micRecording(int seconds) {
    return 'Enregistrement… $seconds s';
  }

  @override
  String get micRecorded =>
      'Enregistrement prêt. Écoutez-le pour vérifier la clarté.';

  @override
  String get micPlaying => 'Lecture…';

  @override
  String get micStartRecording => 'Démarrer l\'enregistrement';

  @override
  String get micRecordAgain => 'Réenregistrer';

  @override
  String get micStopRecording => 'Arrêter l\'enregistrement';

  @override
  String get micListen => 'Écouter l\'enregistrement';

  @override
  String get micVerdictLow =>
      'Très peu de son a été détecté. L\'orifice du micro est peut-être obstrué ; nettoyez-le doucement avec une brosse souple et réessayez.';

  @override
  String get micVerdictMedium =>
      'Le micro fonctionne, mais le niveau est un peu faible.';

  @override
  String get micVerdictGood => 'Le micro capte le son clairement.';

  @override
  String get micInfo =>
      'Tenez le téléphone à distance normale de conversation et parlez. L\'enregistrement reste sur votre appareil et n\'est jamais envoyé.';

  @override
  String portRunning(int seconds) {
    return 'Vibration en cours… $seconds s';
  }

  @override
  String get portInfo =>
      'Tenez le téléphone port vers le bas. La vibration aide à décoller la poussière et les gouttes d\'eau. Pour les peluches ou saletés incrustées, éteignez le téléphone et nettoyez délicatement le port avec un cure-dent en plastique ou une brosse sèche et souple. N\'utilisez jamais d\'objet métallique ni de liquide.';

  @override
  String get portWetInfo =>
      'Si le port est mouillé, attendez au moins 30 minutes qu\'il sèche avant de charger.';

  @override
  String get vibNoVibrator =>
      'Aucun moteur de vibration détecté, ou la vibration est désactivée.';

  @override
  String get vibBasicTests => 'Tests de base';

  @override
  String get vibShort => 'Vibration courte';

  @override
  String get vibLong => 'Vibration longue (2 s)';

  @override
  String get vibHeartbeat => 'Motif battement de cœur';

  @override
  String get vibSos => 'Motif SOS';

  @override
  String get vibSuccess => 'Notification de réussite';

  @override
  String get vibStrength => 'Intensité de vibration';

  @override
  String get vibStrengthHint =>
      'Vibre à l\'intensité choisie lorsque vous relâchez le curseur.';

  @override
  String get vibInfo =>
      'Si la vibration est faible, bruyante ou absente, vérifiez d\'abord le mode silencieux et les options de vibration dans l\'accessibilité. Si tout est correct, le moteur de vibration est peut-être défectueux.';

  @override
  String get sensorUnavailable =>
      'Ce capteur n\'est pas disponible sur cet appareil.';

  @override
  String get compass => 'Boussole';

  @override
  String get compassUnavailable =>
      'Cet appareil n\'a pas de capteur magnétique (boussole).';

  @override
  String get compassHint =>
      'Tenez le téléphone à plat. S\'il dérive, calibrez-le en dessinant un 8 dans l\'air.';

  @override
  String get compassDirections => 'N,NE,E,SE,S,SO,O,NO';

  @override
  String get accelerometer => 'Accéléromètre';

  @override
  String get gyroscope => 'Gyroscope';

  @override
  String get magnetometer => 'Magnétomètre';

  @override
  String get total => 'Total';

  @override
  String get biometricTitle => 'Empreinte / Reconnaissance faciale';

  @override
  String get biometricTest => 'Tester le capteur biométrique';

  @override
  String get biometricWaiting => 'En attente…';

  @override
  String get biometricNone =>
      'Aucune empreinte ni aucun visage enregistré. Ajoutez un verrouillage biométrique dans les réglages et réessayez.';

  @override
  String get biometricReason =>
      'Authentifiez-vous pour tester le capteur biométrique';

  @override
  String biometricSuccess(String types) {
    return 'Réussi. Le capteur fonctionne ($types).';
  }

  @override
  String get biometricFailed =>
      'L\'authentification n\'a pas abouti. Veuillez réessayer.';

  @override
  String biometricError(String error) {
    return 'Impossible de lancer le test : $error';
  }

  @override
  String get bioFingerprint => 'empreinte';

  @override
  String get bioFace => 'reconnaissance faciale';

  @override
  String get bioIris => 'iris';

  @override
  String get bioGeneric => 'biométrie';

  @override
  String get sensorInfo =>
      'Téléphone immobile sur une table, le total de l\'accéléromètre doit être d\'environ 9,8 m/s² et les valeurs du gyroscope proches de 0. Si les valeurs ne changent pas quand vous tournez le téléphone, le capteur est peut-être défectueux.';

  @override
  String get batteryCharging => 'En charge';

  @override
  String get batteryFull => 'Pleine';

  @override
  String get batteryDischarging => 'Pas en charge';

  @override
  String get batteryNotCharging => 'Branché, pas en charge';

  @override
  String get batteryDetails => 'Détails';

  @override
  String get batteryStatus => 'État';

  @override
  String get batterySaver => 'Économiseur de batterie';

  @override
  String get batteryHealth => 'Santé de la batterie';

  @override
  String get healthGood => 'Bonne';

  @override
  String get healthOverheat => 'Surchauffe';

  @override
  String get healthDead => 'Morte (à remplacer)';

  @override
  String get healthOverVoltage => 'Surtension';

  @override
  String get healthCold => 'Trop froide';

  @override
  String get healthFailure => 'Défaillance';

  @override
  String get powerSource => 'Source d\'alimentation';

  @override
  String get plugAc => 'Adaptateur secteur';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Sans fil';

  @override
  String get plugNone => 'Non branché';

  @override
  String get temperature => 'Température';

  @override
  String get voltage => 'Tension';

  @override
  String get current => 'Courant';

  @override
  String get technology => 'Technologie';

  @override
  String get batteryIosInfo =>
      'iOS ne partage pas le pourcentage de santé de la batterie avec les apps. Pour le voir : Réglages > Batterie > État et charge de la batterie.';

  @override
  String get tips => 'Conseils';

  @override
  String tipHot(String temp) {
    return 'La batterie est chaude ($temp °C). Sortez le téléphone du soleil et de sa coque et laissez-le refroidir ; ne le chargez pas tant qu\'il est chaud.';
  }

  @override
  String get tipLow =>
      'Batterie faible. Vider régulièrement la batterie à 0 % réduit sa durée de vie.';

  @override
  String get tip2080 =>
      'Pour prolonger la vie de la batterie, gardez la charge entre 20 % et 80 % si possible.';

  @override
  String get tipCharger =>
      'Utilisez un chargeur d\'origine ou certifié ; ne chargez jamais le téléphone sous un oreiller.';

  @override
  String hwLoadError(String error) {
    return 'Impossible de lire les informations : $error';
  }

  @override
  String get hwEmulator => 'Émulateur';

  @override
  String get hwSimulator => 'Simulateur';

  @override
  String get hwSystem => 'Système';

  @override
  String get hwAndroidVersion => 'Version d\'Android';

  @override
  String get hwApiLevel => 'Niveau d\'API';

  @override
  String get hwSecurityPatch => 'Correctif de sécurité';

  @override
  String get hwKernel => 'Noyau';

  @override
  String get hwBuild => 'Numéro de build';

  @override
  String get hwUptime => 'Temps de fonctionnement';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days j $hours h';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get hwProcessor => 'Processeur';

  @override
  String get hwChipset => 'Puce';

  @override
  String get hwHardwareCode => 'Code matériel';

  @override
  String get hwCores => 'Cœurs';

  @override
  String get hwMaxFreq => 'Fréquence max.';

  @override
  String get hwArch => 'Architecture';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Stockage';

  @override
  String hwUsed(String amount) {
    return '$amount utilisés';
  }

  @override
  String hwTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String get hwScreen => 'Écran';

  @override
  String get hwResolution => 'Résolution';

  @override
  String get hwSizeApprox => 'Taille (env.)';

  @override
  String get hwDensity => 'Densité';

  @override
  String get hwRefresh => 'Fréquence d\'affichage';

  @override
  String get hwFeatures => 'Fonctions matérielles';

  @override
  String hwSensors(int count) {
    return 'Capteurs ($count)';
  }

  @override
  String get hwInfo =>
      'Les valeurs proviennent du système d\'exploitation de l\'appareil. Certains fabricants ne communiquent pas la puce ou la fréquence.';

  @override
  String get hwVersion => 'Version';

  @override
  String get hwDeviceName => 'Nom de l\'appareil';

  @override
  String get hwModelCode => 'Code du modèle';

  @override
  String get featMobile => 'Réseau mobile';

  @override
  String get featFingerprint => 'Empreinte digitale';

  @override
  String get featFace => 'Déverrouillage facial';

  @override
  String get featFlash => 'Flash';

  @override
  String get featFrontCamera => 'Caméra avant';

  @override
  String get featBarometer => 'Baromètre';

  @override
  String get featStepCounter => 'Podomètre';

  @override
  String get featHeartRate => 'Capteur cardiaque';

  @override
  String get featIr => 'Infrarouge (IR)';

  @override
  String get featCompass => 'Boussole';

  @override
  String get rootScanning => 'Analyse de l\'appareil…';

  @override
  String get rootEmulatorInfo =>
      'L\'app s\'exécute dans un émulateur. Les émulateurs ont souvent des réglages de test, certains avertissements sont donc normaux.';

  @override
  String get rootChecksTitle => 'Vérifications effectuées';

  @override
  String get rootRescan => 'Relancer l\'analyse';

  @override
  String rootSummary(int count, int found) {
    return 'Vérifications : $count · Alertes : $found';
  }

  @override
  String get checkFound => 'Détecté';

  @override
  String get checkClean => 'Sain';

  @override
  String get rootCleanTitle => 'Aucun root détecté';

  @override
  String get rootWarnTitle => 'Pas de root, mais prudence';

  @override
  String get rootDetectedTitle => 'Root détecté';

  @override
  String get verdictCleanSub => 'Votre appareil semble d\'origine et sécurisé.';

  @override
  String get verdictWarnSub =>
      'Aucun signe clair de root, mais certains réglages de sécurité ont été modifiés.';

  @override
  String get verdictDetectedSub =>
      'Les restrictions de sécurité de cet appareil semblent avoir été supprimées.';

  @override
  String get rootInfoAndroid =>
      'Le root donne un accès administrateur complet sur Android. Sur un appareil rooté, les applis bancaires, Google Wallet et certains jeux peuvent ne pas fonctionner, et les logiciels malveillants peuvent faire plus de dégâts. Un root masqué avec des outils comme Magisk DenyList n\'est pas toujours détectable.';

  @override
  String get chkSuBinaryT => 'Fichier su';

  @override
  String get chkSuBinaryD =>
      'Recherche du fichier su d\'élévation de privilèges dans le système.';

  @override
  String get chkWhichSuT => 'Commande su';

  @override
  String get chkWhichSuD => 'Test de l\'exécution de la commande « su ».';

  @override
  String get chkTracesT => 'Traces de Magisk / KernelSU';

  @override
  String get chkTracesD =>
      'Recherche des dossiers laissés par les outils de root.';

  @override
  String get chkAppsT => 'App de gestion du root';

  @override
  String get chkAppsD => 'Recherche d\'apps comme Magisk, KernelSU et SuperSU.';

  @override
  String get chkTestKeysT => 'Système signé avec des clés de test';

  @override
  String get chkTestKeysD =>
      'Le système est-il signé avec des clés non officielles ?';

  @override
  String get chkPropsT => 'Réglages système non sécurisés';

  @override
  String get chkPropsD => 'Réglages système debuggable et secure.';

  @override
  String get chkSystemRwT => 'Partition système inscriptible';

  @override
  String get chkSystemRwD =>
      'La partition système est-elle montée en écriture ?';

  @override
  String get chkBootloaderT => 'Verrouillage du bootloader';

  @override
  String get chkBootloaderD =>
      'Le bootloader est-il déverrouillé ? (Nécessaire pour le root.)';
}
