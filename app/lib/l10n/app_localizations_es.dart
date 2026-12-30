// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Resumen';

  @override
  String get navAccounts => 'Cuentas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get stateConnected => 'Conectado';

  @override
  String get stateConnecting => 'Conectando…';

  @override
  String get stateWaiting => 'En espera';

  @override
  String get waitingForAccount =>
      'Agregue una Firefox Account en la página Cuentas para conectarse.';

  @override
  String get waitingForEnabledAccount =>
      'Todas las cuentas están desactivadas. Active una en la página Cuentas.';

  @override
  String get stateError => 'Error';

  @override
  String get stateUnknown => 'Desconocido';

  @override
  String get restartProxy => 'Reiniciar el proxy';

  @override
  String copied(String value) {
    return 'Copiado: $value';
  }

  @override
  String get activeAccount => 'Cuenta activa';

  @override
  String get noActiveAccount => 'Sin cuenta activa';

  @override
  String get quotaNotRead => 'Uso de datos aún sin consultar';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String usedOf(String used, String limit) {
    return '$used de $limit usados';
  }

  @override
  String resets(String date) {
    return 'se reinicia el $date';
  }

  @override
  String switchAt(int percent) {
    return 'Cambia de cuenta al $percent %';
  }

  @override
  String get publicIp => 'IP pública';

  @override
  String get testConnection => 'Probar conexión';

  @override
  String get testing => 'Probando…';

  @override
  String get testFailed => 'Falló';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'ahora mismo';

  @override
  String minutesAgo(int n) {
    return 'hace $n min';
  }

  @override
  String hoursAgo(int n) {
    return 'hace $n h';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'a las $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d d $h h';
  }

  @override
  String durationHours(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m min $s s';
  }

  @override
  String durationSeconds(int s) {
    return '$s s';
  }

  @override
  String accountsGuide(String size) {
    return 'Cada Firefox Account tiene $size de datos al mes. Puede agregar varias: cuando una se agota, la aplicación pasa sola a la siguiente.';
  }

  @override
  String get accountsGuideUnlimited =>
      'Las cuentas de Firefox tienen datos ilimitados en este momento.';

  @override
  String accountsOrderNote(int percent) {
    return 'En el orden de esta lista: cada una hasta el $percent %, la última hasta agotar sus datos.';
  }

  @override
  String get addAccount => 'Agregar cuenta';

  @override
  String lowQuotaNotice(String size) {
    return 'Los datos de esta cuenta se están agotando. Agregue otra cuenta para tener $size más.';
  }

  @override
  String get noAccounts => 'Aún no hay cuentas';

  @override
  String get noAccountsHint => 'Agregue una Firefox Account para conectarse.';

  @override
  String get delayTestFailed =>
      'No se pudo medir el retraso de los servidores. Revise su internet.';

  @override
  String get delayFromLastTest => 'De la prueba anterior';

  @override
  String get createAccountTitle => '¿No tiene una Firefox Account?';

  @override
  String get createAccountHint =>
      'Cree una gratis en accounts.firefox.com, vuelva aquí y pulse Agregar cuenta.';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get statusActive => 'Activa';

  @override
  String get statusReady => 'Lista';

  @override
  String get statusNeedsSignIn => 'Requiere iniciar sesión';

  @override
  String get statusRefused => 'Rechazada';

  @override
  String get statusReserved => 'Reservada';

  @override
  String get statusUnavailable => 'No disponible';

  @override
  String statusUnavailableUntil(String date) {
    return 'No disponible hasta $date';
  }

  @override
  String get statusDisabled => 'Desactivada';

  @override
  String get statusEnabled => 'Activada';

  @override
  String get useNow => 'Usar ahora';

  @override
  String get signInAgain => 'Volver a iniciar sesión';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Esta cuenta usó el $percent % de sus datos, así que la siguiente tomó el relevo.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Los datos de este mes se agotaron; se vuelve a usar tras el reinicio mensual.';

  @override
  String get reasonSignInRequired =>
      'Inicie sesión de nuevo para usar esta cuenta.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla pide confirmar el inicio de sesión: pulse «Volver a iniciar sesión» (solo hace falta el código).';

  @override
  String reasonSignInFailed(String detail) {
    return 'El inicio de sesión automático falló ($detail). Inicie sesión de nuevo.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'El último inicio de sesión automático dejó de funcionar al poco tiempo; el próximo intento es a las $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'El inicio de sesión automático no terminó ($detail); se reintentará a las $time.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla rechazó esta cuenta. Vuelva a iniciar sesión en ella; si la rechaza de nuevo, Mozilla no da la VPN a esta cuenta (a menudo una con correo temporal), así que añada otra cuenta.';

  @override
  String get more => 'Más';

  @override
  String get refreshQuota => 'Actualizar uso de datos';

  @override
  String get remove => 'Quitar';

  @override
  String get removeTitle => '¿Quitar la cuenta?';

  @override
  String removeBody(String name) {
    return '$name y su inicio de sesión guardado se quitarán de este equipo. Puede agregarla de nuevo más tarde.';
  }

  @override
  String get unlimitedQuota => 'Datos ilimitados';

  @override
  String get signInTitle => 'Iniciar sesión';

  @override
  String get signInIntro => 'Inicie sesión con una Firefox Account.';

  @override
  String get email => 'Correo electrónico';

  @override
  String get emailInvalid => 'Ingrese el correo de la cuenta';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordEmpty => 'Ingrese la contraseña';

  @override
  String get show => 'Mostrar';

  @override
  String get hide => 'Ocultar';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get done => 'Listo';

  @override
  String get close => 'Cerrar';

  @override
  String get noBrowserTitle => 'No hay navegador en este dispositivo';

  @override
  String get noBrowserText =>
      'Abra esta dirección en su teléfono o computadora:';

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get signingIn => 'Iniciando sesión…';

  @override
  String get accountReady => 'Cuenta lista';

  @override
  String get accountReadyHint => 'Se agregó al final de la lista de cuentas.';

  @override
  String get captchaLabel => 'Caracteres de la imagen';

  @override
  String get codeLabel => 'Código';

  @override
  String get captchaBroken => 'No se pudo mostrar la imagen CAPTCHA.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla envió un código a $email. Ingréselo aquí.';
  }

  @override
  String get stepTotp => 'Ingrese el código de su app de autenticación.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla considera inusual este inicio de sesión y envió un código de desbloqueo a $email. Ingréselo aquí.';
  }

  @override
  String get stepCaptcha => 'Escriba los caracteres de la imagen.';

  @override
  String stepEmailLink(String email) {
    return 'Abra el enlace de confirmación que Mozilla envió a $email. El proceso continuará automáticamente.';
  }

  @override
  String get signInFailed => 'No se añadió la cuenta.';

  @override
  String get signInCancelled => 'Inicio de sesión cancelado.';

  @override
  String get signInNoAccount =>
      'No existe ninguna Firefox Account con este correo.';

  @override
  String get signInNoAccountHint =>
      'Revise el correo, o cree con él una Firefox Account gratuita en el sitio de Mozilla, confírmela desde su bandeja de entrada y luego añádala aquí.';

  @override
  String get createAccountButton => 'Crear una Firefox Account';

  @override
  String get signInWrongPassword => 'Contraseña incorrecta.';

  @override
  String get signInNoPassword =>
      'Esta cuenta no tiene contraseña: se creó iniciando sesión con Google o Apple. Establezca una contraseña y luego inicie sesión aquí con ella.';

  @override
  String get setPasswordButton => 'Establecer contraseña';

  @override
  String get signInTooManyAttempts =>
      'Demasiados intentos. Espere un rato y vuelva a intentarlo.';

  @override
  String get signInUnblockRejected =>
      'No se aceptó el código de desbloqueo. Use el código del correo más reciente de Mozilla.';

  @override
  String get signInWrongCode =>
      'Código incorrecto o caducado. Use el código del correo más reciente de Mozilla; un código anterior deja de funcionar al enviarse uno nuevo.';

  @override
  String get signInWrongTotp =>
      'Código incorrecto. Ingrese el código que muestra ahora la app de autenticación.';

  @override
  String get signInTooManyCodes =>
      'Demasiados códigos incorrectos. Vuelva a iniciar sesión desde el principio.';

  @override
  String get signInTimedOut =>
      'El inicio de sesión tardó demasiado. Vuelva a empezar.';

  @override
  String get signInNetwork =>
      'No se pudo conectar con Mozilla. Revise su internet y vuelva a intentarlo.';

  @override
  String get signInDns =>
      'El DNS no respondió. Active el DNS del sistema en Ajustes, o restablezca los ajustes.';

  @override
  String get coreConnecting => 'Conectando al núcleo…';

  @override
  String get coreLost => 'Se perdió la conexión con el núcleo. Reintentando…';

  @override
  String get cantReachCore => 'No se puede contactar al núcleo';

  @override
  String get startingCore => 'Iniciando el núcleo…';

  @override
  String get retry => 'Reintentar';

  @override
  String errNoCore(String path) {
    return 'No se encontró el programa del núcleo junto a la app ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'El núcleo se detuvo: $detail';
  }

  @override
  String get errNotAnswering => 'El núcleo no responde.';

  @override
  String get errRefused =>
      'El núcleo rechazó la app; puede que pertenezca a otra copia.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsNoMatch => 'No hay coincidencias';

  @override
  String get sectionGeneral => 'General';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get closeBehavior => 'Al cerrar la ventana';

  @override
  String get closeAsk => 'Preguntar siempre';

  @override
  String get closeTray => 'Minimizar a la bandeja';

  @override
  String get closeQuit => 'Salir de la app';

  @override
  String get sectionConnection => 'Conexión';

  @override
  String get localProxy => 'Proxy local';

  @override
  String get systemProxy => 'Proxy del sistema';

  @override
  String get sectionRouting => 'Enrutamiento';

  @override
  String get routingDirect => 'Conexión directa para sitios locales';

  @override
  String get routingDirectHint =>
      'Los sitios e IP del país elegido no pasan por la VPN: abren más rápido y ahorran datos.';

  @override
  String get region => 'País';

  @override
  String get regionIr => 'Irán';

  @override
  String get regionCn => 'China';

  @override
  String get regionRu => 'Rusia';

  @override
  String get regionAf => 'Afganistán';

  @override
  String get regionTr => 'Turquía';

  @override
  String get regionId => 'Indonesia';

  @override
  String get regionBr => 'Brasil';

  @override
  String get regionNone => 'Ninguno';

  @override
  String get saved => 'Guardado';

  @override
  String get dataFolder => 'Carpeta de datos';

  @override
  String get openFolder => 'Abrir carpeta';

  @override
  String get unofficialNote =>
      'Cliente no oficial. Sin afiliación con Mozilla.';

  @override
  String get closeTitle => '¿Cerrar la ventana?';

  @override
  String get closeBody =>
      'Si la minimiza a la bandeja, la VPN sigue conectada. Si sale, se desconecta.';

  @override
  String get rememberChoice => 'Recordar mi elección';

  @override
  String get minimizeToTray => 'Minimizar a la bandeja';

  @override
  String get quit => 'Salir';

  @override
  String get trayOpen => 'Abrir';

  @override
  String get trayQuit => 'Salir';

  @override
  String get trayProxyOnly => 'Solo servicio proxy';

  @override
  String get traySetSystemProxy => 'Configurar proxy del sistema';

  @override
  String errPortInUse(String port) {
    return 'Otro programa usa el puerto $port, por lo que la app no puede contactar a su núcleo.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'Otro programa usa el puerto $port, por lo que el proxy no puede iniciarse.';
  }

  @override
  String get changePort => 'Cambiar puerto';

  @override
  String get portDialogTitle => 'Elija un puerto';

  @override
  String portDialogBody(String port) {
    return 'El puerto $port está ocupado. Abajo se sugiere un puerto libre; puede escribir otro.';
  }

  @override
  String get portChangeBody =>
      'Las aplicaciones se conectan a este puerto. Elija uno entre 1024 y 65535.';

  @override
  String get portLabel => 'Puerto';

  @override
  String get portInvalid => 'Ingrese un puerto entre 1024 y 65535';

  @override
  String get portBusy => 'Este puerto también está en uso';

  @override
  String get portInUse => 'Otro programa usa este puerto';

  @override
  String get save => 'Guardar';

  @override
  String get proxyPort => 'Puerto del proxy';

  @override
  String get appPort => 'Puerto de la app';

  @override
  String get welcomeTitle => 'Bienvenido';

  @override
  String get welcomeBody =>
      'Elija su idioma y su país. Los sitios de su país se abren directamente, sin la VPN: cargan más rápido y ahorran datos.';

  @override
  String get start => 'Comenzar';

  @override
  String routingSuggestTitle(String country) {
    return '¿Conexión directa para $country?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Los sitios e IP de $country se abrirían directamente, sin la VPN. Puede cambiarlo en Enrutamiento.';
  }

  @override
  String get yes => 'Sí';

  @override
  String get notNow => 'Ahora no';

  @override
  String get navServers => 'Servidores';

  @override
  String get navLogs => 'Registros';

  @override
  String get realDelay => 'Latencia real';

  @override
  String noticePort(String port) {
    return 'El proxy de Mozilla no se conecta al puerto $port. Solo los puertos 80, 443, 8080 y 8443 pasan por la VPN.';
  }

  @override
  String get noticeCommand =>
      'Este tipo de conexión no es compatible con la VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count veces, la última $time';
  }

  @override
  String get dismiss => 'Descartar';

  @override
  String get modeRecommended => 'Recomendada';

  @override
  String get modeFastest => 'La más rápida';

  @override
  String get modeRecommendedHint => 'Mozilla elige la ubicación por usted.';

  @override
  String get modeFastestHint =>
      'La ubicación con menor latencia en cada conexión.';

  @override
  String get testDelay => 'Medir latencia real';

  @override
  String get testingDelay => 'Probando… puede tardar un minuto';

  @override
  String get search => 'Buscar';

  @override
  String get noAnswer => 'Sin respuesta';

  @override
  String get noLocationAnswered =>
      'Ningún servidor respondió; los servidores están bloqueados en este internet. Active WARP en Ajustes para que la app pruebe a través de él.';

  @override
  String get noLocationAnsweredWarp =>
      'Ningún servidor respondió, ni siquiera a través de WARP. Pruebe otra conexión a internet.';

  @override
  String get noLocationAnsweredPlain =>
      'Ningún servidor respondió. Pruebe otra conexión a internet.';

  @override
  String get noLocationAnsweredWarpLater =>
      'Ningún servidor respondió. WARP todavía está buscando un camino; vuelva a probar en un momento.';

  @override
  String get dataUsage => 'Uso de datos';

  @override
  String get usageToday => 'Hoy';

  @override
  String get usageYesterday => 'Ayer';

  @override
  String get usageNone => 'Todavía no se ha usado nada.';

  @override
  String get usageDown => 'Descarga';

  @override
  String get usageUp => 'Subida';

  @override
  String get usageVpn => 'Tráfico VPN';

  @override
  String get usageDirect => 'Tráfico directo';

  @override
  String get usageReset => 'Restablecer el uso de datos';

  @override
  String get usageResetTitle => 'Restablecer el uso de datos';

  @override
  String get usageResetBody =>
      'Se borrarán las estadísticas de uso de todos los días y no se podrá deshacer.';

  @override
  String get usageResetConfirm => 'Restablecer';

  @override
  String get usageTotal => 'Total';

  @override
  String get usageAll => 'Todo';

  @override
  String get usageWeek => 'Últimos 7 días';

  @override
  String get usageMonth => 'Últimos 30 días';

  @override
  String usagePage(int page, int pages) {
    return 'Página $page de $pages';
  }

  @override
  String get usageNewer => 'Días más recientes';

  @override
  String get usageOlder => 'Días anteriores';

  @override
  String delayProgress(int done, int total) {
    return '$done de $total probados';
  }

  @override
  String get stopDelayTest => 'Detener';

  @override
  String testedAgo(String ago) {
    return 'Probado $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered de $total respondieron';
  }

  @override
  String get noServers =>
      'Aún no hay servidores. Aparecerán cuando el núcleo contacte a Mozilla.';

  @override
  String get levelAll => 'Todos';

  @override
  String get filter => 'Filtrar';

  @override
  String get follow => 'Desplazamiento automático';

  @override
  String get clear => 'Borrar';

  @override
  String get copyAll => 'Copiar';

  @override
  String get logsCopied => 'Registros copiados';

  @override
  String get noLogs => 'Aún no hay líneas de registro.';

  @override
  String get sectionAccounts => 'Cambio automático de cuenta';

  @override
  String get switchThreshold => 'Cambiar de cuenta al';

  @override
  String get switchThresholdHint =>
      'La siguiente cuenta toma el relevo cuando se consume este porcentaje de los datos.';

  @override
  String get signInMethod => 'Método de inicio de sesión';

  @override
  String get signInMethodBrowser => 'Iniciar sesión con el navegador';

  @override
  String get signInMethodApi => 'Iniciar sesión directamente';

  @override
  String get browserSignInBroken =>
      'No se pudo abrir la página de inicio de sesión.';

  @override
  String get browserSignInBlocked =>
      'Mozilla no completó el último paso para añadir la cuenta (HTTP 406).';

  @override
  String get browserSignInFallback => 'Iniciar sesión con correo y contraseña';

  @override
  String get backupExport => 'Guardar copia de seguridad';

  @override
  String get backupImport => 'Importar copia de seguridad';

  @override
  String backupSaved(String name) {
    return 'Guardado: $name';
  }

  @override
  String get backupImportTitle => '¿Agregar estas cuentas?';

  @override
  String get backupAccountExists =>
      'Ya agregada; tomará el inicio de sesión del archivo';

  @override
  String get backupImportAction => 'Agregar';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cuentas agregadas',
      one: '1 cuenta agregada',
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
      'Uno por línea: https://…/dns-query, tls://… o una dirección IP.';

  @override
  String get dnsFallback => 'Usar el DNS del sistema como respaldo';

  @override
  String get testDns => 'Probar DNS';

  @override
  String get transport => 'Protocolo';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'Versión de IP';

  @override
  String get ipVersionAuto => 'Automático (IPv4 primero, luego IPv6)';

  @override
  String get ipVersionDual => 'Ambos a la vez (dual-stack)';

  @override
  String get ipVersionV6First => 'IPv6 primero, luego IPv4';

  @override
  String get ipVersionV4 => 'Solo IPv4';

  @override
  String get ipVersionV6 => 'Solo IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'Tamaño de paquete de la interfaz VPN, de 1280 a 9000. Vacío: automático.';

  @override
  String get tunMtuInvalid => 'Un número de 1280 a 9000, o vacío';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Directo';

  @override
  String get directRulesHint =>
      'Los sitios y direcciones de esta lista se abren sin la VPN, directamente por tu propia conexión.';

  @override
  String get restoreRegionRules => 'Restaurar las reglas del país';

  @override
  String get blockRules => 'Bloquear';

  @override
  String get blockRulesHint =>
      'Los sitios y direcciones de esta lista se bloquean: por ejemplo, anuncios o sitios que nunca quieres abrir.';

  @override
  String get proxyRules => 'Siempre por el proxy';

  @override
  String get proxyRulesHint =>
      'Los sitios y direcciones de esta lista van siempre por el proxy, aunque también estén en la lista Directo o Bloquear.';

  @override
  String get rulesTitle => 'Reglas';

  @override
  String get ruleSyntaxTitle => 'Cómo escribir una regla';

  @override
  String get resolveDomains => 'Aplicar reglas de IP a dominios';

  @override
  String get routingLists => 'Archivos geo';

  @override
  String routingMissingTags(String rules) {
    return 'Omitidas porque las listas no tienen esa etiqueta: $rules. Otra fuente de listas puede tenerla.';
  }

  @override
  String get listSourceNoIranTitle =>
      'Estas listas están incompletas para Irán';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source no tiene la lista de sitios de Irán, así que van por la VPN. Para Irán, $better es mejor.';
  }

  @override
  String get listSourceNoIranConfirm => 'Usar de todos modos';

  @override
  String get listSource => 'Origen de las listas';

  @override
  String get listSourceCustom => 'Manual';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Actualizado $ago';
  }

  @override
  String get updateLists => 'Actualizar los archivos geo';

  @override
  String get listsUpdated => 'Los archivos geo se actualizaron.';

  @override
  String get testDestination => 'Comprobar la ruta de un sitio';

  @override
  String get destinationHint => 'Un nombre, una dirección o una URL';

  @override
  String get check => 'Comprobar';

  @override
  String get routeDirect => 'Conexión directa';

  @override
  String get routeProxy => 'Pasa por la VPN';

  @override
  String get routeBlock => 'Bloqueado';

  @override
  String ruleMatched(String rule) {
    return 'Regla: $rule';
  }

  @override
  String get portRefusedNote =>
      'El proxy de Mozilla no se conecta a este puerto.';

  @override
  String get sectionAdvanced => 'Avanzado';

  @override
  String get tlsFragment => 'Fragmentación TLS';

  @override
  String get tlsFragmentAuto => 'Automático';

  @override
  String get tlsFragmentAutoHint =>
      'Prueba otros métodos si falla la conexión normal.';

  @override
  String get tlsFragmentOff => 'Desactivado';

  @override
  String get tlsFragmentFirstByte => 'Primer byte';

  @override
  String get tlsFragmentSni => 'Nombre del servidor (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Divide el encabezado TLS en el primer byte (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Divide el nombre del servidor (SNI) en varios paquetes TCP';

  @override
  String get tlsFragmentRecord => 'Registro TLS';

  @override
  String get tlsFragmentRecordHint =>
      'Divide el nombre del servidor (SNI) en dos registros TLS';

  @override
  String get tlsFragmentOffHint => 'Conexión TLS normal';

  @override
  String get sectionBypass => 'Si Mozilla está bloqueado';

  @override
  String get sharedRelay => 'Relé compartido';

  @override
  String get sharedRelayHint =>
      'Usar los relés compartidos de la aplicación si Mozilla bloquea tu región. Un relé personal activado tiene prioridad.';

  @override
  String get personalRelay => 'Relé personal';

  @override
  String get apiRelay => 'Servidor de retransmisión';

  @override
  String get apiRelayUse => 'Usar el servidor de retransmisión';

  @override
  String get apiRelayHint =>
      'Su propio Cloudflare Worker, o relay.php en su propio alojamiento.\nSolo se usa cuando Mozilla no responde directamente: el inicio de sesión, las cuentas y la lista de servidores pasan por él, no el tráfico de la VPN.';

  @override
  String get upstreamProxy => 'Proxy ascendente';

  @override
  String get upstreamProxyOn => 'Proxy ascendente activado';

  @override
  String get upstreamProxyAddress => 'Dirección del proxy';

  @override
  String get upstreamProxyPort => 'Puerto';

  @override
  String get upstreamProxyHint =>
      'La conexión con Mozilla pasa por este proxy, para redes que bloquean o ralentizan Mozilla.\nSi el proxy se ejecuta en este dispositivo, déjelo fuera de la VPN.';

  @override
  String get upstreamProxyInvalid =>
      'Introduzca la dirección del proxy, como 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Introduzca un puerto del 1 al 65535.';

  @override
  String get upstreamProxyOwn =>
      'Ese es el proxy de esta misma aplicación. Introduzca otro.';

  @override
  String get apiRelayInvalid => 'Debe ser una dirección https://.';

  @override
  String get listenAddress => 'Acceso al proxy';

  @override
  String get listenLocal => '127.0.0.1 · solo este dispositivo';

  @override
  String get listenAll => '0.0.0.0 · todas las redes (LAN)';

  @override
  String get proxyUsername => 'Usuario del proxy';

  @override
  String get proxyPassword => 'Contraseña del proxy';

  @override
  String get proxyLoginHint =>
      'Las apps deberán usar este usuario y contraseña. Deje ambos vacíos para no pedirlos.';

  @override
  String get loginBothOrNone => 'Complete ambos o deje ambos vacíos.';

  @override
  String get proxyLogin => 'Usuario y contraseña del proxy';

  @override
  String get idleSleep => 'Suspender tras inactividad';

  @override
  String get sleepNever => 'Nunca';

  @override
  String sleepMinutes(int count) {
    return '$count minutos';
  }

  @override
  String get sleepHour => '1 hora';

  @override
  String get showPublicIp => 'Mostrar la IP pública';

  @override
  String get speedInNotification => 'Mostrar la velocidad en la notificación';

  @override
  String get showAppModeSwitch => 'Cambio rápido de modo VPN';

  @override
  String get liveTraffic => 'Velocidad actual';

  @override
  String get totalTraffic => 'Tráfico total';

  @override
  String get verboseLogs => 'Registros detallados';

  @override
  String get webDashboard => 'Panel web';

  @override
  String get webDashboardOpen => 'Abrir';

  @override
  String get webDashboardHint => 'Ajustes avanzados y más herramientas';

  @override
  String numberInvalid(int min, int max) {
    return 'Ingrese un número entre $min y $max';
  }

  @override
  String get notifySwitchedTitle => 'Se cambió de cuenta';

  @override
  String notifySwitchedBody(String name) {
    return 'Ahora se usa $name.';
  }

  @override
  String get notifySignInTitle => 'Se requiere iniciar sesión';

  @override
  String get notifySignInBody =>
      'Una cuenta necesita volver a iniciar sesión. Vaya a la página Cuentas.';

  @override
  String get navAbout => 'Acerca de';

  @override
  String get appVersionLabel => 'Versión de la app';

  @override
  String get coreVersionLabel => 'Versión del núcleo';

  @override
  String get checkUpdates => 'Buscar actualizaciones';

  @override
  String get checkingUpdates => 'Buscando…';

  @override
  String get upToDate => 'Tiene la última versión.';

  @override
  String updateAvailable(String version) {
    return 'La versión $version está disponible.';
  }

  @override
  String updateRequired(String version) {
    return 'Actualiza a la versión $version. Esta actualización es necesaria.';
  }

  @override
  String get download => 'Descargar';

  @override
  String updateCheckFailed(String error) {
    return 'No se pudieron buscar actualizaciones: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'No se pudo conectar con GitHub. Comprueba tu conexión a internet e inténtalo de nuevo.';

  @override
  String get updateNow => 'Actualizar';

  @override
  String updateDownloading(String version) {
    return 'Descargando la versión $version…';
  }

  @override
  String updateReady(String version) {
    return 'La versión $version está lista para instalarse.';
  }

  @override
  String updateInstalling(String version) {
    return 'Instalando la versión $version. La app se cerrará y se volverá a abrir.';
  }

  @override
  String updateFailed(String version) {
    return 'No se pudo actualizar a la versión $version.';
  }

  @override
  String updateDone(String version) {
    return 'Actualizada a la versión $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'La actualización a la versión $version no terminó, así que la app volvió a la versión anterior.';
  }

  @override
  String updateDenied(String version) {
    return 'El sistema no dejó que la app reemplazara sus archivos, así que la versión $version no se instaló. Descárgala e instálala a mano.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS no dejó que la app se actualizara a la versión $version. Permite Arman VPN en System Settings › Privacy & Security › App Management, o descarga la nueva versión.';
  }

  @override
  String get repoNotSet => 'El repositorio de GitHub aún no está configurado.';

  @override
  String get sourceCode => 'Código fuente';

  @override
  String get tapToConnect => 'Haga clic para conectar';

  @override
  String get tapToDisconnect => 'Haga clic para desconectar';

  @override
  String get startOnBoot => 'Iniciar al arrancar';

  @override
  String get connectOnStartup => 'Conectar al arrancar';

  @override
  String get autostartShowsWindow => 'Mostrar la ventana de la app';

  @override
  String get proxyServiceActive => 'Servicio de proxy activo';

  @override
  String get navHome => 'Inicio';

  @override
  String get groupApp => 'App';

  @override
  String get groupNetwork => 'Red';

  @override
  String get stateOff => 'Desconectado';

  @override
  String get tapToConnectPhone => 'Toque para conectar';

  @override
  String get tapToDisconnectPhone => 'Toque para desconectar';

  @override
  String get tapToConnectTv => 'Pulse OK para conectar';

  @override
  String get tapToDisconnectTv => 'Pulse OK para desconectar';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Ubicación recomendada';

  @override
  String dataLeftOf(String limit) {
    return 'de $limit';
  }

  @override
  String get homeLocation => 'Ubicación';

  @override
  String get connectedTo => 'Conectado a';

  @override
  String get vpnNotAllowed =>
      'La VPN necesita su permiso. Toque el botón de nuevo y permítalo.';

  @override
  String get dataUsedTitle => 'Datos usados';

  @override
  String get monthlyData => 'Datos';

  @override
  String get bypassApps => 'Proxy por app';

  @override
  String get appClipboardImport => 'Importar desde el portapapeles';

  @override
  String get appClipboardExport => 'Exportar al portapapeles';

  @override
  String get appClipboardUnavailable => 'No se pudo acceder al portapapeles.';

  @override
  String get appClipboardNoMatches =>
      'Ninguna app instalada coincide con los nombres de paquete del portapapeles.';

  @override
  String get appClipboardMerge => 'Combinar';

  @override
  String get appClipboardReplace => 'Reemplazar';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Coincidencias entre las apps instaladas: $count. ¿Quieres añadirlas a la selección actual o reemplazarla?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apps importadas: $count.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nombres de paquete copiados: $count.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'No se pudo conectar. Revise su internet.';

  @override
  String get failUnreachable =>
      'No se pudo llegar a los servidores de Mozilla. Pruebe con otra conexión a internet.';

  @override
  String get failUpstreamProxy =>
      'No se pudo llegar a Mozilla a través del proxy ascendente. Compruebe que esté en funcionamiento.';

  @override
  String get failInsideVpn => 'Este internet ya pasa por una VPN. Desactívela.';

  @override
  String get failRefused =>
      'El servidor de Mozilla rechazó la conexión. Vuelva a intentarlo en unos minutos.';

  @override
  String get failLocationRefused =>
      'Este país no está disponible para su cuenta. Elija otro país.';

  @override
  String get useRecommendedLocation => 'Usar la ubicación recomendada';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Eligió $chosen, pero su IP está en $exit.';
  }

  @override
  String get failSignIn =>
      'La sesión de esta cuenta caducó. Vuelva a iniciar sesión en la página Cuentas.';

  @override
  String get failQuota =>
      'Los datos de este mes se agotaron. Añada otra cuenta.';

  @override
  String get failNotEntitled =>
      'Mozilla no permite que esta cuenta use la VPN. Añada otra cuenta.';

  @override
  String get failRegion => 'Mozilla no ofrece su servicio en su país.';

  @override
  String get failServer =>
      'El servicio de Mozilla tiene un problema temporal. La aplicación lo reintentará sola.';

  @override
  String get failNoAccount =>
      'Ninguna cuenta está lista. Abra la página Cuentas.';

  @override
  String get failTestSite =>
      'Conectado al servidor, pero los sitios no abren. Pruebe otro país.';

  @override
  String get failOther => 'No se pudo conectar. Inténtelo de nuevo.';

  @override
  String get failNoInternet =>
      'Sin internet. Revise el Wi-Fi o los datos móviles.';

  @override
  String get waitingForNetwork => 'Esperando una conexión a internet…';

  @override
  String proxyStartFailed(String port) {
    return 'El proxy no pudo iniciarse en el puerto $port. Elige otro puerto.';
  }

  @override
  String get connectionSettings => 'Ajustes de conexión';

  @override
  String get appModeExclude => 'Excluir apps seleccionadas';

  @override
  String get appModeInclude => 'Solo apps seleccionadas';

  @override
  String get appModeExcludeHint =>
      'Las apps seleccionadas se conectan directamente, sin la VPN: por ejemplo, apps bancarias que rechazan direcciones extranjeras.';

  @override
  String get appModeIncludeHint =>
      'Solo las apps seleccionadas pasan por la VPN; las demás se conectan directamente.';

  @override
  String get modeAllApps => 'Todas las apps';

  @override
  String get modeAllAppsHint => 'Todas las apps pasan por la VPN';

  @override
  String get modeSelectedApps => 'Apps seleccionadas';

  @override
  String get modeSelectedAppsHint => 'Solo las apps seleccionadas';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps por la VPN',
      one: '1 app por la VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps directas',
      one: '1 app directa',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn =>
      'Todo el tráfico del teléfono pasa por la VPN.';

  @override
  String fromRegionList(String region) {
    return 'Sugerida: en la lista de $region';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Modo de conexión';

  @override
  String get modeProxyHint =>
      'Solo las apps configuradas para usar el proxy pasan por él.';

  @override
  String get modeSystemProxyHint =>
      'Windows y la mayoría de las apps pasan por el proxy.';

  @override
  String get modeSystemProxyHintOther =>
      'Los navegadores y la mayoría de las apps pasan por el proxy.';

  @override
  String get suggestedApps => 'Apps sugeridas';

  @override
  String get showSystemApps => 'Mostrar apps del sistema';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps sugeridas seleccionadas',
      one: '1 app sugerida seleccionada',
      zero: 'Las apps sugeridas ya están seleccionadas',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Automático';

  @override
  String get locationsSection => 'Ubicaciones';

  @override
  String get dnsSummaryOk => 'El DNS cifrado funciona';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nombres no se resolvieron',
      one: '1 nombre no se resolvió',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'a través de $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'El DNS de su red respondió a $count nombres con una dirección de filtrado. Esta app no lo usa para esos nombres.',
      one: 'El DNS de su red respondió a 1 nombre con una dirección de filtrado. Esta app no lo usa para ese nombre.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Respuesta:';

  @override
  String get dnsNetworkAnswer => 'DNS de la red:';

  @override
  String get dnsFiltered => 'filtrado';

  @override
  String get rulesSyntaxTitle => 'Una regla por línea';

  @override
  String get ruleDomain => 'El sitio y sus subdominios';

  @override
  String get ruleFull => 'Exactamente este nombre';

  @override
  String get ruleKeyword => 'Nombres que contienen la palabra';

  @override
  String get ruleGeosite => 'Sitios de una etiqueta en los archivos geo';

  @override
  String get ruleGeoip => 'Direcciones de un país en los archivos geo';

  @override
  String get ruleIp => 'Una dirección o una red';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Solo proxy';

  @override
  String get noNetwork =>
      'Sin conexión a internet. Active el Wi-Fi o los datos móviles.';

  @override
  String get blockAds => 'Bloquear anuncios';

  @override
  String systemProxyTakenBy(String address) {
    return 'Otro programa cambió el proxy del sistema a $address, así que el tráfico no pasa por la VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Otro programa desactivó el proxy del sistema, así que el tráfico no pasa por la VPN.';

  @override
  String get setSystemProxyAgain => 'Volver a configurarlo';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Todo el tráfico de $os pasa por la VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'Esperando permiso para instalar el servicio TUN…';

  @override
  String get tunInstallCancelled =>
      'El modo TUN necesita permiso de administrador una vez. No se concedió, así que el modo no cambió.';

  @override
  String tunInstallFailed(String error) {
    return 'No se pudo instalar el servicio TUN: $error';
  }

  @override
  String get tunStarting => 'Iniciando el modo TUN…';

  @override
  String get tunFailed => 'El modo TUN no pudo iniciarse. Reintentando…';

  @override
  String get tunLost =>
      'El modo TUN se detuvo de forma inesperada. Reintentando…';

  @override
  String get tunNotRunning =>
      'El servicio TUN no se está ejecutando. Reintentando…';

  @override
  String get tunMissing => 'El servicio TUN no está instalado.';

  @override
  String get tunOutdated =>
      'El servicio TUN es más antiguo que esta app. Vuelva a instalarlo para usar el modo TUN.';

  @override
  String get tunAppOutdated =>
      'El servicio TUN es más reciente que esta app. Actualice la app para usar el modo TUN.';

  @override
  String get tunBusy => 'Otra copia de Arman VPN está usando el modo TUN.';

  @override
  String get tunNoDriver =>
      'El controlador TUN del sistema no está disponible. Reinicia el ordenador e inténtalo de nuevo.';

  @override
  String get tunInstall => 'Instalar';

  @override
  String get tunInstallAgain => 'Volver a instalar';

  @override
  String get trayTunMode => 'Modo TUN (todas las apps)';

  @override
  String get removeTunService => 'Quitar el servicio TUN';

  @override
  String get removeTunServiceHint =>
      'Quita el servicio del sistema que usa el modo TUN. Al elegir TUN otra vez, se vuelve a instalar.';

  @override
  String get tunServiceRemoved => 'Se quitó el servicio TUN.';

  @override
  String get tunInstallPrompt =>
      'Arman VPN quiere instalar el servicio para el modo TUN.';

  @override
  String get tunRemovePrompt =>
      'Arman VPN quiere quitar el servicio del modo TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'No se pudo quitar el servicio TUN: $error';
  }

  @override
  String get sectionTun => 'Ajustes de TUN';

  @override
  String get tunPrograms => 'Programas que no usan la VPN';

  @override
  String get tunProgramsHint =>
      'Se conectan directamente, no a través de Mozilla. Solo para programas que funcionan sin VPN.';

  @override
  String get tunProgramsEmpty => 'Aún no hay programas.';

  @override
  String get addProgram => 'Añadir programa';

  @override
  String get programFiles => 'Programas';

  @override
  String get tunProgramAll => 'Todo el tráfico directo';

  @override
  String get tunProgramAllHint => 'Todo el programa se conecta directamente.';

  @override
  String get tunProgramUdp => 'Solo UDP directo';

  @override
  String get tunProgramUdpHint =>
      'Solo su UDP se conecta directamente; el resto pasa por la VPN.';

  @override
  String get udpNoticeSetting => 'Aviso de UDP bloqueado';

  @override
  String udpNoticeBody(String program) {
    return 'El tráfico UDP de $program no pasa por la VPN.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'El proxy ascendente $address está en este equipo, pero no se encontró su programa. Añádelo a “Programas que no usan la VPN” (Ajustes, TUN), o sus conexiones volverán a la VPN en bucle.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'El proxy ascendente $address está en este equipo y, en modo TUN, sus conexiones vuelven a la VPN en bucle. Usa el modo de proxy del sistema o un proxy en otro dispositivo.';
  }

  @override
  String get dontShowAgain => 'No volver a mostrar';

  @override
  String get addRunningProgram => 'De los programas en ejecución';

  @override
  String get addProgramFile => 'Elegir un archivo…';

  @override
  String get addProgramName => 'Escribir un nombre…';

  @override
  String get programNameHint =>
      'El nombre de archivo de un programa, como steam.exe; * significa cualquier texto (steam* son todos los programas de Steam).';

  @override
  String get runningProgramsEmpty => 'No hay otros programas en ejecución.';

  @override
  String get tabLog => 'Registro';

  @override
  String get tabConnections => 'Conexiones';

  @override
  String get connectionsEmpty => 'Aún no hay conexiones.';

  @override
  String connectionsOpen(int count) {
    return '$count abiertas';
  }

  @override
  String get connTime => 'Hora';

  @override
  String get connRoute => 'Regla';

  @override
  String get connDestination => 'Destino';

  @override
  String get connInbound => 'Entrada';

  @override
  String get connProtocol => 'Protocolo';

  @override
  String get connColumns => 'Columnas';

  @override
  String get connTraffic => 'Tráfico';

  @override
  String get connDuration => 'Duración';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Directo';

  @override
  String get connRouteBlocked => 'Bloqueado';

  @override
  String get connRoutePort => 'Puerto rechazado';

  @override
  String get connRouteFailed => 'Fallido';

  @override
  String get testRelay => 'Comprobar el relé';

  @override
  String get relayTestTitle => 'Prueba del relé';

  @override
  String get relayTestHint =>
      'Solo comprueba el relé. No envía solicitudes a Mozilla ni datos de la cuenta.';

  @override
  String get relayTestPassed => 'El relé está listo';

  @override
  String get relayTestFailed => 'No se pudo confirmar el estado del relé';

  @override
  String get relayTestCopy => 'Copiar informe';

  @override
  String get relayTestInterrupted =>
      'La prueba terminó antes de recibir un resultado completo.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Cuando tu red bloquea Mozilla, la conexión pasa por WARP de Cloudflare.';

  @override
  String get warpUnavailable => 'WARP no está incluido en esta versión.';

  @override
  String get warpServer => 'Servidor de WARP';

  @override
  String get warpSitesSee => 'Los sitios ven';

  @override
  String get warpLog => 'Registro de WARP';

  @override
  String get warpHelped => 'Conectado mediante WARP';

  @override
  String get warpNetwork => 'Tu red';

  @override
  String get warpTest => 'Probar WARP';

  @override
  String get warpTesting => 'Probando…';

  @override
  String get warpTestFailed => 'No funcionó';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'Salida propia de WARP';

  @override
  String get warpLogCopy => 'Copiar el registro';

  @override
  String get warpLogClear => 'Borrar el registro';

  @override
  String get warpPath => 'Ruta de la conexión';

  @override
  String get warpOnlyWarnTitle => '¿Usar solo WARP?';

  @override
  String get warpOnlyWarn =>
      'No se usará Mozilla y todas las conexiones pasarán por WARP. ¿Seguro?';

  @override
  String get warpOnlyConfirm => 'Activar';

  @override
  String get warpAdvanced => 'Ajustes de WARP';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'Escriba un dominio como chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      'Escriba una IP y un puerto como 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Nombres sugeridos';

  @override
  String get warpSniInUse => 'en uso ahora';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'Un número de 576 a 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'Solo con HTTP/3';

  @override
  String get warpServices => 'Apps por WARP';

  @override
  String get warpServicesHint =>
      'Todo lo que elijas o añadas aquí va por WARP en lugar de Mozilla. Si WARP no está conectado, va por Mozilla.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Otros sitios';

  @override
  String get warpRulesHint => 'Dominios o IP, uno por línea';

  @override
  String get warpOtherPorts => 'Puertos que Mozilla no admite';

  @override
  String get warpOtherPortsHint =>
      'El tráfico TCP y UDP en estos puertos va por WARP.';

  @override
  String get failWarp =>
      'WARP está buscando una vía de conexión. Espere, por favor.';

  @override
  String get upstreamProxyTest => 'Probar';

  @override
  String get upstreamProxyWorks => 'El proxy funciona';

  @override
  String get upstreamProxyNoAnswer =>
      'No llegó respuesta a través de este proxy. Revise la dirección, el puerto y el inicio de sesión.';

  @override
  String get warpMode => 'Modo WARP';

  @override
  String get warpModeAuto => 'Automático';

  @override
  String get warpModeAutoHint =>
      'Primero se conecta a Mozilla directamente y, si falla, a través de WARP.';

  @override
  String get warpModeAlways => 'Siempre a través de WARP';

  @override
  String get warpModeAlwaysHint =>
      'La conexión con Mozilla siempre pasa por WARP.';

  @override
  String get warpModeOnly => 'Solo WARP';

  @override
  String get warpModeOnlyHint => 'Se omite Mozilla y todo pasa por WARP.';

  @override
  String get warpModeOff => 'Desactivado';

  @override
  String get warpModeOffHint => 'No se usa WARP.';

  @override
  String get failWarpGaveUp => 'WARP no pudo conectarse. Inténtelo de nuevo.';

  @override
  String get resetSettings => 'Restablecer ajustes';

  @override
  String get resetSettingsText =>
      '¿Seguro que quieres volver a los ajustes predeterminados?';

  @override
  String get reset => 'Restablecer';

  @override
  String get resetSettingsDone => 'Ajustes restablecidos';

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
