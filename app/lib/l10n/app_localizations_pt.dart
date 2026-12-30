// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Visão geral';

  @override
  String get navAccounts => 'Contas';

  @override
  String get navSettings => 'Configurações';

  @override
  String get stateConnected => 'Conectado';

  @override
  String get stateConnecting => 'Conectando…';

  @override
  String get stateWaiting => 'Aguardando';

  @override
  String get waitingForAccount =>
      'Adicione uma Firefox Account na página Contas para conectar.';

  @override
  String get waitingForEnabledAccount =>
      'Todas as contas estão desativadas. Ative uma na página Contas.';

  @override
  String get stateError => 'Erro';

  @override
  String get stateUnknown => 'Desconhecido';

  @override
  String get restartProxy => 'Reiniciar o proxy';

  @override
  String copied(String value) {
    return '$value copiado';
  }

  @override
  String get activeAccount => 'Conta ativa';

  @override
  String get noActiveAccount => 'Nenhuma conta ativa';

  @override
  String get quotaNotRead => 'Franquia ainda não verificada';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String usedOf(String used, String limit) {
    return '$used de $limit usados';
  }

  @override
  String resets(String date) {
    return 'zera em $date';
  }

  @override
  String switchAt(int percent) {
    return 'Troca de conta em $percent%';
  }

  @override
  String get publicIp => 'IP público';

  @override
  String get testConnection => 'Testar conexão';

  @override
  String get testing => 'Testando…';

  @override
  String get testFailed => 'Falhou';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'agora mesmo';

  @override
  String minutesAgo(int n) {
    return 'há $n min';
  }

  @override
  String hoursAgo(int n) {
    return 'há $n h';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'às $time';
  }

  @override
  String durationDays(int d, int h) {
    return '${d}d ${h}h';
  }

  @override
  String durationHours(int h, int m) {
    return '${h}h ${m}min';
  }

  @override
  String durationMinutes(int m, int s) {
    return '${m}min ${s}s';
  }

  @override
  String durationSeconds(int s) {
    return '${s}s';
  }

  @override
  String accountsGuide(String size) {
    return 'Cada Firefox Account tem $size de franquia por mês. Você pode adicionar várias: quando uma acaba, o app passa sozinho para a próxima.';
  }

  @override
  String get accountsGuideUnlimited =>
      'As contas Firefox têm dados ilimitados no momento.';

  @override
  String accountsOrderNote(int percent) {
    return 'Na ordem desta lista: cada uma até $percent%, a última até acabarem os dados.';
  }

  @override
  String get addAccount => 'Adicionar conta';

  @override
  String lowQuotaNotice(String size) {
    return 'A franquia desta conta está acabando. Adicione outra conta para ter mais $size.';
  }

  @override
  String get noAccounts => 'Nenhuma conta ainda';

  @override
  String get noAccountsHint => 'Adicione uma Firefox Account para conectar.';

  @override
  String get delayTestFailed =>
      'Não foi possível medir o atraso dos servidores. Verifique sua internet.';

  @override
  String get delayFromLastTest => 'Do teste anterior';

  @override
  String get createAccountTitle => 'Não tem uma Firefox Account?';

  @override
  String get createAccountHint =>
      'Crie uma grátis em accounts.firefox.com, depois volte e toque em Adicionar conta.';

  @override
  String get moveUp => 'Mover para cima';

  @override
  String get moveDown => 'Mover para baixo';

  @override
  String get statusActive => 'Ativa';

  @override
  String get statusReady => 'Pronta';

  @override
  String get statusNeedsSignIn => 'Requer login';

  @override
  String get statusRefused => 'Recusada';

  @override
  String get statusReserved => 'Reservada';

  @override
  String get statusUnavailable => 'Indisponível';

  @override
  String statusUnavailableUntil(String date) {
    return 'Indisponível até $date';
  }

  @override
  String get statusDisabled => 'Desativada';

  @override
  String get statusEnabled => 'Ativada';

  @override
  String get useNow => 'Usar agora';

  @override
  String get signInAgain => 'Entrar novamente';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Esta conta usou $percent% dos dados, então a próxima assumiu.';
  }

  @override
  String get reasonQuotaExhausted =>
      'A franquia deste mês acabou; volta a ser usada após a renovação mensal.';

  @override
  String get reasonSignInRequired => 'Entre de novo para usar esta conta.';

  @override
  String get reasonSignInConfirm =>
      'A Mozilla pede para confirmar o login: toque em «Entrar novamente» (só o código é necessário).';

  @override
  String reasonSignInFailed(String detail) {
    return 'O login automático falhou ($detail). Entre de novo.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'O último login automático parou de funcionar logo depois; a próxima tentativa é às $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'O login automático não terminou ($detail); nova tentativa às $time.';
  }

  @override
  String get reasonNotEntitled =>
      'A Mozilla recusou esta conta. Entre nela de novo; se for recusada outra vez, a Mozilla não dá a VPN a esta conta (muitas vezes uma com e-mail temporário), então adicione outra conta.';

  @override
  String get more => 'Mais';

  @override
  String get refreshQuota => 'Atualizar franquia';

  @override
  String get remove => 'Remover';

  @override
  String get removeTitle => 'Remover conta?';

  @override
  String removeBody(String name) {
    return '$name e o login salvo serão removidos deste computador. Você pode adicioná-la novamente depois.';
  }

  @override
  String get unlimitedQuota => 'Franquia ilimitada';

  @override
  String get signInTitle => 'Entrar';

  @override
  String get signInIntro => 'Entre com uma Firefox Account.';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Digite o e-mail da conta';

  @override
  String get password => 'Senha';

  @override
  String get passwordEmpty => 'Digite a senha';

  @override
  String get show => 'Mostrar';

  @override
  String get hide => 'Ocultar';

  @override
  String get signIn => 'Entrar';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get done => 'Concluído';

  @override
  String get close => 'Fechar';

  @override
  String get noBrowserTitle => 'Não há navegador neste dispositivo';

  @override
  String get noBrowserText =>
      'Abra este endereço no seu celular ou computador:';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get signingIn => 'Entrando…';

  @override
  String get accountReady => 'Conta pronta';

  @override
  String get accountReadyHint => 'Ela foi adicionada ao final da lista.';

  @override
  String get captchaLabel => 'Caracteres da imagem';

  @override
  String get codeLabel => 'Código';

  @override
  String get captchaBroken => 'Não foi possível mostrar a imagem do CAPTCHA.';

  @override
  String stepEmailCode(String email) {
    return 'A Mozilla enviou um código para $email. Digite-o aqui.';
  }

  @override
  String get stepTotp => 'Digite o código do seu app autenticador.';

  @override
  String stepUnblockCode(String email) {
    return 'A Mozilla considerou este login incomum e enviou um código de desbloqueio para $email. Digite-o aqui.';
  }

  @override
  String get stepCaptcha => 'Digite os caracteres da imagem.';

  @override
  String stepEmailLink(String email) {
    return 'Abra o link de confirmação que a Mozilla enviou para $email. O app continua automaticamente.';
  }

  @override
  String get signInFailed => 'A conta não foi adicionada.';

  @override
  String get signInCancelled => 'Entrada cancelada.';

  @override
  String get signInNoAccount => 'Não existe Firefox Account com este e-mail.';

  @override
  String get signInNoAccountHint =>
      'Confira o e-mail, ou crie com ele uma Firefox Account gratuita no site da Mozilla, confirme-a pela sua caixa de entrada e depois adicione-a aqui.';

  @override
  String get createAccountButton => 'Criar uma Firefox Account';

  @override
  String get signInWrongPassword => 'Senha incorreta.';

  @override
  String get signInNoPassword =>
      'Esta conta não tem senha: foi criada com o login do Google ou da Apple. Defina uma senha e depois entre aqui com ela.';

  @override
  String get setPasswordButton => 'Definir senha';

  @override
  String get signInTooManyAttempts =>
      'Tentativas demais. Aguarde um pouco e tente de novo.';

  @override
  String get signInUnblockRejected =>
      'O código de desbloqueio não foi aceito. Use o código do e-mail mais recente da Mozilla.';

  @override
  String get signInWrongCode =>
      'Código errado ou expirado. Use o código do e-mail mais recente da Mozilla; um código antigo para de funcionar quando um novo é enviado.';

  @override
  String get signInWrongTotp =>
      'Código errado. Digite o código que o app autenticador mostra agora.';

  @override
  String get signInTooManyCodes =>
      'Códigos errados demais. Comece a entrada de novo.';

  @override
  String get signInTimedOut => 'A entrada demorou demais. Comece de novo.';

  @override
  String get signInNetwork =>
      'Não foi possível alcançar a Mozilla. Verifique sua internet e tente de novo.';

  @override
  String get signInDns =>
      'O DNS não respondeu. Ative o DNS do sistema nas configurações, ou redefina as configurações.';

  @override
  String get coreConnecting => 'Conectando ao núcleo…';

  @override
  String get coreLost =>
      'A conexão com o núcleo foi perdida. Tentando novamente…';

  @override
  String get cantReachCore => 'Não foi possível conectar ao núcleo';

  @override
  String get startingCore => 'Iniciando o núcleo…';

  @override
  String get retry => 'Tentar de novo';

  @override
  String errNoCore(String path) {
    return 'O núcleo não foi encontrado na pasta do app ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'O núcleo parou: $detail';
  }

  @override
  String get errNotAnswering => 'O núcleo não está respondendo.';

  @override
  String get errRefused =>
      'O núcleo recusou a conexão; talvez ele pertença a outra cópia do app.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsNoMatch => 'Nenhum resultado';

  @override
  String get sectionGeneral => 'Geral';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get closeBehavior => 'Ao fechar a janela';

  @override
  String get closeAsk => 'Perguntar sempre';

  @override
  String get closeTray => 'Minimizar para a bandeja';

  @override
  String get closeQuit => 'Sair do app';

  @override
  String get sectionConnection => 'Conexão';

  @override
  String get localProxy => 'Proxy local';

  @override
  String get systemProxy => 'Proxy do sistema';

  @override
  String get sectionRouting => 'Roteamento';

  @override
  String get routingDirect => 'Conexão direta para sites locais';

  @override
  String get routingDirectHint =>
      'Sites e IPs do país escolhido não passam pela VPN: abrem mais rápido e não gastam a franquia.';

  @override
  String get region => 'País';

  @override
  String get regionIr => 'Irã';

  @override
  String get regionCn => 'China';

  @override
  String get regionRu => 'Rússia';

  @override
  String get regionAf => 'Afeganistão';

  @override
  String get regionTr => 'Turquia';

  @override
  String get regionId => 'Indonésia';

  @override
  String get regionBr => 'Brasil';

  @override
  String get regionNone => 'Nenhum';

  @override
  String get saved => 'Salvo';

  @override
  String get dataFolder => 'Pasta de dados';

  @override
  String get openFolder => 'Abrir pasta';

  @override
  String get unofficialNote =>
      'Cliente não oficial. Sem vínculo com a Mozilla.';

  @override
  String get closeTitle => 'Fechar a janela?';

  @override
  String get closeBody =>
      'Minimizada na bandeja, a VPN continua conectada. Ao sair, ela é desligada.';

  @override
  String get rememberChoice => 'Lembrar minha escolha';

  @override
  String get minimizeToTray => 'Minimizar para a bandeja';

  @override
  String get quit => 'Sair';

  @override
  String get trayOpen => 'Abrir';

  @override
  String get trayQuit => 'Sair';

  @override
  String get trayProxyOnly => 'Somente serviço de proxy';

  @override
  String get traySetSystemProxy => 'Definir proxy do sistema';

  @override
  String errPortInUse(String port) {
    return 'A porta $port está sendo usada por outro programa, por isso o app não consegue se conectar ao núcleo.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'A porta $port está sendo usada por outro programa, por isso o proxy não consegue iniciar.';
  }

  @override
  String get changePort => 'Trocar porta';

  @override
  String get portDialogTitle => 'Escolha uma porta';

  @override
  String portDialogBody(String port) {
    return 'A porta $port está ocupada. Uma porta livre é sugerida abaixo; você pode digitar outra.';
  }

  @override
  String get portChangeBody =>
      'Os apps se conectam a esta porta. Escolha uma entre 1024 e 65535.';

  @override
  String get portLabel => 'Porta';

  @override
  String get portInvalid => 'Digite uma porta de 1024 a 65535';

  @override
  String get portBusy => 'Esta porta também está em uso';

  @override
  String get portInUse => 'Outro programa usa esta porta';

  @override
  String get save => 'Salvar';

  @override
  String get proxyPort => 'Porta do proxy';

  @override
  String get appPort => 'Porta do app';

  @override
  String get welcomeTitle => 'Boas-vindas';

  @override
  String get welcomeBody =>
      'Escolha seu idioma e seu país. Os sites do seu país abrem diretamente, sem a VPN: mais rápido e sem gastar a franquia.';

  @override
  String get start => 'Começar';

  @override
  String routingSuggestTitle(String country) {
    return '$country: abrir sites diretamente?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Sites e IPs do país escolhido ($country) abririam diretamente, sem a VPN. Você pode mudar isso em Roteamento.';
  }

  @override
  String get yes => 'Sim';

  @override
  String get notNow => 'Agora não';

  @override
  String get navServers => 'Servidores';

  @override
  String get navLogs => 'Logs';

  @override
  String get realDelay => 'Latência real';

  @override
  String noticePort(String port) {
    return 'O proxy da Mozilla não se conecta à porta $port. Apenas as portas 80, 443, 8080 e 8443 passam pela VPN.';
  }

  @override
  String get noticeCommand =>
      'Este tipo de conexão não é compatível com a VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count vezes, última às $time';
  }

  @override
  String get dismiss => 'Dispensar';

  @override
  String get modeRecommended => 'Recomendado';

  @override
  String get modeFastest => 'Mais rápido';

  @override
  String get modeRecommendedHint => 'A Mozilla escolhe o local para você.';

  @override
  String get modeFastestHint => 'O local com menor latência a cada conexão.';

  @override
  String get testDelay => 'Testar latência real';

  @override
  String get testingDelay => 'Testando… isso pode levar um minuto';

  @override
  String get search => 'Pesquisar';

  @override
  String get noAnswer => 'Sem resposta';

  @override
  String get noLocationAnswered =>
      'Nenhum servidor respondeu; os servidores estão bloqueados nesta internet. Ative o WARP nas Configurações para o app testar por ele.';

  @override
  String get noLocationAnsweredWarp =>
      'Nenhum servidor respondeu, nem pelo WARP. Tente outra internet.';

  @override
  String get noLocationAnsweredPlain =>
      'Nenhum servidor respondeu. Tente outra internet.';

  @override
  String get noLocationAnsweredWarpLater =>
      'Nenhum servidor respondeu. O WARP ainda está procurando um caminho; teste de novo daqui a pouco.';

  @override
  String get dataUsage => 'Uso de dados';

  @override
  String get usageToday => 'Hoje';

  @override
  String get usageYesterday => 'Ontem';

  @override
  String get usageNone => 'Nada foi usado ainda.';

  @override
  String get usageDown => 'Download';

  @override
  String get usageUp => 'Upload';

  @override
  String get usageVpn => 'Tráfego VPN';

  @override
  String get usageDirect => 'Tráfego direto';

  @override
  String get usageReset => 'Zerar o uso de dados';

  @override
  String get usageResetTitle => 'Zerar o uso de dados';

  @override
  String get usageResetBody =>
      'As estatísticas de uso de todos os dias serão apagadas, e isso não pode ser desfeito.';

  @override
  String get usageResetConfirm => 'Zerar';

  @override
  String get usageTotal => 'Total';

  @override
  String get usageAll => 'Tudo';

  @override
  String get usageWeek => 'Últimos 7 dias';

  @override
  String get usageMonth => 'Últimos 30 dias';

  @override
  String usagePage(int page, int pages) {
    return 'Página $page de $pages';
  }

  @override
  String get usageNewer => 'Dias mais recentes';

  @override
  String get usageOlder => 'Dias anteriores';

  @override
  String delayProgress(int done, int total) {
    return '$done de $total testados';
  }

  @override
  String get stopDelayTest => 'Parar';

  @override
  String testedAgo(String ago) {
    return 'Testado $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered de $total responderam';
  }

  @override
  String get noServers =>
      'Nenhum servidor ainda. Eles aparecem assim que o núcleo se conectar à Mozilla.';

  @override
  String get levelAll => 'Todos';

  @override
  String get filter => 'Filtrar';

  @override
  String get follow => 'Rolagem automática';

  @override
  String get clear => 'Limpar';

  @override
  String get copyAll => 'Copiar';

  @override
  String get logsCopied => 'Logs copiados';

  @override
  String get noLogs => 'Nenhuma linha de log ainda.';

  @override
  String get sectionAccounts => 'Troca automática de conta';

  @override
  String get switchThreshold => 'Trocar de conta em';

  @override
  String get switchThresholdHint =>
      'A próxima conta assume quando esta porcentagem da franquia for consumida.';

  @override
  String get signInMethod => 'Método de login';

  @override
  String get signInMethodBrowser => 'Entrar pelo navegador';

  @override
  String get signInMethodApi => 'Entrar diretamente';

  @override
  String get browserSignInBroken => 'Não foi possível abrir a página de login.';

  @override
  String get browserSignInBlocked =>
      'A Mozilla não concluiu a última etapa para adicionar a conta (HTTP 406).';

  @override
  String get browserSignInFallback => 'Entrar com e-mail e senha';

  @override
  String get backupExport => 'Salvar backup';

  @override
  String get backupImport => 'Importar backup';

  @override
  String backupSaved(String name) {
    return 'Salvo: $name';
  }

  @override
  String get backupImportTitle => 'Adicionar estas contas?';

  @override
  String get backupAccountExists => 'Já adicionada; o login virá do arquivo';

  @override
  String get backupImportAction => 'Adicionar';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contas adicionadas',
      one: '1 conta adicionada',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'Servidores DNS';

  @override
  String get dnsSystem => 'Sistema';

  @override
  String get dnsAuto => 'Automático (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Personalizado';

  @override
  String get dnsCustomHint =>
      'Um por linha: https://…/dns-query, tls://… ou um endereço IP.';

  @override
  String get dnsFallback => 'Usar o DNS do sistema como alternativa';

  @override
  String get testDns => 'Testar DNS';

  @override
  String get transport => 'Protocolo';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'Versão do IP';

  @override
  String get ipVersionAuto => 'Automático (IPv4 primeiro, depois IPv6)';

  @override
  String get ipVersionDual => 'Ambos ao mesmo tempo (dual-stack)';

  @override
  String get ipVersionV6First => 'IPv6 primeiro, depois IPv4';

  @override
  String get ipVersionV4 => 'Somente IPv4';

  @override
  String get ipVersionV6 => 'Somente IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'Tamanho do pacote da interface VPN, de 1280 a 9000. Vazio: automático.';

  @override
  String get tunMtuInvalid => 'Um número de 1280 a 9000, ou vazio';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Direto';

  @override
  String get directRulesHint =>
      'Os sites e endereços desta lista abrem sem a VPN, direto pela sua própria internet.';

  @override
  String get restoreRegionRules => 'Restaurar as regras do país';

  @override
  String get blockRules => 'Bloquear';

  @override
  String get blockRulesHint =>
      'Os sites e endereços desta lista são bloqueados: por exemplo, anúncios ou sites que você nunca quer abrir.';

  @override
  String get proxyRules => 'Sempre pelo proxy';

  @override
  String get proxyRulesHint =>
      'Os sites e endereços desta lista passam sempre pelo proxy, mesmo que também estejam na lista Direto ou Bloquear.';

  @override
  String get rulesTitle => 'Regras';

  @override
  String get ruleSyntaxTitle => 'Como escrever uma regra';

  @override
  String get resolveDomains => 'Aplicar regras de IP aos domínios';

  @override
  String get routingLists => 'Arquivos geo';

  @override
  String routingMissingTags(String rules) {
    return 'Deixadas de fora porque as listas não têm essa tag: $rules. Outra fonte de listas pode ter.';
  }

  @override
  String get listSourceNoIranTitle =>
      'Estas listas estão incompletas para o Irã';

  @override
  String listSourceNoIran(String source, String better) {
    return 'A $source não tem a lista de sites do Irã, então eles passam pela VPN. Para o Irã, $better é melhor.';
  }

  @override
  String get listSourceNoIranConfirm => 'Usar mesmo assim';

  @override
  String get listSource => 'Origem das listas';

  @override
  String get listSourceCustom => 'Definido manualmente';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Atualizado $ago';
  }

  @override
  String get updateLists => 'Atualizar os arquivos geo';

  @override
  String get listsUpdated => 'Os arquivos geo foram atualizados.';

  @override
  String get testDestination => 'Testar a rota de um site';

  @override
  String get destinationHint => 'Um nome, um endereço ou uma URL';

  @override
  String get check => 'Verificar';

  @override
  String get routeDirect => 'Vai direto';

  @override
  String get routeProxy => 'Passa pela VPN';

  @override
  String get routeBlock => 'Bloqueado';

  @override
  String ruleMatched(String rule) {
    return 'Regra: $rule';
  }

  @override
  String get portRefusedNote =>
      'O proxy da Mozilla não se conecta a esta porta.';

  @override
  String get sectionAdvanced => 'Avançado';

  @override
  String get tlsFragment => 'Fragmentação TLS';

  @override
  String get tlsFragmentAuto => 'Automático';

  @override
  String get tlsFragmentAutoHint =>
      'Testa outros métodos se a conexão normal falhar.';

  @override
  String get tlsFragmentOff => 'Desativado';

  @override
  String get tlsFragmentFirstByte => 'Primeiro byte';

  @override
  String get tlsFragmentSni => 'Nome do servidor (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Divide o cabeçalho TLS no primeiro byte (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Divide o nome do servidor (SNI) em vários pacotes TCP';

  @override
  String get tlsFragmentRecord => 'Registro TLS';

  @override
  String get tlsFragmentRecordHint =>
      'Divide o nome do servidor (SNI) em dois registros TLS';

  @override
  String get tlsFragmentOffHint => 'Conexão TLS normal';

  @override
  String get sectionBypass => 'Se a Mozilla estiver bloqueada';

  @override
  String get sharedRelay => 'Relay compartilhado';

  @override
  String get sharedRelayHint =>
      'Usar os relays compartilhados do aplicativo se a Mozilla bloquear sua região. Um relay pessoal ativado tem prioridade.';

  @override
  String get personalRelay => 'Relay pessoal';

  @override
  String get apiRelay => 'Servidor de retransmissão';

  @override
  String get apiRelayUse => 'Usar o servidor de retransmissão';

  @override
  String get apiRelayHint =>
      'Seu próprio Cloudflare Worker, ou relay.php na sua própria hospedagem.\nUsado só quando a Mozilla não responde diretamente: o login, as contas e a lista de servidores passam por ele, não o tráfego da VPN.';

  @override
  String get upstreamProxy => 'Proxy upstream';

  @override
  String get upstreamProxyOn => 'Proxy upstream ativado';

  @override
  String get upstreamProxyAddress => 'Endereço do proxy';

  @override
  String get upstreamProxyPort => 'Porta';

  @override
  String get upstreamProxyHint =>
      'A conexão com a Mozilla passa por este proxy, para redes que bloqueiam ou deixam a Mozilla lenta.\nSe o proxy roda neste dispositivo, deixe-o fora da VPN.';

  @override
  String get upstreamProxyInvalid =>
      'Digite o endereço do proxy, como 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Digite uma porta de 1 a 65535.';

  @override
  String get upstreamProxyOwn =>
      'Esse é o proxy do próprio aplicativo. Digite outro.';

  @override
  String get apiRelayInvalid => 'Deve ser um endereço https://.';

  @override
  String get listenAddress => 'Acesso ao proxy';

  @override
  String get listenLocal => '127.0.0.1 · somente este dispositivo';

  @override
  String get listenAll => '0.0.0.0 · todas as redes (LAN)';

  @override
  String get proxyUsername => 'Usuário do proxy';

  @override
  String get proxyPassword => 'Senha do proxy';

  @override
  String get proxyLoginHint =>
      'Os apps terão que usar este usuário e senha. Deixe os dois em branco para não exigir senha.';

  @override
  String get loginBothOrNone => 'Preencha os dois ou deixe os dois vazios.';

  @override
  String get proxyLogin => 'Usuário e senha do proxy';

  @override
  String get idleSleep => 'Pausar após inatividade de';

  @override
  String get sleepNever => 'Nunca';

  @override
  String sleepMinutes(int count) {
    return '$count minutos';
  }

  @override
  String get sleepHour => '1 hora';

  @override
  String get showPublicIp => 'Mostrar o IP público';

  @override
  String get speedInNotification => 'Mostrar a velocidade na notificação';

  @override
  String get showAppModeSwitch => 'Troca rápida de modo da VPN';

  @override
  String get liveTraffic => 'Velocidade atual';

  @override
  String get totalTraffic => 'Tráfego total';

  @override
  String get verboseLogs => 'Logs detalhados';

  @override
  String get webDashboard => 'Painel web';

  @override
  String get webDashboardOpen => 'Abrir';

  @override
  String get webDashboardHint => 'Configurações avançadas e mais ferramentas';

  @override
  String numberInvalid(int min, int max) {
    return 'Digite um número de $min a $max';
  }

  @override
  String get notifySwitchedTitle => 'Conta trocada';

  @override
  String notifySwitchedBody(String name) {
    return 'Usando agora $name.';
  }

  @override
  String get notifySignInTitle => 'Login necessário';

  @override
  String get notifySignInBody =>
      'Uma conta precisa fazer login novamente. Abra a página Contas.';

  @override
  String get navAbout => 'Sobre';

  @override
  String get appVersionLabel => 'Versão do app';

  @override
  String get coreVersionLabel => 'Versão do núcleo';

  @override
  String get checkUpdates => 'Verificar atualizações';

  @override
  String get checkingUpdates => 'Verificando…';

  @override
  String get upToDate => 'Você tem a versão mais recente.';

  @override
  String updateAvailable(String version) {
    return 'A versão $version está disponível.';
  }

  @override
  String updateRequired(String version) {
    return 'Atualize para a versão $version. Esta atualização é necessária.';
  }

  @override
  String get download => 'Baixar';

  @override
  String updateCheckFailed(String error) {
    return 'Não foi possível verificar atualizações: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'Não foi possível acessar o GitHub. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get updateNow => 'Atualizar';

  @override
  String updateDownloading(String version) {
    return 'Baixando a versão $version…';
  }

  @override
  String updateReady(String version) {
    return 'A versão $version está pronta para instalar.';
  }

  @override
  String updateInstalling(String version) {
    return 'Instalando a versão $version. O app vai fechar e abrir de novo.';
  }

  @override
  String updateFailed(String version) {
    return 'Não foi possível atualizar para a versão $version.';
  }

  @override
  String updateDone(String version) {
    return 'Atualizado para a versão $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'A atualização para a versão $version não terminou, então o app voltou para a versão anterior.';
  }

  @override
  String updateDenied(String version) {
    return 'O sistema não deixou o app substituir seus arquivos, então a versão $version não foi instalada. Baixe e instale manualmente.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'O macOS não deixou o app se atualizar para a versão $version. Permita o Arman VPN em System Settings › Privacy & Security › App Management, ou baixe a nova versão.';
  }

  @override
  String get repoNotSet => 'O repositório do GitHub ainda não foi definido.';

  @override
  String get sourceCode => 'Código-fonte';

  @override
  String get tapToConnect => 'Clique para conectar';

  @override
  String get tapToDisconnect => 'Clique para desconectar';

  @override
  String get startOnBoot => 'Iniciar com o sistema';

  @override
  String get connectOnStartup => 'Conectar ao iniciar o sistema';

  @override
  String get autostartShowsWindow => 'Mostrar a janela do app';

  @override
  String get proxyServiceActive => 'Serviço de proxy ativo';

  @override
  String get navHome => 'Início';

  @override
  String get groupApp => 'App';

  @override
  String get groupNetwork => 'Rede';

  @override
  String get stateOff => 'Desconectado';

  @override
  String get tapToConnectPhone => 'Toque para conectar';

  @override
  String get tapToDisconnectPhone => 'Toque para desconectar';

  @override
  String get tapToConnectTv => 'Pressione OK para conectar';

  @override
  String get tapToDisconnectTv => 'Pressione OK para desconectar';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Local recomendado';

  @override
  String dataLeftOf(String limit) {
    return 'de $limit';
  }

  @override
  String get homeLocation => 'Local';

  @override
  String get connectedTo => 'Conectado a';

  @override
  String get vpnNotAllowed =>
      'A VPN precisa da sua permissão. Toque no botão de novo e permita.';

  @override
  String get dataUsedTitle => 'Dados usados';

  @override
  String get monthlyData => 'Dados';

  @override
  String get bypassApps => 'Proxy por app';

  @override
  String get appClipboardImport => 'Importar da área de transferência';

  @override
  String get appClipboardExport => 'Exportar para a área de transferência';

  @override
  String get appClipboardUnavailable =>
      'Não foi possível acessar a área de transferência.';

  @override
  String get appClipboardNoMatches =>
      'Nenhum app instalado corresponde aos nomes de pacote na área de transferência.';

  @override
  String get appClipboardMerge => 'Mesclar';

  @override
  String get appClipboardReplace => 'Substituir';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Correspondências entre os apps instalados: $count. Quer adicioná-las à seleção atual ou substituir a seleção?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apps importados: $count.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nomes de pacote copiados: $count.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying =>
      'Não foi possível conectar. Verifique sua internet.';

  @override
  String get failUnreachable =>
      'Não foi possível alcançar os servidores da Mozilla. Tente outra conexão de internet.';

  @override
  String get failUpstreamProxy =>
      'Não foi possível alcançar a Mozilla pelo proxy upstream. Verifique se ele está em execução.';

  @override
  String get failInsideVpn => 'Esta internet já passa por uma VPN. Desative-a.';

  @override
  String get failRefused =>
      'O servidor da Mozilla recusou a conexão. Tente de novo em alguns minutos.';

  @override
  String get failLocationRefused =>
      'Este país não está disponível para sua conta. Escolha outro país.';

  @override
  String get useRecommendedLocation => 'Usar o local recomendado';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'País escolhido: $chosen. País do seu IP: $exit.';
  }

  @override
  String get failSignIn =>
      'O login desta conta expirou. Entre novamente na página Contas.';

  @override
  String get failQuota => 'Os dados deste mês acabaram. Adicione outra conta.';

  @override
  String get failNotEntitled =>
      'A Mozilla não permite que esta conta use a VPN. Adicione outra conta.';

  @override
  String get failRegion => 'A Mozilla não oferece o serviço no seu país.';

  @override
  String get failServer =>
      'O serviço da Mozilla está com um problema temporário. O app tentará de novo sozinho.';

  @override
  String get failNoAccount =>
      'Nenhuma conta está pronta. Abra a página Contas.';

  @override
  String get failTestSite =>
      'Conectado ao servidor, mas os sites não abrem. Tente outro país.';

  @override
  String get failOther => 'Não foi possível conectar. Tente de novo.';

  @override
  String get failNoInternet =>
      'Sem internet. Verifique o Wi-Fi ou os dados móveis.';

  @override
  String get waitingForNetwork => 'Aguardando conexão com a internet…';

  @override
  String proxyStartFailed(String port) {
    return 'O proxy não conseguiu iniciar na porta $port. Escolha outra porta.';
  }

  @override
  String get connectionSettings => 'Configurações de conexão';

  @override
  String get appModeExclude => 'Excluir apps selecionados';

  @override
  String get appModeInclude => 'Somente apps selecionados';

  @override
  String get appModeExcludeHint =>
      'Os apps selecionados se conectam diretamente, sem a VPN: por exemplo, apps de banco que recusam endereços estrangeiros.';

  @override
  String get appModeIncludeHint =>
      'Apenas os apps selecionados passam pela VPN; os outros se conectam diretamente.';

  @override
  String get modeAllApps => 'Todos os apps';

  @override
  String get modeAllAppsHint => 'Todos os apps passam pela VPN';

  @override
  String get modeSelectedApps => 'Apps selecionados';

  @override
  String get modeSelectedAppsHint => 'Somente os apps selecionados';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps pela VPN',
      one: '1 app pela VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps diretos',
      one: '1 app direto',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn =>
      'Todo o tráfego do telefone passa pela VPN.';

  @override
  String fromRegionList(String region) {
    return 'Sugerido pela lista: $region';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Modo de conexão';

  @override
  String get modeProxyHint =>
      'Apenas os apps configurados para usar o proxy passam por ele.';

  @override
  String get modeSystemProxyHint =>
      'O Windows e a maioria dos apps passam pelo proxy.';

  @override
  String get modeSystemProxyHintOther =>
      'Os navegadores e a maioria dos apps passam pelo proxy.';

  @override
  String get suggestedApps => 'Apps sugeridos';

  @override
  String get showSystemApps => 'Mostrar apps do sistema';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps sugeridos selecionados',
      one: '1 app sugerido selecionado',
      zero: 'Os apps sugeridos já estão selecionados',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Automático';

  @override
  String get locationsSection => 'Locais';

  @override
  String get dnsSummaryOk => 'O DNS criptografado está funcionando';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nomes não foram resolvidos',
      one: '1 nome não foi resolvido',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'via $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'O DNS da sua rede respondeu $count nomes com um endereço de bloqueio. Este app não usa esse DNS para eles.',
      one: 'O DNS da sua rede respondeu 1 nome com um endereço de bloqueio. Este app não usa esse DNS para ele.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Resposta:';

  @override
  String get dnsNetworkAnswer => 'DNS da rede:';

  @override
  String get dnsFiltered => 'filtrado';

  @override
  String get rulesSyntaxTitle => 'Uma regra por linha';

  @override
  String get ruleDomain => 'O site e seus subdomínios';

  @override
  String get ruleFull => 'Exatamente este nome';

  @override
  String get ruleKeyword => 'Nomes que contêm a palavra';

  @override
  String get ruleGeosite => 'Sites de uma tag nos arquivos geo';

  @override
  String get ruleGeoip => 'Endereços de um país nos arquivos geo';

  @override
  String get ruleIp => 'Um endereço ou uma rede';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Somente proxy';

  @override
  String get noNetwork =>
      'Sem conexão com a internet. Ative o Wi-Fi ou os dados móveis.';

  @override
  String get blockAds => 'Bloquear anúncios';

  @override
  String systemProxyTakenBy(String address) {
    return 'Outro programa mudou o proxy do sistema para $address, então o tráfego não passa pela VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Outro programa desativou o proxy do sistema, então o tráfego não passa pela VPN.';

  @override
  String get setSystemProxyAgain => 'Configurar de novo';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Todo o tráfego do $os passa pela VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'Aguardando permissão para instalar o serviço TUN…';

  @override
  String get tunInstallCancelled =>
      'O modo TUN precisa de permissão de administrador uma vez. Ela não foi dada, então o modo não mudou.';

  @override
  String tunInstallFailed(String error) {
    return 'Não foi possível instalar o serviço TUN: $error';
  }

  @override
  String get tunStarting => 'Iniciando o modo TUN…';

  @override
  String get tunFailed => 'O modo TUN não pôde iniciar. Tentando de novo…';

  @override
  String get tunLost => 'O modo TUN parou inesperadamente. Tentando de novo…';

  @override
  String get tunNotRunning =>
      'O serviço TUN não está em execução. Tentando de novo…';

  @override
  String get tunMissing => 'O serviço TUN não está instalado.';

  @override
  String get tunOutdated =>
      'O serviço TUN é mais antigo que este app. Instale-o de novo para usar o modo TUN.';

  @override
  String get tunAppOutdated =>
      'O serviço TUN é mais novo que este app. Atualize o app para usar o modo TUN.';

  @override
  String get tunBusy => 'Outra cópia do Arman VPN está usando o modo TUN.';

  @override
  String get tunNoDriver =>
      'O driver TUN do sistema não está disponível. Reinicie o computador e tente novamente.';

  @override
  String get tunInstall => 'Instalar';

  @override
  String get tunInstallAgain => 'Instalar de novo';

  @override
  String get trayTunMode => 'Modo TUN (todos os apps)';

  @override
  String get removeTunService => 'Remover o serviço TUN';

  @override
  String get removeTunServiceHint =>
      'Remove o serviço do sistema que o modo TUN usa. Escolher TUN de novo o instala outra vez.';

  @override
  String get tunServiceRemoved => 'O serviço TUN foi removido.';

  @override
  String get tunInstallPrompt =>
      'O Arman VPN quer instalar o serviço do modo TUN.';

  @override
  String get tunRemovePrompt =>
      'O Arman VPN quer remover o serviço do modo TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'Não foi possível remover o serviço TUN: $error';
  }

  @override
  String get sectionTun => 'Configurações de TUN';

  @override
  String get tunPrograms => 'Programas fora da VPN';

  @override
  String get tunProgramsHint =>
      'Eles se conectam diretamente, não pela Mozilla. Só para programas que funcionam sem VPN.';

  @override
  String get tunProgramsEmpty => 'Nenhum programa ainda.';

  @override
  String get addProgram => 'Adicionar programa';

  @override
  String get programFiles => 'Programas';

  @override
  String get tunProgramAll => 'Todo o tráfego direto';

  @override
  String get tunProgramAllHint => 'O programa inteiro se conecta diretamente.';

  @override
  String get tunProgramUdp => 'Só UDP direto';

  @override
  String get tunProgramUdpHint =>
      'Só o UDP dele se conecta diretamente; o resto passa pela VPN.';

  @override
  String get udpNoticeSetting => 'Aviso de UDP bloqueado';

  @override
  String udpNoticeBody(String program) {
    return 'O tráfego UDP de $program não passa pela VPN.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'O proxy upstream $address está neste computador, mas o programa dele não foi encontrado. Adicione-o a “Programas fora da VPN” (Configurações, TUN), ou as conexões dele voltam em loop para a VPN.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'O proxy upstream $address está neste computador e, no modo TUN, as conexões dele voltam em loop para a VPN. Use o modo de proxy do sistema ou um proxy em outro dispositivo.';
  }

  @override
  String get dontShowAgain => 'Não mostrar de novo';

  @override
  String get addRunningProgram => 'Dos programas em execução';

  @override
  String get addProgramFile => 'Escolher um arquivo…';

  @override
  String get addProgramName => 'Digitar um nome…';

  @override
  String get programNameHint =>
      'O nome do arquivo de um programa, como steam.exe; * significa qualquer texto (steam* são todos os programas do Steam).';

  @override
  String get runningProgramsEmpty => 'Nenhum outro programa está em execução.';

  @override
  String get tabLog => 'Log';

  @override
  String get tabConnections => 'Conexões';

  @override
  String get connectionsEmpty => 'Ainda não há conexões.';

  @override
  String connectionsOpen(int count) {
    return '$count abertas';
  }

  @override
  String get connTime => 'Hora';

  @override
  String get connRoute => 'Regra';

  @override
  String get connDestination => 'Destino';

  @override
  String get connInbound => 'Entrada';

  @override
  String get connProtocol => 'Protocolo';

  @override
  String get connColumns => 'Colunas';

  @override
  String get connTraffic => 'Tráfego';

  @override
  String get connDuration => 'Duração';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Direto';

  @override
  String get connRouteBlocked => 'Bloqueado';

  @override
  String get connRoutePort => 'Porta recusada';

  @override
  String get connRouteFailed => 'Falhou';

  @override
  String get testRelay => 'Testar o relé';

  @override
  String get relayTestTitle => 'Teste do relé';

  @override
  String get relayTestHint =>
      'Verifica apenas o relé. Não envia pedidos à Mozilla nem dados da conta.';

  @override
  String get relayTestPassed => 'O relé está pronto';

  @override
  String get relayTestFailed => 'Não foi possível confirmar o estado do relé';

  @override
  String get relayTestCopy => 'Copiar relatório';

  @override
  String get relayTestInterrupted =>
      'O teste terminou antes de receber um resultado completo.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Quando sua rede bloqueia a Mozilla, a conexão passa pelo WARP da Cloudflare.';

  @override
  String get warpUnavailable => 'WARP não está incluído nesta versão.';

  @override
  String get warpServer => 'Servidor do WARP';

  @override
  String get warpSitesSee => 'Os sites veem';

  @override
  String get warpLog => 'Registro do WARP';

  @override
  String get warpHelped => 'Conectado via WARP';

  @override
  String get warpNetwork => 'Sua rede';

  @override
  String get warpTest => 'Testar WARP';

  @override
  String get warpTesting => 'Testando…';

  @override
  String get warpTestFailed => 'Não funcionou';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'Saída própria do WARP';

  @override
  String get warpLogCopy => 'Copiar o registro';

  @override
  String get warpLogClear => 'Limpar o registro';

  @override
  String get warpPath => 'Caminho da conexão';

  @override
  String get warpOnlyWarnTitle => 'Usar só o WARP?';

  @override
  String get warpOnlyWarn =>
      'A Mozilla não será usada, e todas as conexões passarão pelo WARP. Tem certeza?';

  @override
  String get warpOnlyConfirm => 'Ativar';

  @override
  String get warpAdvanced => 'Configurações do WARP';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'Digite um domínio como chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      'Digite um IP e uma porta como 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Nomes sugeridos';

  @override
  String get warpSniInUse => 'em uso agora';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'Um número de 576 a 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'Só com HTTP/3';

  @override
  String get warpServices => 'Apps pelo WARP';

  @override
  String get warpServicesHint =>
      'Tudo o que você escolher ou adicionar aqui vai pelo WARP em vez do Mozilla. Se o WARP não estiver conectado, vai pelo Mozilla.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Outros sites';

  @override
  String get warpRulesHint => 'Domínios ou IPs, um por linha';

  @override
  String get warpOtherPorts => 'Portas que o Mozilla não suporta';

  @override
  String get warpOtherPortsHint =>
      'O tráfego TCP e UDP nestas portas vai pelo WARP.';

  @override
  String get failWarp =>
      'O WARP está procurando um caminho para conectar. Aguarde.';

  @override
  String get upstreamProxyTest => 'Testar';

  @override
  String get upstreamProxyWorks => 'O proxy funciona';

  @override
  String get upstreamProxyNoAnswer =>
      'Nenhuma resposta voltou por este proxy. Verifique o endereço, a porta e o login.';

  @override
  String get warpMode => 'Modo WARP';

  @override
  String get warpModeAuto => 'Automático';

  @override
  String get warpModeAutoHint =>
      'Conecta-se à Mozilla diretamente primeiro e, se falhar, pelo WARP.';

  @override
  String get warpModeAlways => 'Sempre pelo WARP';

  @override
  String get warpModeAlwaysHint =>
      'A conexão com a Mozilla sempre passa pelo WARP.';

  @override
  String get warpModeOnly => 'Só WARP';

  @override
  String get warpModeOnlyHint =>
      'A Mozilla fica de fora e tudo passa pelo WARP.';

  @override
  String get warpModeOff => 'Desativado';

  @override
  String get warpModeOffHint => 'O WARP não é usado.';

  @override
  String get failWarpGaveUp =>
      'O WARP não conseguiu conectar. Tente novamente.';

  @override
  String get resetSettings => 'Redefinir configurações';

  @override
  String get resetSettingsText =>
      'Tem certeza de que quer voltar às configurações padrão?';

  @override
  String get reset => 'Redefinir';

  @override
  String get resetSettingsDone => 'Configurações redefinidas';

  @override
  String get nyxConnect => 'Connect';

  @override
  String get nyxDisconnect => 'Disconnect';

  @override
  String get nyx3dDepth => '3D depth effects';

  @override
  String get nyxAcceptContinue => 'Accept & Continue';

  @override
  String get nyxAcceptNeeded => 'Accept the rules to continue.';

  @override
  String get nyxAcceptTerms => 'I accept the rules';

  @override
  String get nyxAccountsBackup => 'Firefox accounts and backup';

  @override
  String get nyxAddConfig => 'Add config';

  @override
  String get nyxAddConfigHint =>
      'Paste a subscription link, or one or more config links (vless, vmess, trojan, ss, hysteria2, tuic), one per line.';

  @override
  String get nyxAddConfigTitle => 'Add configs';

  @override
  String get nyxAdvanced => 'All network settings';

  @override
  String get nyxAdvancedHint =>
      'WARP, relay, TLS fragment, upstream proxy, and more';

  @override
  String nyxAllConfigs(int count) {
    return 'All $count configs';
  }

  @override
  String get nyxAllow => 'Allow';

  @override
  String get nyxAllowed => 'Allowed';

  @override
  String get nyxAnimatedBackground => 'Animated background';

  @override
  String get nyxAutoConnect => 'Auto-connect on start';

  @override
  String get nyxAutoSwitch => 'Auto-switch before full';

  @override
  String get nyxBeforeYouStart => 'Before you start';

  @override
  String get nyxBlurStrength => 'Blur strength';

  @override
  String nyxCacheCleared(String size) {
    return 'Cache cleared ($size)';
  }

  @override
  String get nyxClassicDashboard => 'Classic dashboard';

  @override
  String get nyxClearCache => 'Clear cache';

  @override
  String get nyxConfigs => 'Configs';

  @override
  String nyxConfigsAdded(int count) {
    return '$count configs added';
  }

  @override
  String nyxConfigsCount(int count) {
    return 'Configs ($count)';
  }

  @override
  String get nyxConfigsEmpty =>
      'No configs yet. Add a subscription link or paste config links.';

  @override
  String get nyxConnecting => 'Connecting…';

  @override
  String get nyxCore => 'Core';

  @override
  String get nyxCoreValue => 'Firefox · sing-box soon';

  @override
  String get nyxCreateFirefoxAccount => 'Create Firefox Account';

  @override
  String get nyxCredits =>
      'Based on Arman VPN (armanlife/arman-vpn-client). Free software under the GNU GPL-3.0: the source stays open.';

  @override
  String get nyxCustomColor => 'Custom color';

  @override
  String get nyxCustomDns => 'Custom DNS';

  @override
  String get nyxData => 'Data';

  @override
  String get nyxDelete => 'Delete';

  @override
  String get nyxEdgeConfirm => 'I\'ve added NyxonFX to the Edge panel';

  @override
  String get nyxEdgeNeeded =>
      'Add NyxonFX to the Edge panel and confirm it to continue.';

  @override
  String get nyxEdgeNotOpened =>
      'Couldn\'t open the settings. Open Settings › Display › Edge panels yourself.';

  @override
  String get nyxEdgeOpen => 'Open Edge panel settings';

  @override
  String get nyxEdgeOpenedDisplay =>
      'Display settings opened: tap Edge panels.';

  @override
  String get nyxEdgeOpenedSettings =>
      'Settings opened: go to Display › Edge panels.';

  @override
  String get nyxEdgePanel => 'Edge panel';

  @override
  String get nyxEdgePanelShortcut => 'Edge panel shortcut';

  @override
  String get nyxEdgeStep1 =>
      'Turn on Edge panels and open the Apps panel\'s Edit.';

  @override
  String get nyxEdgeStep2 =>
      'Find NyxonFX in the list and drag it into the panel.';

  @override
  String get nyxEdgeStep3 => 'Come back here and confirm below.';

  @override
  String get nyxEdgeTitle => 'Add NyxonFX to Samsung Edge panel';

  @override
  String get nyxEmail => 'Email';

  @override
  String get nyxEngineMissingText =>
      'Connecting through public configs works in the Android app. On this device your configs are saved and can be pinged; use Firefox 50GB to connect.';

  @override
  String get nyxEngineMissingTitle => 'Android only';

  @override
  String get nyxEngineNote =>
      'Public configs are run by unknown third parties: don\'t use them for anything private. On Android, a ping is a real test through the config (sing-box).';

  @override
  String get nyxExportConfigs => 'Export configs (copy)';

  @override
  String nyxExported(int count) {
    return '$count config links copied';
  }

  @override
  String get nyxFaq => 'FAQ';

  @override
  String get nyxFaq50A =>
      'Each free Firefox (Mozilla) account comes with a monthly data allowance. Sign in with one or more accounts; NyxonFX uses one and switches to the next before it runs out.';

  @override
  String get nyxFaq50Q => 'How does the 50 GB plan work?';

  @override
  String get nyxFaqConfigsA =>
      'Open Configs, tap Add config, and paste a subscription link or config links. Test pings and pick one.';

  @override
  String get nyxFaqConfigsQ => 'How do I add configs?';

  @override
  String get nyxFaqProblemsA =>
      'Try another location or config, turn on WARP in All network settings, and send us your logs (Settings › Logs) on Telegram.';

  @override
  String get nyxFaqProblemsQ => 'Connection problems';

  @override
  String get nyxFirefox50 => 'Foxy Fast';

  @override
  String nyxFreePlan(String limit) {
    return 'Free $limit plan';
  }

  @override
  String get nyxGlass => 'Glass';

  @override
  String get nyxGlassOpacity => 'Glass opacity';

  @override
  String get nyxIconFollowsTheme => 'The app icon follows the theme.';

  @override
  String nyxIconNearest(String preset) {
    return 'The app icon uses the nearest preset: $preset.';
  }

  @override
  String get nyxImport => 'Import';

  @override
  String get nyxImportConfigs => 'Import configs';

  @override
  String get nyxKillSwitch => 'Kill switch (Always-on VPN)';

  @override
  String get nyxKillSwitchHint =>
      'In Android\'s VPN settings, turn on Always-on VPN and Block connections without VPN for NyxonFX.';

  @override
  String nyxLeft(String size) {
    return '$size left';
  }

  @override
  String nyxMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nyxNoConfigYet => 'No config chosen';

  @override
  String get nyxNoFirefoxAccount =>
      'No Firefox account yet. Create one or sign in below.';

  @override
  String get nyxNotConnected => 'Not connected';

  @override
  String get nyxNothingImported => 'No new configs found';

  @override
  String get nyxNotifications => 'Notifications';

  @override
  String get nyxOpensInAppBrowser =>
      'Opens Mozilla\'s page in the in-app browser';

  @override
  String get nyxPaste => 'Paste';

  @override
  String get nyxPermBackground => 'Run in background';

  @override
  String get nyxPermNotifications => 'Notifications';

  @override
  String get nyxPermVpn => 'VPN connection';

  @override
  String get nyxPermissions => 'Permissions';

  @override
  String get nyxPingFailed => 'timeout';

  @override
  String get nyxPresetCyberCyan => 'Cyber Cyan';

  @override
  String get nyxPresetHotMagenta => 'Hot Magenta';

  @override
  String get nyxPresetIceBlue => 'Ice Blue';

  @override
  String get nyxPresetNeonViolet => 'Neon Violet';

  @override
  String get nyxPresetSolarGold => 'Solar Gold';

  @override
  String get nyxPresetToxicGreen => 'Toxic Green';

  @override
  String get nyxPublicConfigs => 'Public Configs';

  @override
  String get nyxQuickTile => 'Quick Settings tile';

  @override
  String get nyxQuickTileHint =>
      'Turn NyxonFX on or off from the notification shade';

  @override
  String nyxRenewsInDays(int days) {
    return 'Renews in $days days';
  }

  @override
  String get nyxRequired => 'Required';

  @override
  String get nyxResponseTime => 'Response time: within 24 hours';

  @override
  String get nyxRule1 => 'No illegal use';

  @override
  String get nyxRule2 => 'No data logging by NyxonFX';

  @override
  String get nyxRule3 => 'Fair use of free traffic';

  @override
  String get nyxRule4 => 'Unofficial app, not affiliated with Mozilla';

  @override
  String get nyxSeeAll => 'See all';

  @override
  String get nyxSignIn => 'Sign in';

  @override
  String get nyxSignUpHint =>
      'Enter a new email address to create your free Firefox account, then follow Mozilla\'s steps. NyxonFX activates it when you\'re signed in.';

  @override
  String get nyxSourceCode => 'Source code';

  @override
  String get nyxSpeedInNotification => 'Speed in notification';

  @override
  String get nyxSplitTunnel => 'Per-app proxy (split tunnel)';

  @override
  String nyxSubscriptionFailed(String error) {
    return 'Couldn\'t update: $error';
  }

  @override
  String nyxSubscriptionUpdated(int count) {
    return 'Subscription updated: $count new';
  }

  @override
  String get nyxSubscriptions => 'Subscriptions';

  @override
  String get nyxSupport => 'Support';

  @override
  String get nyxTelegram => 'Telegram';

  @override
  String get nyxTermsTitle => 'Terms & Rules';

  @override
  String get nyxTestAllPings => 'Test all pings';

  @override
  String get nyxThemes => 'Themes & Colors';

  @override
  String get nyxTileHint =>
      'Pull down the notification shade, tap the pencil, and drag the NyxonFX tile in.';

  @override
  String get nyxUnofficial =>
      'Unofficial client. Not affiliated with or endorsed by Mozilla.';

  @override
  String get nyxUpdateSubscription => 'Update subscription';

  @override
  String nyxUpdatedAgo(String ago) {
    return 'Updated $ago';
  }

  @override
  String nyxUsedOf(String limit) {
    return 'used of $limit';
  }

  @override
  String get nyxCreatedBy => 'Created & designed by Ramin';

  @override
  String nyxVersionLine(String version) {
    return 'NyxonFX $version';
  }

  @override
  String get nyxFreeSources => 'Free VPN sources';

  @override
  String get nyxStageWorks => 'Works';

  @override
  String get nyxStageImport => 'Import works · tunnel soon';

  @override
  String get nyxStageSoon => 'Coming soon';

  @override
  String get nyxProvFirefox => 'Free 50 GB with Firefox accounts';

  @override
  String get nyxProvPublic => 'Subscriptions and vless/vmess/trojan links';

  @override
  String get nyxProvProton => 'Free plan: sign up, then import its config';

  @override
  String get nyxProvWireGuard => 'Import a .conf file or paste it';

  @override
  String get nyxProtonSteps =>
      '1. Create a free Proton VPN account in the in-app browser.\n2. On Proton\'s Downloads page, create a WireGuard configuration for a free server and download it.\n3. Import the file here and connect from the Proton home.';

  @override
  String get nyxProtonSignUp => 'Create free account';

  @override
  String get nyxProtonDownloads => 'Open Proton downloads';

  @override
  String get nyxImportProfile => 'Import WireGuard';

  @override
  String get nyxImportProfileHint =>
      'Choose a WireGuard .conf file, or paste its text.';

  @override
  String get nyxChooseFile => 'Choose file';

  @override
  String get nyxProfileInvalid => 'That isn\'t a WireGuard profile';

  @override
  String nyxProfileAdded(String name) {
    return 'Added $name';
  }

  @override
  String get nyxProfiles => 'WireGuard profiles';

  @override
  String get nyxTunnelSoon => 'tunnel soon';

  @override
  String get nyxVipTitle => 'Unlock the VIP config';

  @override
  String get nyxVipText =>
      'The fastest config is VIP. Support NyxonFX with a star on GitHub, then enter your GitHub username to unlock it.';

  @override
  String get nyxVipStar => 'Star NyxonFX on GitHub';

  @override
  String get nyxVipUsername => 'GitHub username';

  @override
  String get nyxVipVerify => 'Verify';

  @override
  String get nyxVipChecking => 'Checking…';

  @override
  String get nyxVipUnlocked => 'Thank you! VIP unlocked.';

  @override
  String get nyxVipNotStarred =>
      'No star from this user yet. Star the project, then try again.';

  @override
  String get nyxVipRateLimited =>
      'GitHub is busy right now. Try again in a few minutes.';

  @override
  String get nyxVipOffline =>
      'Couldn\'t reach GitHub. Check the connection and try again.';

  @override
  String get nyxVipInvalidName => 'Enter a valid GitHub username';

  @override
  String get nyxOff => 'Off';

  @override
  String nyxEveryMinutes(int minutes) {
    return 'Every $minutes min';
  }

  @override
  String get nyxCleanIp => 'Clean IP scanner';

  @override
  String get nyxCleanIpHint =>
      'Scans Cloudflare\'s addresses for the quickest connection on port 443 from your network. Use one as the server address of a config that runs behind Cloudflare (keeps its SNI/Host).';

  @override
  String get nyxStartScan => 'Start scan';

  @override
  String get nyxStop => 'Stop';

  @override
  String get nyxCopy => 'Copy';

  @override
  String get nyxCopied => 'Copied';

  @override
  String get nyxApplyToConfig => 'Use in the chosen config';

  @override
  String nyxIpApplied(String name) {
    return 'Server address of $name changed';
  }

  @override
  String get nyxIpNotApplied =>
      'Choose a VLESS, VMess, Trojan, Hysteria2 or TUIC config first';

  @override
  String get nyxPingTest => 'Ping test';

  @override
  String get nyxTestUrl => 'Test URL';

  @override
  String get nyxTestUrlHint =>
      'For the real-delay test once public configs connect; today\'s ping is a TCP connect to the server.';

  @override
  String get nyxTimeoutMs => 'Timeout (ms)';

  @override
  String get nyxAutoUpdate => 'Auto-update subscriptions';

  @override
  String get nyxAutoUpdateHint =>
      'Runs while NyxonFX is open or its VPN is running; Android may pause it when the app is closed.';

  @override
  String get nyxAntiDpi => 'Anti-DPI (TLS fragment)';

  @override
  String get nyxIpv6 => 'IPv6';

  @override
  String get nyxIpv6Hint => 'IP version, in the connection settings';

  @override
  String get nyxReconnect => 'Reconnect on network change';

  @override
  String get nyxAutomatic => 'Automatic';

  @override
  String get nyxBattery => 'Battery optimization exemption';

  @override
  String get nyxTools => 'Tools';

  @override
  String get nyxConnectionType => 'Connection type';

  @override
  String get nyxTypeVpn => 'VPN (whole device)';

  @override
  String get nyxTypeVpnHint =>
      'Every app goes through NyxonFX, except bypassed apps';

  @override
  String get nyxTypePerApp => 'Per-app';

  @override
  String get nyxTypePerAppHint => 'Only the apps you choose use the VPN';

  @override
  String get nyxTypeProxy => 'Proxy only';

  @override
  String get nyxTypeProxyHint => 'No VPN: apps set to the local proxy use it';

  @override
  String get nyxBypassIran => 'Bypass Iran';

  @override
  String get nyxBypassIranHint =>
      'Iranian sites and apps go directly, so they keep working while connected';

  @override
  String nyxIranOn(int count) {
    return 'Bypass Iran is on · $count apps added to the bypass list';
  }

  @override
  String get nyxBackup => 'Back up NyxonFX settings & configs';

  @override
  String get nyxBackupCopied =>
      'Backup copied as text. Keep it somewhere safe.';

  @override
  String get nyxRestore => 'Restore from backup';

  @override
  String get nyxRestoreHint => 'Paste the backup text';

  @override
  String get nyxRestored => 'Restored';

  @override
  String get nyxRestoreInvalid => 'That isn\'t a NyxonFX backup';

  @override
  String get nyxStyles => 'Styles';

  @override
  String get nyxStyleMidnightTeal => 'Midnight Teal Glass';

  @override
  String get nyxStyleNeon3d => '3D Neon';

  @override
  String get nyxStyleAurora => 'Aurora';

  @override
  String get nyxStyleObsidian => 'Obsidian Neon';

  @override
  String get nyxStyleEclipse => 'Eclipse';

  @override
  String get nyxColorPalettes => 'Color palettes';

  @override
  String get nyxNeonPresets => 'Neon presets';

  @override
  String get nyxCuratedPalettes => 'Curated palettes';

  @override
  String get nyxPaletteMidnightTeal => 'Midnight Teal';

  @override
  String get nyxPaletteAuroraViolet => 'Aurora Violet';

  @override
  String get nyxPaletteObsidianMagenta => 'Obsidian Pink';

  @override
  String get nyxPaletteLimeVolt => 'Lime Volt';

  @override
  String get nyxPaletteEclipseGold => 'Eclipse Gold';

  @override
  String get nyxPaletteSunsetCoral => 'Sunset Coral';

  @override
  String get nyxPaletteCrimsonPulse => 'Crimson Pulse';

  @override
  String get nyxPaletteOceanBlue => 'Ocean Blue';

  @override
  String get nyxPaletteArcticFrost => 'Arctic Frost';

  @override
  String get nyxDisplay => 'Display';

  @override
  String get nyxAmoled => 'AMOLED black';

  @override
  String get nyxAmoledHint =>
      'Pure black backgrounds and darker glass; saves battery on OLED screens.';

  @override
  String get nyxDynamicColor => 'Dynamic color';

  @override
  String get nyxDynamicColorHint =>
      'Takes the accent from your wallpaper (Material You).';

  @override
  String get nyxPreview => 'Live preview';

  @override
  String get nyxPreviewProtected => 'Protected';

  @override
  String get nyxSplashBy => 'by Ramin';

  @override
  String get nyxSecConnection => 'Connection';

  @override
  String get nyxSecSecurity => 'Security & privacy';

  @override
  String get nyxSecNetwork => 'Network & DNS';

  @override
  String get nyxSecAntiFilter => 'Anti-filter';

  @override
  String get nyxSecServers => 'Servers & configs';

  @override
  String get nyxSecAppearance => 'Appearance';

  @override
  String get nyxSecTools => 'Tools & diagnostics';

  @override
  String get nyxSecData => 'Backup & data';

  @override
  String get nyxSecAbout => 'About & support';

  @override
  String nyxSecCount(int count) {
    return '$count items';
  }

  @override
  String get nyxAccountNoticeTitle => 'Before you sign in';

  @override
  String get nyxAccountNoticeBody =>
      'NyxonFX is an unofficial client: it is not made or endorsed by Mozilla. Using a Firefox account through it may go against Mozilla\'s terms, and Mozilla could limit or ban the account. Use an account you can afford to lose. Your password is used only to sign in with Mozilla, and the account\'s tokens stay on this device.';

  @override
  String get nyxAccountNoticeAgree => 'I understand, continue';

  @override
  String get nyxAccountNotice => 'Account notice';

  @override
  String get nyxDoctor => 'Connection Doctor';

  @override
  String get nyxDoctorHint =>
      'One tap tests DNS, TCP, TLS, UDP, your relay and the tunnel, then explains what is wrong';

  @override
  String get nyxDoctorRun => 'Run the test';

  @override
  String get nyxDoctorRunning => 'Testing…';

  @override
  String get nyxDoctorDns => 'DNS (finding addresses)';

  @override
  String get nyxDoctorTcp => 'TCP to Mozilla';

  @override
  String get nyxDoctorTls => 'TLS handshake';

  @override
  String get nyxDoctorUdp => 'UDP (used by HTTP/3)';

  @override
  String get nyxDoctorRelay => 'Your relay';

  @override
  String get nyxDoctorTunnel => 'Through the tunnel';

  @override
  String get nyxDoctorNoRelay => 'No relay set';

  @override
  String get nyxDoctorNotConnected => 'Not connected';

  @override
  String get nyxDoctorVerdict => 'What it means';

  @override
  String get nyxCauseOffline =>
      'Your internet isn\'t reaching anything. Check Wi-Fi or mobile data and airplane mode, or try another network.';

  @override
  String get nyxCauseDns =>
      'Addresses can\'t be found: DNS is blocked or broken on this network. Set a DNS over HTTPS server.';

  @override
  String get nyxCauseTcp =>
      'Mozilla\'s servers can\'t be reached; this network is probably filtering them. Try WARP or a relay.';

  @override
  String get nyxCauseTls =>
      'The connection opens but the secure handshake is cut: deep packet inspection (DPI). Turn on TLS fragmentation (Anti-DPI).';

  @override
  String get nyxCauseUdp =>
      'UDP is blocked on this network, so HTTP/3 can\'t work. The app falls back to HTTP/2 by itself; nothing to do.';

  @override
  String get nyxCauseRelay =>
      'Your relay isn\'t answering. Check its address or turn it off.';

  @override
  String get nyxCauseTunnel =>
      'The network is fine but the tunnel test failed: the account may be out of data or signed out. Check Accounts or choose another server.';

  @override
  String get nyxCauseOk =>
      'Everything passed. If a site still doesn\'t open, the site itself may be down or blocking VPNs.';

  @override
  String get nyxDoctorFix => 'Fix it';

  @override
  String nyxDoctorExit(String ip) {
    return 'Exit address: $ip';
  }

  @override
  String get nyxDoctorIpv6Note =>
      'IPv6 is routed into the tunnel as well, so it can\'t leak around it. The app itself stays outside the tunnel, so these tests see your own network.';

  @override
  String get nyxErrorReport => 'Error report';

  @override
  String get nyxErrorReportHint =>
      'A cleaned log for support: emails, addresses and keys removed';

  @override
  String get nyxErrorReportConsent =>
      'Review it below. Nothing leaves your phone unless you copy, save or email it yourself.';

  @override
  String get nyxReportCopy => 'Copy';

  @override
  String get nyxReportSave => 'Save';

  @override
  String get nyxReportEmail => 'Email support';

  @override
  String get nyxReportCopied => 'Report copied';

  @override
  String get nyxReportEmailHint =>
      'The report is copied: paste it into the email.';

  @override
  String get nyxReportSendTo => 'Send the report to support';

  @override
  String nyxReportTelegram(String id) {
    return 'Telegram: $id';
  }

  @override
  String nyxReportGmail(String address) {
    return 'Gmail: $address';
  }

  @override
  String get nyxTrust => 'Trust & privacy';

  @override
  String get nyxTrustHint =>
      'Privacy, where your data goes, file hashes, reporting a vulnerability';

  @override
  String get nyxTrustPrivacyTitle => 'Privacy';

  @override
  String get nyxTrustPrivacy =>
      'NyxonFX has no servers of its own, no analytics and no ads. Accounts, settings and logs stay on this device; nothing is sent to the developer.';

  @override
  String get nyxTrustPathTitle => 'Where your data goes';

  @override
  String get nyxTrustPath =>
      'Firefox 50GB: your apps → this phone\'s VPN → Mozilla\'s VPN servers → the internet. Signing in talks to accounts.firefox.com. With WARP on, some connections go through Cloudflare instead. A relay, if you set one, carries only sign-in and API requests, never your traffic. Updates and routing lists come from GitHub.';

  @override
  String get nyxTrustHashesTitle => 'Check the files';

  @override
  String get nyxTrustHashes =>
      'Each release lists the SHA-256 of every file in SHA256SUMS.txt. Compare it with the APK before installing. The code is open (GPL-3.0) and the APKs are built from it by GitHub Actions.';

  @override
  String get nyxTrustVulnTitle => 'Report a vulnerability';

  @override
  String get nyxTrustVuln =>
      'Found a security problem? Email nyxonfx@gmail.com with the subject \"Security\" instead of opening a public issue, so it can be fixed before it is shared.';

  @override
  String get nyxTrustReleases => 'Releases';

  @override
  String get nyxTrustSource => 'Source code';

  @override
  String get nyxStatDown => 'Down';

  @override
  String get nyxStatUp => 'Up';

  @override
  String get nyxStatPing => 'Ping';

  @override
  String nyxStageIp(String ip) {
    return 'IP $ip';
  }

  @override
  String get nyxRemoteUpdate => 'A new version is ready';

  @override
  String get nyxRemoteMaintenance => 'Maintenance notice';

  @override
  String get nyxRemoteNews => 'News';

  @override
  String get nyxRemoteLater => 'Later';

  @override
  String get nyxRemoteDownload => 'Download';

  @override
  String get nyxRemoteOpen => 'Open';

  @override
  String get nyxAppIcon => 'App icon';

  @override
  String get nyxAppIconAuto => 'Auto (follows the theme)';

  @override
  String get nyxAppIconHint =>
      'Some launchers take a few seconds to show the new icon, and may move it on the home screen.';

  @override
  String get nyxIconTeal => 'Midnight Teal';

  @override
  String get nyxIconObsidian => 'Obsidian Black';

  @override
  String get nyxSubStartup => 'Start & reconnect';

  @override
  String get nyxSubMode => 'How traffic goes';

  @override
  String get nyxSubProtection => 'Protection';

  @override
  String get nyxSubTransparency => 'Transparency';

  @override
  String get nyxSubDnsIp => 'DNS & IP';

  @override
  String get nyxSubRoutingTun => 'Routing & tunnel';

  @override
  String get nyxSubBypass => 'Bypass';

  @override
  String get nyxSubScanners => 'Scanners';

  @override
  String get nyxSubLook => 'Look';

  @override
  String get nyxSubShortcuts => 'Shortcuts & notifications';

  @override
  String get nyxSubDiagnostics => 'Diagnostics';

  @override
  String get nyxSubMaintenance => 'Maintenance';

  @override
  String get nyxSubBackup => 'Backup';

  @override
  String get nyxSubReset => 'Reset';

  @override
  String get nyxPublicConnected => 'Connected';

  @override
  String get nyxPublicAuto => 'Fastest server (auto)';

  @override
  String get nyxPublicAutoHint =>
      'Picks a working public server and switches when it slows down.';

  @override
  String get nyxPublicServers => 'Public servers';

  @override
  String nyxPublicServersCount(int count, int countries) {
    return '$count tested servers in $countries countries';
  }

  @override
  String get nyxPublicRefresh => 'Find servers';

  @override
  String get nyxPublicRefreshing => 'Finding and testing servers…';

  @override
  String get nyxPublicNoPool =>
      'No tested servers yet. Tap Find servers; it takes a minute or two.';

  @override
  String get nyxPublicNotice =>
      'Public servers are run by unknown third parties, who can see where your traffic goes. Don\'t use them for banking or anything private.';

  @override
  String nyxPublicStartFailed(String error) {
    return 'Couldn\'t connect: $error';
  }

  @override
  String get nyxPublicVpnDenied => 'Android didn\'t allow the VPN.';

  @override
  String get nyxPublicEngine => 'Public configs engine';

  @override
  String get nyxPublicAutoSwitch => 'Switch when slow';

  @override
  String get nyxPublicAutoSwitchHint =>
      'Checks the server every 30 seconds and moves to another one, from the same country first, when it\'s slow or fails.';

  @override
  String get nyxPublicMaxDelay => 'Slow above (ms)';

  @override
  String get nyxPublicCheckEvery => 'Check every (seconds)';

  @override
  String get nyxPublicRefreshEvery => 'Find servers again every (minutes)';

  @override
  String get nyxPublicCountry => 'Preferred country';

  @override
  String get nyxPublicCountryAny => 'Fastest anywhere';

  @override
  String get nyxPublicCountryHint =>
      'A two-letter code, such as DE; empty for any country.';

  @override
  String get nyxPublicTestUrl => 'Test URL';

  @override
  String get nyxSubServers => 'Servers';

  @override
  String get nyxSubConfigs => 'Configs & subscriptions';

  @override
  String get nyxSignedIn => 'Signed in';

  @override
  String get nyxDataSaver => 'Data Saver';

  @override
  String get nyxDataSaverHint =>
      'Iranian sites and apps skip the VPN (public configs), so they use domestic data. Off by default.';

  @override
  String get nyxDataSaverHeavy => 'Also bypass heavy background apps';

  @override
  String get nyxDataSaverHeavyHint =>
      'Play Store updates and photo backup go around the VPN. Applies the next time you connect.';

  @override
  String get nyxDataSaverOn => 'Data Saver on';

  @override
  String get nyxDataSaverOff => 'Data Saver off';

  @override
  String get nyxDataSaverReset => 'Reset usage counters';

  @override
  String get nyxDataSaverResetDone => 'Usage counters reset';

  @override
  String get nyxFrontHop => 'Firefox: how to reach Mozilla';

  @override
  String get nyxFrontHopHint =>
      'The path Firefox 50GB mode uses to reach Mozilla. Applies the next time Firefox mode starts.';

  @override
  String get nyxFrontHopRestart =>
      'Saved. Turn Firefox mode off and on to apply it.';

  @override
  String get nyxFrontHopSaved =>
      'Saved. It applies the next time Firefox mode starts.';

  @override
  String get nyxHopAuto => 'Auto';

  @override
  String get nyxHopRelay => 'Relay (default)';

  @override
  String get nyxHopWarp => 'WARP';

  @override
  String get nyxHopPublic => 'Public config';

  @override
  String get nyxHopAutoHint =>
      'For now the same as Relay: direct first, then the engine\'s own WARP fallback.';

  @override
  String get nyxHopRelayHint => 'The engine as it is. Nothing changes.';

  @override
  String get nyxHopWarpHint =>
      'Through Cloudflare WARP from the start. WARP may still look Iranian to Mozilla.';

  @override
  String get nyxHopPublicHint =>
      'Through the best public config in the pool. The reliable path; refresh the pool first.';

  @override
  String get nyxUsageMonth => 'This month\'s data';

  @override
  String get nyxUsageDomestic => 'Domestic';

  @override
  String get nyxUsageInternational => 'International';

  @override
  String get nyxUsageSaved => 'Saved ≈';

  @override
  String get nyxUsageCaveat =>
      'An estimate: your operator decides what it bills as domestic. Irancell bills everything as international while a VPN is on.';

  @override
  String get nyxSignupGuide => 'Sign-up guide';

  @override
  String get nyxSignupDirect =>
      'No public config is ready, so this page opens directly and may be filtered. Connect first, or refresh the public pool.';

  @override
  String get nyxGuideNoAutofill =>
      'You fill every form yourself. NyxonFX never fills or creates accounts for you.';

  @override
  String get nyxGuideMozilla1 => 'Turn NyxonFX on first.';

  @override
  String get nyxGuideMozilla2 => 'Open the sign-up page here.';

  @override
  String get nyxGuideMozilla3 => 'Use a real email you can open (Gmail).';

  @override
  String get nyxGuideMozilla4 => 'Enter the code Mozilla emails you.';

  @override
  String get nyxGuideMozilla5 => 'Add the account in Accounts.';

  @override
  String get nyxGuideProton1 => 'Connect first (any mode).';

  @override
  String get nyxGuideProton2 => 'Open account.proton.me/signup.';

  @override
  String get nyxGuideProton3 => 'Pick the Free plan.';

  @override
  String get nyxGuideProton4 => 'Verify with the code sent to your email.';

  @override
  String get nyxGuideProton5 => 'Downloads › WireGuard: download a config.';

  @override
  String get nyxGuideProton6 => 'Import the .conf file here.';

  @override
  String get nyxWgImport => 'Import a WireGuard file (.conf)';

  @override
  String get nyxWgNoFile => 'No WireGuard file yet';

  @override
  String get nyxWgNotInBuild =>
      'This build cannot run WireGuard yet; the file is kept for when it can.';

  @override
  String get nyxWgOpensInApp =>
      'Sign-up pages open in the in-app browser, through a working config.';

  @override
  String get nyxWgSignUp => 'Sign up';

  @override
  String get nyxWgGetConfig => 'Config';

  @override
  String get nyxAllSettings => 'All settings';

  @override
  String get nyxRailDoctor => 'Doctor';

  @override
  String get nyxRailShare => 'Share';

  @override
  String get nyxRailAuto => 'Auto select';

  @override
  String get nyxRailProtocol => 'Protocol';

  @override
  String get nyxRailTheme => 'Theme';

  @override
  String get nyxGroupConnection => 'Connection';

  @override
  String get nyxGroupApp => 'App';

  @override
  String get nyxGroupData => 'Data';

  @override
  String get nyxAutoSwitchFull => 'Auto-switch when full';

  @override
  String get nyxTrademarks =>
      'The NyxonFX name, logo and artwork are trademarks, not GPL (TRADEMARKS.md)';

  @override
  String get nyxIconNX => 'NX Shield (main)';

  @override
  String get nyxFullEffects => 'Full effects';

  @override
  String get nyxFullEffectsHint =>
      'Live glass blur and moving backgrounds. Heavier on the phone; off is the light, fast look.';

  @override
  String get nyxEffectsOnlyFull =>
      'Blur and the moving background apply with Full effects on.';

  @override
  String get nyxSecAdvanced => 'Advanced';

  @override
  String get nyxNoVpnSignup =>
      'Sign up / sign in to Firefox, no other VPN needed';

  @override
  String get nyxNoVpnSignupHint =>
      'Mozilla\'s page opens through a free public config inside the app. You type everything yourself.';

  @override
  String get nyxPublicPathStarting =>
      'Opening a path to Mozilla through a public config…';

  @override
  String get nyxPublicPathFinding =>
      'Finding a working public config (up to two minutes)…';

  @override
  String get nyxPublicPathOn => 'Through a public config: no other VPN needed.';

  @override
  String get nyxPublicPathFailed =>
      'No public config answered, so Mozilla\'s page opens directly (with TLS fragmentation).';

  @override
  String get nyxSecRouting => 'Routing';

  @override
  String get nyxReconnectHint =>
      'Always on: when Wi-Fi or mobile data changes, the VPN reconnects by itself';

  @override
  String get nyxIranDirect => 'Iranian sites & apps direct';

  @override
  String get nyxIranDirectHint =>
      'Iranian sites and apps skip the VPN in both modes, so they stay fast and use domestic data';

  @override
  String get nyxSecureDns => 'Secure DNS';

  @override
  String get nyxSecureDnsHint => 'DNS over HTTPS and the servers the VPN asks';

  @override
  String get nyxDiagnose => 'Diagnose';

  @override
  String get nyxDiagnoseHint =>
      'One tap: network, tunnel and server checks, the ping test and an error report';

  @override
  String get nyxDiagnosePublic => 'Public config (delay through it)';

  @override
  String get nyxBackupRestore => 'Backup & Restore';

  @override
  String get nyxBackupRestoreHint =>
      'Settings, configs, subscriptions and Firefox accounts';

  @override
  String get nyxSubscriptionBackup => 'Copy subscription links';

  @override
  String nyxSubscriptionsCopied(int count) {
    return '$count subscription links copied';
  }

  @override
  String get nyxShortcuts => 'Shortcuts';

  @override
  String get nyxShortcutsHint =>
      'Quick Settings tile, home-screen widget and Edge panel';

  @override
  String get nyxHomeWidget => 'Home-screen widget';

  @override
  String get nyxHomeWidgetHint =>
      'The VPN\'s state and one-tap connect on your home screen';

  @override
  String get nyxHomeWidgetManual =>
      'Long-press your home screen, tap Widgets and drag NyxonFX in.';

  @override
  String get nyxIpVersion => 'IPv4 / IPv6 & core';

  @override
  String get nyxIpVersionHint =>
      'The IP version and the core\'s connection settings';

  @override
  String get nyxNetworkDashboard => 'Network settings & classic dashboard';

  @override
  String get nyxNetworkDashboardHint =>
      'Classic dashboard, Firefox servers, relay, upstream proxy and every network setting';

  @override
  String get nyxServiceTest => 'Test';

  @override
  String get nyxServiceTestTitle => 'Services through this server';

  @override
  String get nyxServiceBlocked => 'Blocked here';

  @override
  String get nyxServiceFail => 'Unreachable';

  @override
  String get nyxServiceTesting => 'Testing…';

  @override
  String get nyxServiceAgain => 'Test again';

  @override
  String get nyxServiceNoEngine =>
      'The service test runs through the public configs engine (Android).';

  @override
  String get nyxServiceNote =>
      'Blocked here: the service answered but refuses this server\'s country (HTTP 403 or a region page). Unreachable: no answer within 8 seconds.';

  @override
  String get nyxSmartActivate => 'Smart Activate';

  @override
  String get nyxSmartStepSaved => 'Testing your good configs…';

  @override
  String get nyxSmartStepPool => 'Picking the fastest public config…';

  @override
  String get nyxSmartStepFirefox => 'Connecting Firefox 50 GB…';

  @override
  String get nyxSmartStepMirrors => 'Fetching fresh configs through mirrors…';

  @override
  String get nyxSmartStepFragment => 'Firefox with TLS fragmentation…';

  @override
  String get nyxSmartStepSni => 'Firefox with SNI split…';

  @override
  String get nyxSmartStepRecord => 'Firefox with split TLS records…';

  @override
  String get nyxSmartDonePublic => 'Connected with the fastest public config';

  @override
  String get nyxSmartDoneFirefox => 'Connected with Firefox 50 GB';

  @override
  String get nyxSmartNone =>
      'Nothing connected. Turn on Iran emergency mode in Settings › Connection to try every anti-filter method.';

  @override
  String get nyxSmartNoneEmergency =>
      'Nothing connected, even with every anti-filter method. Try again later or on another network.';

  @override
  String get nyxRotateExit => 'Rotate exit';

  @override
  String get nyxRotateExitHint =>
      'While a public config is connected, moves to another fast one every few minutes. It changes the exit address only, not your device\'s fingerprint.';

  @override
  String get nyxEmergency => 'Iran emergency mode';

  @override
  String get nyxEmergencyHint =>
      'When nothing connects, Smart Activate tries in turn: fresh configs through mirrors, Firefox with TLS fragmentation, SNI split and split records, then public configs. The method that worked stays set.';

  @override
  String get nyxShareQr => 'Share as QR';

  @override
  String get nyxShareQrTooLong =>
      'This link is too long for a QR code; share or copy it instead.';

  @override
  String get nyxShareQrNote =>
      'Anyone with this link can use this public config. Scan it in NyxonFX or any v2ray client.';

  @override
  String get nyxShareLink => 'Share';

  @override
  String get nyxCopyLink => 'Copy link';

  @override
  String get nyxLinkCopied => 'Link copied';

  @override
  String get nyxConfigMenu => 'More';

  @override
  String get nyxUsage => 'Usage';

  @override
  String get nyxUsageHint =>
      'Data today, connected time and Firefox 50 GB left';

  @override
  String get nyxUsageToday => 'Data today';

  @override
  String get nyxUsageConnected => 'Connected for';

  @override
  String get nyxUsageNotConnected => 'Not connected';

  @override
  String get nyxUsageFirefoxLeft => 'Firefox left';

  @override
  String nyxUsageOf(String total) {
    return 'of $total';
  }

  @override
  String get nyxUsagePublicToday => 'Public configs today';

  @override
  String get nyxUsageFirefoxToday => 'Firefox 50 GB today';

  @override
  String get nyxUsageNote =>
      'Counted on this phone. Firefox left is the active account\'s own counter from Mozilla. A public config\'s connected time starts when the app first saw it connected.';

  @override
  String get nyxThemeTeal => 'NX Teal';

  @override
  String get nyxThemeGold => 'NX Gold';

  @override
  String get nyxThemeViolet => 'NX Violet';

  @override
  String get nyxThemeTealHint =>
      'Charcoal matte with electric teal. The default.';

  @override
  String get nyxThemeGoldHint => 'Graphite with warm gold.';

  @override
  String get nyxThemeVioletHint => 'Near black with violet and magenta.';

  @override
  String get nyxThemesHint =>
      'Six looks and your own, all light on the phone: matte cards, soft shadows, no live blur.';

  @override
  String get nyxSignupLoading => 'Loading the page through the proxy…';

  @override
  String get nyxSignupLoadFailedTitle => 'The page did not open';

  @override
  String get nyxSignupLoadFailedBody =>
      'This route may be filtered or slow. Try another config, or one of the official addresses below: they open through the same proxy.';

  @override
  String get nyxSignupNextConfig => 'Retry through another config';

  @override
  String get nyxSignupRetry => 'Try again';

  @override
  String get nyxSignupAltLinks => 'Other official addresses';

  @override
  String get nyxSignupSystemBrowser => 'Open in the phone\'s browser';

  @override
  String get nyxSignupFindingNext => 'Testing the next fastest config…';

  @override
  String get nyxSignupNextConfigOn => 'Now through another config.';

  @override
  String get nyxSignupNoOtherConfig =>
      'No other config answered; the page keeps its route.';

  @override
  String get nyxSignupFragment => 'Open with TLS fragmentation (no config)';

  @override
  String get nyxEmailAutoTitle => 'Automatic email creation';

  @override
  String get nyxEmailAutoCardHint =>
      'Can\'t reach the sign-up page, or don\'t know how to make an email? Support makes one for you.';

  @override
  String get nyxEmailAutoIntro =>
      'Hello, dear user. If you could not reach the site to sign up, or you don\'t know how to make an email address, fill in the request form and be a little patient: support will create the email and send it to you.';

  @override
  String get nyxEmailContinue => 'Continue';

  @override
  String get nyxEmailFormTitle => 'Email creation request form';

  @override
  String get nyxEmailForFirefox => 'For: an email for a Firefox account';

  @override
  String get nyxEmailForProton => 'For: a Proton account';

  @override
  String get nyxEmailTelegram => 'Telegram ID';

  @override
  String get nyxEmailRubika => 'Rubika ID';

  @override
  String get nyxEmailEmail => 'Email';

  @override
  String get nyxEmailEmailHint => 'Your current email, for support\'s answer';

  @override
  String get nyxEmailContactRule =>
      'Fill in Telegram or Rubika (at least one).';

  @override
  String get nyxEmailTelegramInvalid =>
      '5–32 letters, digits or _, starting with a letter';

  @override
  String get nyxEmailRubikaInvalid =>
      '3–32 letters, digits, _ or ., starting with a letter';

  @override
  String get nyxEmailEmailInvalid => 'Enter a valid email, like name@gmail.com';

  @override
  String get nyxEmailRequired => 'Required';

  @override
  String get nyxEmailNoPassword =>
      'Never send a password: support only needs your ID and email.';

  @override
  String get nyxPuzzleTitle => 'Security check';

  @override
  String get nyxPuzzleHint =>
      'Press and drag the missing letter into the glowing slot.';

  @override
  String get nyxPuzzleWrong =>
      'Not that one. The letters were shuffled; try again.';

  @override
  String get nyxPuzzleSolved => 'Verified';

  @override
  String get nyxPuzzleSlot => 'Empty slot in the word';

  @override
  String nyxPuzzleTile(String letter) {
    return 'Letter $letter, drag it to the slot';
  }

  @override
  String get nyxEmailSubmit => 'Send request';

  @override
  String get nyxEmailSending => 'Sending, through a config where needed…';

  @override
  String get nyxEmailSentTitle => 'Request sent';

  @override
  String get nyxEmailSentBody =>
      'Support will contact you soon via Telegram/Rubika.';

  @override
  String nyxEmailRequestId(String id) {
    return 'Request ID: $id';
  }

  @override
  String get nyxEmailFailedTitle => 'The request was not sent';

  @override
  String get nyxEmailFailNetwork =>
      'Support\'s server could not be reached, directly or through a config.';

  @override
  String get nyxEmailFailRate =>
      'Too many requests from this network. Please try again in an hour.';

  @override
  String nyxEmailFailRejected(String detail) {
    return 'Support\'s server did not accept the form ($detail).';
  }

  @override
  String get nyxEmailFailNotConfigured =>
      'Requests are not open in this version yet. Send it on Telegram instead.';

  @override
  String get nyxEmailViaTelegram =>
      'Copy the request and send it on Telegram @nyxonfx';

  @override
  String get nyxEmailCopied => 'Request copied. Paste it in the chat.';

  @override
  String get nyxEmailDone => 'Done';

  @override
  String get nyxCompatTitle => 'Compatibility test';

  @override
  String get nyxCompatMatrix => 'PLATFORM COMPATIBILITY MATRIX';

  @override
  String get nyxCompatButton => 'CONFIG TEST';

  @override
  String get nyxCompatOptimizedRoute => 'OPTIMIZED ROUTE';

  @override
  String get nyxCompatSuitableFor => 'SUITABLE FOR APP';

  @override
  String get nyxCompatNotRunYet => 'Not tested yet. Tap CONFIG TEST.';

  @override
  String nyxCompatVpnOn(String name) {
    return 'VPN connected · $name';
  }

  @override
  String get nyxCompatVpnOff => 'VPN off: routes are tested on their own';

  @override
  String nyxCompatLastTest(String when) {
    return 'Last test: $when';
  }

  @override
  String get nyxCompatNever => 'never';

  @override
  String get nyxCompatJustNow => 'just now';

  @override
  String nyxCompatMinutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String nyxCompatHoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String get nyxCompatStale =>
      'These results are old; access may have changed. Test again.';

  @override
  String get nyxCompatRetest => 'Test again';

  @override
  String get nyxCompatQuick => 'Quick';

  @override
  String get nyxCompatFull => 'Full';

  @override
  String get nyxCompatDisclaimer =>
      'Results are based on network access and the service\'s answer; they are not a lasting guarantee.';

  @override
  String get nyxCompatImportant => 'Important services';

  @override
  String get nyxCompatBestRoutes => 'Best route for each service';

  @override
  String get nyxCompatOk => 'Available';

  @override
  String get nyxCompatSlow => 'Slow or unstable';

  @override
  String get nyxCompatFailed => 'Failed';

  @override
  String get nyxCompatTesting => 'Testing';

  @override
  String get nyxCompatUntested => 'Not tested';

  @override
  String get nyxCompatUnknown => 'Unknown';

  @override
  String get nyxCompatGroupVideo => 'Video';

  @override
  String get nyxCompatGroupSearchAi => 'Search & AI';

  @override
  String get nyxCompatGroupMessengers => 'Messengers';

  @override
  String get nyxCompatGroupSocial => 'Social networks';

  @override
  String get nyxCompatGroupWork => 'Work & cloud tools';

  @override
  String get nyxCompatGroupStores => 'App stores & games';

  @override
  String get nyxCompatGroupNews => 'News & general sites';

  @override
  String get nyxCompatGroupCustom => 'Your services';

  @override
  String get nyxCompatStepChecking =>
      'Checking the connection and picking routes…';

  @override
  String nyxCompatStepRoute(int i, int n) {
    return 'Testing route $i of $n: DNS, destinations, latency…';
  }

  @override
  String get nyxCompatStepAlternate =>
      'Trying an alternate route for what failed…';

  @override
  String nyxCompatRouteN(int n) {
    return 'Route $n';
  }

  @override
  String get nyxCompatService => 'Service';

  @override
  String get nyxCompatSuggested => 'Suggested route';

  @override
  String get nyxCompatQuality => 'Quality';

  @override
  String get nyxCompatStable => 'Stable';

  @override
  String get nyxCompatUnstable => 'Unstable';

  @override
  String get nyxCompatLatency => 'Latency';

  @override
  String get nyxCompatTestedAt => 'Last test';

  @override
  String get nyxCompatConnect => 'Connect to this route';

  @override
  String get nyxCompatDetails => 'See details';

  @override
  String nyxCompatWhy(String why) {
    return 'Why this route: $why';
  }

  @override
  String nyxCompatWhyText(String state, int loss, String ms) {
    return '$state here, $loss% loss, $ms';
  }

  @override
  String get nyxCompatNoRoute => 'No route carried this service.';

  @override
  String nyxCompatMs(int ms) {
    return '$ms ms';
  }

  @override
  String get nyxCompatConfigId => 'Config name / ID';

  @override
  String get nyxCompatLoss => 'Packet loss';

  @override
  String get nyxCompatEncryption => 'Encryption';

  @override
  String get nyxCompatDestinations => 'Destinations tested';

  @override
  String nyxCompatLocalDns(String state) {
    return 'local DNS: $state';
  }

  @override
  String get nyxCompatDnsOk => 'ok';

  @override
  String get nyxCompatDnsPoisoned => 'filtered (block page)';

  @override
  String get nyxCompatDnsFail => 'no answer';

  @override
  String get nyxCompatRawConfig => 'Raw config (keep it private)';

  @override
  String get nyxCompatShowRaw => 'Show';

  @override
  String get nyxCompatCopyRaw => 'Copy';

  @override
  String get nyxCompatEncReality => 'TLS 1.3 with Reality';

  @override
  String get nyxCompatEncTls => 'TLS';

  @override
  String get nyxCompatEncQuic => 'QUIC (TLS 1.3)';

  @override
  String get nyxCompatEncWireGuard => 'WireGuard (Noise)';

  @override
  String nyxCompatEncShadowsocks(String method) {
    return 'Shadowsocks AEAD ($method)';
  }

  @override
  String get nyxCompatEncVmess => 'VMess\'s own encryption (no TLS)';

  @override
  String get nyxCompatEncNone => 'No encryption of its own';

  @override
  String get nyxCompatReasonTimeout => 'The service is slow to answer';

  @override
  String get nyxCompatReasonDns => 'The service\'s name could not be resolved';

  @override
  String get nyxCompatReasonTls => 'The secure connection failed';

  @override
  String get nyxCompatReasonRefused => 'The connection was refused or cut';

  @override
  String get nyxCompatReasonServer => 'The service answered with an error';

  @override
  String get nyxCompatReasonRegion =>
      'The service refuses this route\'s country';

  @override
  String get nyxCompatReasonRate =>
      'The service asked to slow down; could not judge';

  @override
  String get nyxCompatReasonNotCheckable =>
      'This service cannot be checked directly';

  @override
  String get nyxCompatReasonDest => 'The destination test could not run';

  @override
  String get nyxCompatReasonRoute => 'The route did not carry traffic';

  @override
  String get nyxCompatReasonSlow => 'It answered, but slowly';

  @override
  String get nyxCompatReasonPartial =>
      'Some of its destinations did not answer';

  @override
  String get nyxCompatReasonNoEngine =>
      'This build has no public-config engine';

  @override
  String get nyxCompatReasonNoRoutes =>
      'No public config to test yet; refresh the pool';

  @override
  String get nyxCompatHistory => 'Quality history';

  @override
  String get nyxCompatHistoryEmpty => 'The history fills as you test.';

  @override
  String get nyxCompatHistoryLegend =>
      'line: average latency · bars: services that answered';

  @override
  String get nyxCompat6h => '6 h';

  @override
  String get nyxCompat24h => '24 h';

  @override
  String get nyxCompat7d => '7 days';

  @override
  String get nyxCompatShare => 'Share report';

  @override
  String get nyxCompatShareHint =>
      'Only overall results and safe technical details; no config links or addresses.';

  @override
  String get nyxCompatEditServices => 'Edit services';

  @override
  String get nyxCompatAddService => 'Add a service';

  @override
  String get nyxCompatServiceName => 'Name';

  @override
  String get nyxCompatServiceUrl => 'Address (https://…)';

  @override
  String get nyxCompatServiceInvalid => 'Give a name and an https address.';

  @override
  String get nyxCompatLowData => 'Low-data mode';

  @override
  String get nyxCompatLowDataHint =>
      'Fewer destinations and routes: for weak internet and less battery.';

  @override
  String get nyxCompatAutoTest => 'Test automatically';

  @override
  String get nyxCompatAutoTestHint =>
      'Every 30 min while the app is open, and when the connection drops or slows.';

  @override
  String get nyxCompatAutoSwitch => 'Switch to a better route by itself';

  @override
  String get nyxCompatAutoSwitchHint =>
      'Off: a better route is offered and you confirm.';

  @override
  String get nyxCompatAnimations => 'Animations';

  @override
  String nyxCompatBetterRoute(String route) {
    return '$route is better for your services than the connected config.';
  }

  @override
  String get nyxCompatSwitch => 'Switch';

  @override
  String nyxCompatSwitched(String route) {
    return 'Moved to $route, the better route.';
  }

  @override
  String get nyxCompatSettings => 'Test settings';

  @override
  String get nyxCompatReportCopied => 'Report copied.';

  @override
  String get nyxIconHex => 'NX Hexagon';

  @override
  String get nyxIconNeon => 'NX Neon';

  @override
  String get nyxIconHalo => 'NX Halo';

  @override
  String get nyxIconSilver => 'NX Silver';

  @override
  String get nyxThemeLight => 'NX Light';

  @override
  String get nyxThemeLightHint =>
      'Off-white and light grey with dark text and a deep violet accent. Easy to read in daylight.';

  @override
  String get nyxThemeDark => 'NX Dark';

  @override
  String get nyxThemeDarkHint =>
      'True black and neutral cards with ice blue. Saves battery on OLED screens.';

  @override
  String get nyxThemeFireGold => 'NX Fire Gold';

  @override
  String get nyxThemeFireGoldHint =>
      'Black with fiery gold and a warm orange ember glow.';

  @override
  String get nyxThemeCustom => 'Custom';

  @override
  String get nyxThemeCustomHint =>
      'Your own: pick the color, light or dark, depth, corners and glow.';

  @override
  String get nyxCustomTheme => 'Custom theme';

  @override
  String get nyxCustomAccent => 'Accent color';

  @override
  String get nyxCustomMoreColors => 'More colors';

  @override
  String get nyxCustomDark => 'Dark';

  @override
  String get nyxCustomLight => 'Light';

  @override
  String get nyxCustomDepthDark => 'Background: soft charcoal to pure black';

  @override
  String get nyxCustomDepthLight => 'Background: soft grey to white';

  @override
  String get nyxCustomCards => 'Card opacity';

  @override
  String get nyxCustomCorners => 'Corner radius';

  @override
  String get nyxCustomGlow => 'Glow';

  @override
  String get nyxCustomReset => 'Reset custom theme';

  @override
  String nyxCustomAdjusted(String direction) {
    return 'The color was made a little $direction so icons and outlines stay readable (3:1).';
  }

  @override
  String get nyxCustomDarker => 'darker';

  @override
  String get nyxCustomLighter => 'lighter';

  @override
  String get nyxCustomPreviewTitle => 'Connected';

  @override
  String get nyxCustomPreviewBody => 'This is how text and cards look.';

  @override
  String get nyxCustomPreviewButton => 'Connect';

  @override
  String get nyxTextSize => 'Text size';

  @override
  String get nyxTextSizeHint =>
      'Bigger or smaller text across the app, on top of the phone\'s own setting.';

  @override
  String get nyxTextSizeReset => 'Default size';

  @override
  String get nyxPaletteGrid => 'Grid';

  @override
  String get nyxPaletteSpectrum => 'Spectrum';

  @override
  String get nyxPaletteSliders => 'Sliders';

  @override
  String get nyxPaletteHue => 'Hue';

  @override
  String get nyxPaletteSaturation => 'Saturation';

  @override
  String get nyxPaletteBrightness => 'Brightness';

  @override
  String get nyxPaletteUse => 'Use this color';

  @override
  String get nyxAdvSection => 'Advanced features';

  @override
  String get nyxAdvSectionHint =>
      'Optional modules, all off until you turn them on. A module that is off does nothing.';

  @override
  String get nyxAdvRemove => 'Remove';

  @override
  String get nyxAdvTest => 'Test';

  @override
  String get nyxAdvTesting => 'Testing…';

  @override
  String get nyxAdvConnect => 'Connect';

  @override
  String get nyxAdvNeedsEngine =>
      'Needs the public configs engine (Android app).';

  @override
  String get nyxAdvAndroidOnly => 'Available on Android only.';

  @override
  String get nyxAdvNoConfigs =>
      'Add your own configs in the Configs tab first.';

  @override
  String get nyxAdvKill => 'Smart Kill Switch & Network Lock';

  @override
  String get nyxAdvKillHint =>
      'Always-on guidance, auto-reconnect, trusted networks';

  @override
  String get nyxAdvKillTitle => 'Kill switch';

  @override
  String get nyxAdvKillSteps =>
      'Android blocks traffic outside a VPN only through its own setting; no app can do it alone. Open the VPN settings, tap the gear beside NyxonFX, then turn on 1) Always-on VPN and 2) Block connections without VPN (lockdown). Lockdown also blocks the internet while NyxonFX switches servers or is off.';

  @override
  String get nyxAdvKillOpen => 'Open Android\'s VPN settings';

  @override
  String get nyxAdvReconnect => 'Auto-reconnect';

  @override
  String get nyxAdvReconnectHint =>
      'When the tunnel drops by itself (not when you turn it off), connect again: after 15 s, then less often.';

  @override
  String get nyxAdvLockTitle => 'Network Lock';

  @override
  String get nyxAdvLock => 'Network Lock';

  @override
  String get nyxAdvLockHint =>
      'On a network that is not trusted, with the VPN off: warn or connect';

  @override
  String get nyxAdvLockNow => 'Current network';

  @override
  String get nyxAdvLockTrusted => 'Trusted';

  @override
  String get nyxAdvLockUntrusted => 'Not trusted';

  @override
  String get nyxAdvLockWarn => 'Warn me (notification)';

  @override
  String get nyxAdvLockConnect => 'Connect the VPN by itself';

  @override
  String get nyxAdvLockTrustMobile => 'Trust mobile data';

  @override
  String get nyxAdvLockAddWifi => 'Trust the current Wi-Fi';

  @override
  String get nyxAdvLockLocationHint =>
      'Android shows the Wi-Fi\'s name only with the location permission. It stays on this phone.';

  @override
  String get nyxAdvLockNoSsid =>
      'No Wi-Fi name: connect to Wi-Fi, allow location and turn location on.';

  @override
  String get nyxAdvLockNote =>
      'Network Lock and auto-reconnect run while NyxonFX is open or connected (Android may stop a closed app). For full protection use Always-on VPN with lockdown above.';

  @override
  String get nyxAdvLockWarnTitle => 'Untrusted network';

  @override
  String nyxAdvLockWarnBody(String network) {
    return '$network is not on your trusted list and the VPN is off.';
  }

  @override
  String get nyxAdvNetWifiHidden => 'Wi-Fi (name hidden)';

  @override
  String get nyxAdvNetMobile => 'Mobile data';

  @override
  String get nyxAdvNetNone => 'Offline';

  @override
  String get nyxAdvSpeed => 'Speed test & smart select';

  @override
  String get nyxAdvSpeedRowHint =>
      'Real download test; rank configs by latency, jitter and loss';

  @override
  String get nyxAdvSpeedTitle => 'Speed test';

  @override
  String get nyxAdvSpeedHint =>
      'Downloads up to 10 MB from Cloudflare\'s speed test through the connected public config (or the chosen one) and times it.';

  @override
  String get nyxAdvSpeedRun => 'Run speed test';

  @override
  String get nyxAdvSpeedLatency => 'Latency';

  @override
  String nyxAdvSpeedFailed(String error) {
    return 'The test did not finish: $error';
  }

  @override
  String get nyxAdvSpeedNothing => 'No public config connected or chosen';

  @override
  String get nyxAdvSpeedNote =>
      'A speed test uses data (up to 10 MB). Firefox 50GB is not measured here; use Connection Doctor. Scores: median + 2 × jitter + 15 ms per lost percent; lower is better.';

  @override
  String get nyxAdvSelectTitle => 'Smart select';

  @override
  String get nyxAdvSelectHint =>
      'Each of your configs (the 12 most promising) is tested several times; the score weighs latency, jitter and packet loss.';

  @override
  String get nyxAdvSelectRun => 'Score my configs';

  @override
  String get nyxAdvSelectConnect => 'Connect to best';

  @override
  String get nyxAdvSelectNone => 'No config answered.';

  @override
  String nyxAdvSelectDone(String name) {
    return 'Chosen: $name';
  }

  @override
  String get nyxAdvAutoSelect => 'Auto select';

  @override
  String get nyxAdvAutoSelectHint =>
      'When the app starts, the best-scoring config becomes the chosen one';

  @override
  String nyxAdvProbeLine(int median, int jitter, int loss) {
    return '$median ms · jitter $jitter ms · loss $loss%';
  }

  @override
  String get nyxAdvProbeDead => 'No answer';

  @override
  String get nyxAdvProfiles => 'One-click profiles';

  @override
  String get nyxAdvProfilesHint => 'Max privacy, High speed, Streaming, Gaming';

  @override
  String get nyxAdvProfilePrivacy => 'Max privacy';

  @override
  String get nyxAdvProfilePrivacyHint =>
      'Quad9 encrypted DNS, everything through the tunnel (Iranian sites too), whole device, no WARP';

  @override
  String get nyxAdvProfileSpeed => 'High speed';

  @override
  String get nyxAdvProfileSpeedHint =>
      'Cloudflare DNS, Iranian sites direct, WARP fallback, switch away from configs over 200 ms';

  @override
  String get nyxAdvProfileStreaming => 'Streaming';

  @override
  String get nyxAdvProfileStreamingHint =>
      'Steady over fast: a config is kept through short slow spells (up to 600 ms) so videos do not stall';

  @override
  String get nyxAdvProfileGaming => 'Gaming';

  @override
  String get nyxAdvProfileGamingHint =>
      'Low delay first: configs over 150 ms are left quickly; Iranian sites direct';

  @override
  String get nyxAdvProfileActive => 'Active';

  @override
  String get nyxAdvProfileChanged => 'Changed since';

  @override
  String nyxAdvProfileApplied(String name) {
    return '$name applied';
  }

  @override
  String get nyxAdvProfileNote =>
      'A profile only sets settings that already exist (DNS, TLS fragmentation, WARP, Iranian sites direct, connection type, the public engine\'s switching). You can change any of them afterwards; the profile then shows as changed. The Firefox engine applies them at its next connect.';

  @override
  String get nyxAdvSplit => 'Smart split tunneling';

  @override
  String get nyxAdvSplitHint =>
      'Gaming and Streaming presets, app groups, search';

  @override
  String get nyxAdvSplitPresets => 'Presets';

  @override
  String get nyxAdvSplitGaming => 'Gaming mode';

  @override
  String get nyxAdvSplitStreaming => 'Streaming mode';

  @override
  String get nyxAdvSplitPresetHint =>
      'A preset adds its apps (games; or video and music apps) to the list and makes them the only ones that use the VPN. Others go direct.';

  @override
  String nyxAdvSplitPresetDone(int count) {
    return '$count apps use the VPN now';
  }

  @override
  String get nyxAdvSplitModeBypass =>
      'All apps use the VPN except the checked ones';

  @override
  String get nyxAdvSplitModeOnly => 'Only the checked apps use the VPN';

  @override
  String get nyxAdvSplitPublic => 'Apply to public configs too';

  @override
  String get nyxAdvSplitPublicHint =>
      'The same per-app list for the public configs\' VPN, from the next connect';

  @override
  String get nyxAdvSplitSearch => 'Search apps';

  @override
  String get nyxAdvSplitListOnly => 'Checked apps use the VPN:';

  @override
  String get nyxAdvSplitListBypass => 'Checked apps go direct:';

  @override
  String get nyxAdvGroupAll => 'All';

  @override
  String get nyxAdvGroupGames => 'Games';

  @override
  String get nyxAdvGroupVideo => 'Video';

  @override
  String get nyxAdvGroupAudio => 'Music';

  @override
  String get nyxAdvGroupSocial => 'Social';

  @override
  String get nyxAdvGroupOther => 'Other';

  @override
  String get nyxAdvStealth => 'Stealth mode';

  @override
  String get nyxAdvStealthHint =>
      'One switch for TLS fragmentation and WARP fallback; fragmentation for public configs';

  @override
  String get nyxAdvStealthFirefox => 'Firefox 50GB';

  @override
  String get nyxAdvStealthFrag =>
      'Server name (SNI) split across TCP packets on every connection';

  @override
  String get nyxAdvStealthWarp =>
      'WARP as the automatic fallback when Mozilla is blocked';

  @override
  String get nyxAdvStealthEch =>
      'Encrypted Client Hello stays automatic: used where the relay\'s name publishes a key; it cannot be forced';

  @override
  String get nyxAdvStealthPublic => 'Public configs (sing-box)';

  @override
  String get nyxAdvStealthPublicFrag =>
      'The TLS handshake is split across TCP segments and TLS records (sing-box\'s fragment options), from the next connect';

  @override
  String get nyxAdvStealthUnchanged => 'Left as they are';

  @override
  String get nyxAdvStealthUnchangedHint =>
      'Reality, Hysteria2, TUIC and WireGuard configs: they already hide their handshake or do not use TCP';

  @override
  String get nyxAdvStealthNote =>
      'Stealth can make connections a little slower. Turning it off puts back your earlier TLS fragmentation and WARP settings.';

  @override
  String get nyxAdvHop => 'Multi-Hop';

  @override
  String get nyxAdvHopRowHint => 'Chain two of your configs: entry → exit';

  @override
  String get nyxAdvHopTitle => 'Your chains';

  @override
  String get nyxAdvHopHint =>
      'Traffic goes to the entry server first, then to the exit server, then to the internet (sing-box dials the exit through the entry). The entry\'s operator does not see your destinations; the exit\'s does not see your address. Two hops are slower; automatic switching is off for a chain.';

  @override
  String get nyxAdvHopNew => 'New chain';

  @override
  String get nyxAdvHopEntry => 'Entry (first hop)';

  @override
  String get nyxAdvHopExit => 'Exit (seen by websites)';

  @override
  String get nyxAdvHopName => 'Name (optional)';

  @override
  String get nyxAdvHopNeedTwo => 'Add at least two configs first.';

  @override
  String get nyxAdvHopUdpNote =>
      'A Hysteria2 or TUIC exit needs an entry that carries UDP.';

  @override
  String get nyxAdvHopFailed => 'The chain did not start.';

  @override
  String get nyxAdvHopFirefox => 'Firefox 50GB chain';

  @override
  String get nyxAdvHopFirefoxHint =>
      'Front hop already chains: with Public config, Mozilla is reached through a public config (two operators).';

  @override
  String get nyxAdvHopNote =>
      'Chains are kept on this phone only. Multi-Hop hides who you are from each server; it does not make a public server trustworthy.';

  @override
  String get nyxAdvPrivacy => 'Privacy report';

  @override
  String get nyxAdvPrivacyHint =>
      'Your traffic and who carries it, on this phone only';

  @override
  String get nyxAdvPrivacyTraffic => 'Traffic (counted on this phone)';

  @override
  String get nyxAdvPrivacySession => 'This session';

  @override
  String get nyxAdvPrivacyPublicToday =>
      'Public configs, through the tunnel today';

  @override
  String get nyxAdvPrivacyDirectToday =>
      'Public configs, direct today (Iranian sites)';

  @override
  String get nyxAdvPrivacyPublicMonth =>
      'Public configs, through the tunnel this month';

  @override
  String get nyxAdvPrivacyFirefoxToday => 'Firefox 50GB today';

  @override
  String get nyxAdvPrivacyFirefoxWeek => 'Firefox 50GB, last 7 days';

  @override
  String get nyxAdvPrivacyWho => 'Who carries your traffic';

  @override
  String nyxAdvPrivacyNowPublic(String server) {
    return 'Now: a public config ($server), run by its unknown owner';
  }

  @override
  String get nyxAdvPrivacyNowFirefox =>
      'Now: Firefox 50GB, Mozilla\'s VPN servers';

  @override
  String get nyxAdvPrivacyNowOff => 'Now: not connected';

  @override
  String get nyxAdvPrivacyMozilla =>
      'Firefox 50GB: Mozilla runs the servers and sees your traffic leave them (sites see Mozilla\'s address).';

  @override
  String get nyxAdvPrivacyPublic =>
      'Public configs: whoever runs the server carries your traffic and can see where it goes. NyxonFX does not know them.';

  @override
  String get nyxAdvPrivacyWarp =>
      'With WARP on, some connections go through Cloudflare.';

  @override
  String get nyxAdvPrivacyApp => 'What NyxonFX itself does';

  @override
  String get nyxAdvPrivacyNoAnalytics =>
      'No analytics, no ads, no NyxonFX account, no servers of its own.';

  @override
  String get nyxAdvPrivacyLogs =>
      'Logs, settings, accounts and these numbers stay on this phone. An error report leaves only when you share it.';

  @override
  String get nyxAdvPrivacyFetches =>
      'It downloads, without any ID: its settings file and updates from GitHub, public config lists, and Mozilla\'s or Proton\'s pages when you sign in.';

  @override
  String get nyxAdvPrivacyThisReport =>
      'This report is built on this phone and sent nowhere.';

  @override
  String get nyxAdvPrivacyNote =>
      'Numbers come from the app\'s own meters (Data Saver\'s meter for public configs, the core\'s counter for Firefox 50GB) and may differ from your operator\'s bill.';
}
