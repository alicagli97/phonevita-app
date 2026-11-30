// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'PhoneVita';

  @override
  String get appTagline => 'Teste, limpe e cuide do seu aparelho.';

  @override
  String get ready => 'Pronto';

  @override
  String get start => 'Iniciar';

  @override
  String get stop => 'Parar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Entendi';

  @override
  String get waitingData => 'Aguardando dados…';

  @override
  String get on => 'Ativado';

  @override
  String get off => 'Desativado';

  @override
  String get unknown => 'Desconhecido';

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
  String get toolSpeakerTitle => 'Limpador de alto-falante';

  @override
  String get toolSpeakerSub => 'Expulse água e poeira com som';

  @override
  String get toolPixelTitle => 'Reparar pixels';

  @override
  String get toolPixelSub => 'Reative pixels travados com ciclos de cor';

  @override
  String get toolScreenTitle => 'Teste de tela';

  @override
  String get toolScreenSub => 'Toque e pixels mortos';

  @override
  String get toolCameraTitle => 'Teste de câmera';

  @override
  String get toolCameraSub => 'Câmera frontal/traseira e lente';

  @override
  String get toolMicTitle => 'Teste de microfone';

  @override
  String get toolMicSub => 'Grave, ouça e veja o nível';

  @override
  String get toolPortTitle => 'Limpador da entrada de carga';

  @override
  String get toolPortSub => 'Vibração + som de baixa frequência';

  @override
  String get toolVibrationTitle => 'Teste de vibração';

  @override
  String get toolVibrationSub => 'Teste o motor de vibração';

  @override
  String get toolSensorTitle => 'Teste de sensores';

  @override
  String get toolSensorSub => 'Acelerômetro, giroscópio, bússola, digital';

  @override
  String get toolBatteryTitle => 'Status da bateria';

  @override
  String get toolBatterySub => 'Nível, saúde, temperatura';

  @override
  String get toolHardwareTitle => 'Info de hardware';

  @override
  String get toolHardwareSub => 'Processador, RAM, armazenamento, tela';

  @override
  String get toolRootTitle => 'Verificação de root';

  @override
  String get toolRootSub => 'Analise a segurança do aparelho';

  @override
  String get flashWarningTitle => 'Aviso de fotossensibilidade';

  @override
  String get flashWarningBody =>
      'Esta ferramenta exibe cores piscando rapidamente. Não use se você tem histórico de epilepsia fotossensível. Evite olhar diretamente para a tela durante o uso.';

  @override
  String get speakerModeStandard => 'Padrão · 165 Hz';

  @override
  String get speakerModeIntense => 'Intenso · Varredura';

  @override
  String get speakerStart => 'Iniciar limpeza';

  @override
  String get speakerDone =>
      'Limpeza concluída. Repita 2 ou 3 vezes se necessário.';

  @override
  String get speakerInfo =>
      'Aumente o volume ao máximo e segure o celular com o alto-falante virado para baixo. A vibração de baixa frequência ajuda a expulsar água e poeira do alto-falante. Desconecte os fones de ouvido.';

  @override
  String get pixelInfo =>
      'Pixels travados (pontos que ficam sempre na mesma cor) às vezes voltam a funcionar com mudanças rápidas de cor. Pixels \"mortos\" totalmente pretos geralmente são defeito de hardware e não se resolvem por software. Use primeiro o teste de tela para encontrar o pixel com defeito.';

  @override
  String get pixelDuration => 'Duração';

  @override
  String get pixelMethod => 'Método';

  @override
  String get pixelCycleTitle => 'Ciclo de cores';

  @override
  String get pixelCycleSub =>
      'A tela inteira alterna entre vermelho, verde, azul, branco e preto';

  @override
  String get pixelNoiseTitle => 'Ruído';

  @override
  String get pixelNoiseSub => 'Blocos coloridos aleatórios em cada quadro';

  @override
  String get pixelStart => 'Iniciar reparo';

  @override
  String get pixelTapToStop => 'Toque na tela para parar.';

  @override
  String pixelRunning(String time) {
    return '$time · toque para parar';
  }

  @override
  String get screenTouchTitle => 'Teste de toque';

  @override
  String get screenTouchSub =>
      'Passe o dedo por todos os quadrados. Um quadrado que não fica verde indica que a tela não responde ao toque nessa área.';

  @override
  String get screenDeadPixelTitle => 'Teste de pixels mortos / travados';

  @override
  String get screenDeadPixelSub =>
      'A tela é preenchida com cores sólidas, uma de cada vez. Procure pontos de outra cor. Toque para ir para a próxima cor.';

  @override
  String get screenGradientTitle => 'Gradiente de cor';

  @override
  String get screenGradientSub => 'Verifique faixas de cor e tons irregulares.';

  @override
  String get screenInfo =>
      'Os problemas ficam mais visíveis com o brilho no máximo em um ambiente escuro.';

  @override
  String get touchDoneTitle => 'A tela de toque funciona';

  @override
  String get touchDoneBody => 'Todas as áreas da tela detectaram o seu toque.';

  @override
  String get colorBlack => 'Preto';

  @override
  String get colorWhite => 'Branco';

  @override
  String get colorRed => 'Vermelho';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorGray => 'Cinza';

  @override
  String get cameraNotFound => 'Nenhuma câmera foi encontrada neste aparelho.';

  @override
  String get cameraPermissionDenied =>
      'A permissão da câmera não foi concedida. Você pode permitir em Configurações > Apps.';

  @override
  String cameraOpenError(String error) {
    return 'Não foi possível abrir a câmera: $error';
  }

  @override
  String get cameraFront => 'Câmera frontal';

  @override
  String get cameraBack => 'Câmera traseira';

  @override
  String get cameraExternal => 'Câmera externa';

  @override
  String get cameraNoFlash => 'Esta câmera não tem flash.';

  @override
  String get flashTest => 'Testar flash';

  @override
  String get flashOff => 'Desligar flash';

  @override
  String get cameraInfo =>
      'Se a imagem estiver borrada ou embaçada, limpe a lente com um pano de microfibra em movimentos circulares. Papel-toalha e camisetas podem riscá-la. Se as manchas continuarem após a limpeza, pode haver umidade interna ou defeito.';

  @override
  String get micPermission =>
      'É necessária a permissão do microfone. Você pode permitir nas Configurações.';

  @override
  String micIdle(int seconds) {
    return 'Grave um trecho de $seconds segundos e ouça.';
  }

  @override
  String micRecording(int seconds) {
    return 'Gravando… $seconds s';
  }

  @override
  String get micRecorded => 'Gravação pronta. Ouça para verificar a clareza.';

  @override
  String get micPlaying => 'Reproduzindo…';

  @override
  String get micStartRecording => 'Iniciar gravação';

  @override
  String get micRecordAgain => 'Gravar novamente';

  @override
  String get micStopRecording => 'Parar gravação';

  @override
  String get micListen => 'Ouvir gravação';

  @override
  String get micVerdictLow =>
      'Muito pouco som foi detectado. O furo do microfone pode estar obstruído; limpe com cuidado usando uma escova macia e tente novamente.';

  @override
  String get micVerdictMedium =>
      'O microfone funciona, mas o nível está um pouco baixo.';

  @override
  String get micVerdictGood => 'O microfone capta o som com clareza.';

  @override
  String get micInfo =>
      'Segure o celular na distância normal de uma conversa e fale. A gravação fica no seu aparelho e nunca é enviada.';

  @override
  String portRunning(int seconds) {
    return 'Aplicando vibração… $seconds s';
  }

  @override
  String get portInfo =>
      'Segure o celular com a entrada virada para baixo. A vibração ajuda a soltar poeira e gotas de água. Para fiapos ou sujeira presos, desligue o celular e limpe a entrada com cuidado usando um palito de plástico ou uma escova seca e macia. Nunca use objetos de metal nem líquidos.';

  @override
  String get portWetInfo =>
      'Se a entrada estiver molhada, espere pelo menos 30 minutos para secar antes de carregar.';

  @override
  String get vibNoVibrator =>
      'Nenhum motor de vibração foi detectado ou a vibração está desativada.';

  @override
  String get vibBasicTests => 'Testes básicos';

  @override
  String get vibShort => 'Vibração curta';

  @override
  String get vibLong => 'Vibração longa (2 s)';

  @override
  String get vibHeartbeat => 'Padrão de batimento';

  @override
  String get vibSos => 'Padrão SOS';

  @override
  String get vibSuccess => 'Notificação de sucesso';

  @override
  String get vibStrength => 'Intensidade da vibração';

  @override
  String get vibStrengthHint =>
      'Vibra na intensidade escolhida quando você solta o controle deslizante.';

  @override
  String get vibInfo =>
      'Se a vibração estiver fraca, barulhenta ou ausente, verifique primeiro o modo silencioso e as opções de vibração em acessibilidade. Se estiver tudo certo, o motor de vibração pode estar com defeito.';

  @override
  String get sensorUnavailable =>
      'Este sensor não está disponível neste aparelho.';

  @override
  String get compass => 'Bússola';

  @override
  String get compassUnavailable =>
      'Este aparelho não tem sensor magnético (bússola).';

  @override
  String get compassHint =>
      'Segure o celular na horizontal. Se houver desvio, calibre movendo o celular em forma de 8.';

  @override
  String get compassDirections => 'N,NE,L,SE,S,SO,O,NO';

  @override
  String get accelerometer => 'Acelerômetro';

  @override
  String get gyroscope => 'Giroscópio';

  @override
  String get magnetometer => 'Magnetômetro';

  @override
  String get total => 'Total';

  @override
  String get biometricTitle => 'Digital / Reconhecimento facial';

  @override
  String get biometricTest => 'Testar sensor biométrico';

  @override
  String get biometricWaiting => 'Aguardando…';

  @override
  String get biometricNone =>
      'Nenhuma digital ou rosto cadastrado. Adicione um bloqueio biométrico nas configurações do aparelho e tente novamente.';

  @override
  String get biometricReason => 'Autentique-se para testar o sensor biométrico';

  @override
  String biometricSuccess(String types) {
    return 'Sucesso. O sensor funciona ($types).';
  }

  @override
  String get biometricFailed =>
      'A autenticação não foi concluída. Tente novamente.';

  @override
  String biometricError(String error) {
    return 'Não foi possível iniciar o teste: $error';
  }

  @override
  String get bioFingerprint => 'digital';

  @override
  String get bioFace => 'reconhecimento facial';

  @override
  String get bioIris => 'íris';

  @override
  String get bioGeneric => 'biometria';

  @override
  String get sensorInfo =>
      'Com o celular parado sobre uma mesa, o total do acelerômetro deve ser cerca de 9,8 m/s² e os valores do giroscópio próximos de 0. Se os valores não mudarem ao girar o celular, o sensor pode estar com defeito.';

  @override
  String get batteryCharging => 'Carregando';

  @override
  String get batteryFull => 'Cheia';

  @override
  String get batteryDischarging => 'Não está carregando';

  @override
  String get batteryNotCharging => 'Conectado, sem carregar';

  @override
  String get batteryDetails => 'Detalhes';

  @override
  String get batteryStatus => 'Status';

  @override
  String get batterySaver => 'Economia de bateria';

  @override
  String get batteryHealth => 'Saúde da bateria';

  @override
  String get healthGood => 'Boa';

  @override
  String get healthOverheat => 'Superaquecida';

  @override
  String get healthDead => 'Esgotada (substituir)';

  @override
  String get healthOverVoltage => 'Sobretensão';

  @override
  String get healthCold => 'Fria demais';

  @override
  String get healthFailure => 'Falha';

  @override
  String get powerSource => 'Fonte de energia';

  @override
  String get plugAc => 'Carregador de tomada';

  @override
  String get plugUsb => 'USB';

  @override
  String get plugWireless => 'Sem fio';

  @override
  String get plugNone => 'Desconectado';

  @override
  String get temperature => 'Temperatura';

  @override
  String get voltage => 'Tensão';

  @override
  String get current => 'Corrente';

  @override
  String get technology => 'Tecnologia';

  @override
  String get batteryIosInfo =>
      'O iOS não compartilha a porcentagem de saúde da bateria com apps. Para ver: Ajustes > Bateria > Saúde e Carregamento da Bateria.';

  @override
  String get tips => 'Dicas';

  @override
  String tipHot(String temp) {
    return 'A bateria está quente ($temp °C). Tire o celular do sol e da capa e deixe esfriar; não carregue enquanto estiver quente.';
  }

  @override
  String get tipLow =>
      'Bateria fraca. Descarregar a bateria até 0% com frequência reduz a vida útil.';

  @override
  String get tip2080 =>
      'Para uma bateria mais duradoura, mantenha a carga entre 20% e 80% sempre que possível.';

  @override
  String get tipCharger =>
      'Use um carregador original ou certificado; nunca carregue o celular embaixo do travesseiro.';

  @override
  String hwLoadError(String error) {
    return 'Não foi possível ler as informações: $error';
  }

  @override
  String get hwEmulator => 'Emulador';

  @override
  String get hwSimulator => 'Simulador';

  @override
  String get hwSystem => 'Sistema';

  @override
  String get hwAndroidVersion => 'Versão do Android';

  @override
  String get hwApiLevel => 'Nível da API';

  @override
  String get hwSecurityPatch => 'Patch de segurança';

  @override
  String get hwKernel => 'Kernel';

  @override
  String get hwBuild => 'Número da versão';

  @override
  String get hwUptime => 'Tempo ligado';

  @override
  String uptimeDaysHours(int days, int hours) {
    return '$days d $hours h';
  }

  @override
  String uptimeHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get hwProcessor => 'Processador';

  @override
  String get hwChipset => 'Chipset';

  @override
  String get hwHardwareCode => 'Código de hardware';

  @override
  String get hwCores => 'Núcleos';

  @override
  String get hwMaxFreq => 'Frequência máx.';

  @override
  String get hwArch => 'Arquitetura';

  @override
  String get hwRam => 'RAM';

  @override
  String get hwStorage => 'Armazenamento';

  @override
  String hwUsed(String amount) {
    return '$amount em uso';
  }

  @override
  String hwTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String get hwScreen => 'Tela';

  @override
  String get hwResolution => 'Resolução';

  @override
  String get hwSizeApprox => 'Tamanho (aprox.)';

  @override
  String get hwDensity => 'Densidade';

  @override
  String get hwRefresh => 'Taxa de atualização';

  @override
  String get hwFeatures => 'Recursos de hardware';

  @override
  String hwSensors(int count) {
    return 'Sensores ($count)';
  }

  @override
  String get hwInfo =>
      'Os valores são lidos do sistema operacional do aparelho. Alguns fabricantes não informam o chipset ou a frequência.';

  @override
  String get hwVersion => 'Versão';

  @override
  String get hwDeviceName => 'Nome do aparelho';

  @override
  String get hwModelCode => 'Código do modelo';

  @override
  String get featMobile => 'Rede móvel';

  @override
  String get featFingerprint => 'Impressão digital';

  @override
  String get featFace => 'Desbloqueio facial';

  @override
  String get featFlash => 'Flash';

  @override
  String get featFrontCamera => 'Câmera frontal';

  @override
  String get featBarometer => 'Barômetro';

  @override
  String get featStepCounter => 'Contador de passos';

  @override
  String get featHeartRate => 'Sensor cardíaco';

  @override
  String get featIr => 'Infravermelho (IR)';

  @override
  String get featCompass => 'Bússola';

  @override
  String get rootScanning => 'Analisando o aparelho…';

  @override
  String get rootEmulatorInfo =>
      'O app está rodando em um emulador. Emuladores costumam ter configurações de teste, então alguns avisos são normais.';

  @override
  String get rootChecksTitle => 'Verificações realizadas';

  @override
  String get rootRescan => 'Analisar novamente';

  @override
  String rootSummary(int count, int found) {
    return 'Verificações: $count · Avisos: $found';
  }

  @override
  String get checkFound => 'Detectado';

  @override
  String get checkClean => 'Limpo';

  @override
  String get rootCleanTitle => 'Nenhum root encontrado';

  @override
  String get rootWarnTitle => 'Sem root, mas atenção';

  @override
  String get rootDetectedTitle => 'Root detectado';

  @override
  String get verdictCleanSub => 'Seu aparelho parece original e seguro.';

  @override
  String get verdictWarnSub =>
      'Não há sinais claros de root, mas algumas configurações de segurança foram alteradas.';

  @override
  String get verdictDetectedSub =>
      'As restrições de segurança deste aparelho parecem ter sido removidas.';

  @override
  String get rootInfoAndroid =>
      'Root significa acesso total de administrador no Android. Em aparelhos com root, apps de banco, Google Wallet e alguns jogos podem não funcionar, e malwares podem causar mais danos. Root escondido com ferramentas como Magisk DenyList nem sempre pode ser detectado.';

  @override
  String get chkSuBinaryT => 'Arquivo su';

  @override
  String get chkSuBinaryD =>
      'O sistema foi verificado em busca do arquivo su de elevação de privilégios.';

  @override
  String get chkWhichSuT => 'Comando su';

  @override
  String get chkWhichSuD =>
      'Foi testado se o comando \"su\" pode ser executado.';

  @override
  String get chkTracesT => 'Vestígios de Magisk / KernelSU';

  @override
  String get chkTracesD => 'Busca por pastas deixadas por ferramentas de root.';

  @override
  String get chkAppsT => 'App gerenciador de root';

  @override
  String get chkAppsD => 'Busca por apps como Magisk, KernelSU e SuperSU.';

  @override
  String get chkTestKeysT => 'Sistema assinado com chaves de teste';

  @override
  String get chkTestKeysD => 'O sistema está assinado com chaves não oficiais?';

  @override
  String get chkPropsT => 'Configurações de sistema inseguras';

  @override
  String get chkPropsD => 'Configurações de sistema debuggable e secure.';

  @override
  String get chkSystemRwT => 'Partição do sistema gravável';

  @override
  String get chkSystemRwD =>
      'A partição do sistema está montada como gravável?';

  @override
  String get chkBootloaderT => 'Bloqueio do bootloader';

  @override
  String get chkBootloaderD =>
      'O bootloader está desbloqueado? (Necessário para o root.)';
}
