// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Overview';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get navSettings => 'Settings';

  @override
  String get stateConnected => 'Connected';

  @override
  String get stateConnecting => 'Connecting…';

  @override
  String get stateWaiting => 'Waiting';

  @override
  String get waitingForAccount =>
      'Add a Firefox Account on the Accounts page to connect.';

  @override
  String get waitingForEnabledAccount =>
      'All accounts are turned off. Turn one on in Accounts.';

  @override
  String get stateError => 'Error';

  @override
  String get stateUnknown => 'Unknown';

  @override
  String get restartProxy => 'Restart the proxy';

  @override
  String copied(String value) {
    return 'Copied $value';
  }

  @override
  String get activeAccount => 'Active account';

  @override
  String get noActiveAccount => 'No active account';

  @override
  String get quotaNotRead => 'Quota not read yet';

  @override
  String get unlimited => 'Unlimited';

  @override
  String usedOf(String used, String limit) {
    return '$used of $limit used';
  }

  @override
  String resets(String date) {
    return 'resets $date';
  }

  @override
  String switchAt(int percent) {
    return 'Switches account at $percent%';
  }

  @override
  String get publicIp => 'Public IP';

  @override
  String get testConnection => 'Test connection';

  @override
  String get testing => 'Testing…';

  @override
  String get testFailed => 'Failed';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String hoursAgo(int n) {
    return '$n h ago';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'at $time';
  }

  @override
  String durationDays(int d, int h) {
    return '${d}d ${h}h';
  }

  @override
  String durationHours(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String durationMinutes(int m, int s) {
    return '${m}m ${s}s';
  }

  @override
  String durationSeconds(int s) {
    return '${s}s';
  }

  @override
  String accountsGuide(String size) {
    return 'Each Firefox Account has $size of data a month. You can add several: when one runs out, the app moves to the next one by itself.';
  }

  @override
  String get accountsGuideUnlimited =>
      'Firefox Accounts have unlimited data at the moment.';

  @override
  String accountsOrderNote(int percent) {
    return 'In the order of this list: each up to $percent%, the last one until its data runs out.';
  }

  @override
  String get addAccount => 'Add account';

  @override
  String lowQuotaNotice(String size) {
    return 'This account is running out of data. Add another account to get $size more.';
  }

  @override
  String get noAccounts => 'No accounts yet';

  @override
  String get noAccountsHint => 'Add a Firefox Account to connect.';

  @override
  String get delayTestFailed =>
      'Couldn\'t measure the servers\' delay. Check your internet.';

  @override
  String get delayFromLastTest => 'From the last test';

  @override
  String get createAccountTitle => 'Don\'t have a Firefox Account?';

  @override
  String get createAccountHint =>
      'Create one for free at accounts.firefox.com, then come back and press Add account.';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get statusActive => 'Active';

  @override
  String get statusReady => 'Ready';

  @override
  String get statusNeedsSignIn => 'Needs sign-in';

  @override
  String get statusRefused => 'Refused';

  @override
  String get statusReserved => 'Reserved';

  @override
  String get statusUnavailable => 'Unavailable';

  @override
  String statusUnavailableUntil(String date) {
    return 'Unavailable until $date';
  }

  @override
  String get statusDisabled => 'Disabled';

  @override
  String get statusEnabled => 'Enabled';

  @override
  String get useNow => 'Use now';

  @override
  String get signInAgain => 'Sign in again';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Used $percent% of its data, so the next account took over.';
  }

  @override
  String get reasonQuotaExhausted =>
      'This month\'s data is used up; it is used again after the monthly reset.';

  @override
  String get reasonSignInRequired => 'Sign in again to use this account.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla asks to confirm the sign-in: press Sign in again (only the code is needed).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Automatic sign-in failed ($detail). Sign in again.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'The last automatic sign-in stopped working soon after; the next try is at $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Automatic sign-in could not finish ($detail); trying again at $time.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla refused this account. Sign in to it again; if it is refused again, Mozilla does not give this account the VPN (often one with a temporary email), so add another account.';

  @override
  String get more => 'More';

  @override
  String get refreshQuota => 'Refresh quota';

  @override
  String get remove => 'Remove';

  @override
  String get removeTitle => 'Remove account?';

  @override
  String removeBody(String name) {
    return '$name and its saved sign-in will be removed from this computer. You can add it again later.';
  }

  @override
  String get unlimitedQuota => 'Unlimited quota';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInIntro => 'Sign in with a Firefox Account.';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Enter the account email';

  @override
  String get password => 'Password';

  @override
  String get passwordEmpty => 'Enter the password';

  @override
  String get show => 'Show';

  @override
  String get hide => 'Hide';

  @override
  String get signIn => 'Sign in';

  @override
  String get continueLabel => 'Continue';

  @override
  String get done => 'Done';

  @override
  String get close => 'Close';

  @override
  String get noBrowserTitle => 'No browser on this device';

  @override
  String get noBrowserText => 'Open this address on your phone or computer:';

  @override
  String get cancel => 'Cancel';

  @override
  String get tryAgain => 'Try again';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get accountReady => 'Account ready';

  @override
  String get accountReadyHint => 'It joined the end of the account order.';

  @override
  String get captchaLabel => 'Characters in the image';

  @override
  String get codeLabel => 'Code';

  @override
  String get captchaBroken => 'The CAPTCHA image could not be shown.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla emailed a code to $email. Enter it here.';
  }

  @override
  String get stepTotp => 'Enter the code from your authenticator app.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla finds this sign-in unusual and emailed an unblock code to $email. Enter it here.';
  }

  @override
  String get stepCaptcha => 'Type the characters in the image.';

  @override
  String stepEmailLink(String email) {
    return 'Open the confirmation link Mozilla emailed to $email. This continues by itself.';
  }

  @override
  String get signInFailed => 'The account was not added.';

  @override
  String get signInCancelled => 'Sign-in cancelled.';

  @override
  String get signInNoAccount => 'No Firefox Account exists for this email.';

  @override
  String get signInNoAccountHint =>
      'Check the email, or create a free Firefox Account with it on Mozilla\'s site, confirm it from your inbox, then add it here.';

  @override
  String get createAccountButton => 'Create a Firefox Account';

  @override
  String get signInWrongPassword => 'Incorrect password.';

  @override
  String get signInNoPassword =>
      'This account has no password: it was made with Google or Apple sign-in. Set a password, then sign in here with it.';

  @override
  String get setPasswordButton => 'Set a password';

  @override
  String get signInTooManyAttempts =>
      'Too many attempts. Wait a while and try again.';

  @override
  String get signInUnblockRejected =>
      'The unblock code was not accepted. Use the code from the latest email from Mozilla.';

  @override
  String get signInWrongCode =>
      'Wrong or expired code. Use the code from the latest email from Mozilla; an older code stops working when a new one is sent.';

  @override
  String get signInWrongTotp =>
      'Wrong code. Enter the code the authenticator app shows now.';

  @override
  String get signInTooManyCodes =>
      'Too many wrong codes. Start the sign-in again.';

  @override
  String get signInTimedOut => 'The sign-in took too long. Start it again.';

  @override
  String get signInNetwork =>
      'Mozilla could not be reached. Check your internet and try again.';

  @override
  String get signInDns =>
      'DNS did not answer. Turn on the system DNS in Settings, or reset the settings.';

  @override
  String get coreConnecting => 'Connecting to the core…';

  @override
  String get coreLost => 'Lost the connection to the core. Retrying…';

  @override
  String get cantReachCore => 'Can\'t reach the core';

  @override
  String get startingCore => 'Starting the core…';

  @override
  String get retry => 'Retry';

  @override
  String errNoCore(String path) {
    return 'The core program was not found next to the app ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'The core stopped: $detail';
  }

  @override
  String get errNotAnswering => 'The core is not answering.';

  @override
  String get errRefused =>
      'The core refused the app; it may belong to another copy.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsNoMatch => 'Nothing matches that';

  @override
  String get sectionGeneral => 'General';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get closeBehavior => 'When closing the window';

  @override
  String get closeAsk => 'Ask every time';

  @override
  String get closeTray => 'Minimize to the tray';

  @override
  String get closeQuit => 'Quit the app';

  @override
  String get sectionConnection => 'Connection';

  @override
  String get localProxy => 'Local proxy';

  @override
  String get systemProxy => 'System proxy';

  @override
  String get sectionRouting => 'Routing';

  @override
  String get routingDirect => 'Direct connection for local sites';

  @override
  String get routingDirectHint =>
      'Sites and IPs of the chosen country skip the VPN: they open faster and save quota.';

  @override
  String get region => 'Country';

  @override
  String get regionIr => 'Iran';

  @override
  String get regionCn => 'China';

  @override
  String get regionRu => 'Russia';

  @override
  String get regionAf => 'Afghanistan';

  @override
  String get regionTr => 'Turkey';

  @override
  String get regionId => 'Indonesia';

  @override
  String get regionBr => 'Brazil';

  @override
  String get regionNone => 'None';

  @override
  String get saved => 'Saved';

  @override
  String get dataFolder => 'Data folder';

  @override
  String get openFolder => 'Open folder';

  @override
  String get unofficialNote =>
      'Unofficial NyxonFX client, based on Arman VPN. Not affiliated with Mozilla.';

  @override
  String get closeTitle => 'Close the window?';

  @override
  String get closeBody =>
      'In the tray, the VPN stays connected. Quitting turns it off.';

  @override
  String get rememberChoice => 'Remember my choice';

  @override
  String get minimizeToTray => 'Minimize to tray';

  @override
  String get quit => 'Quit';

  @override
  String get trayOpen => 'Open';

  @override
  String get trayQuit => 'Quit';

  @override
  String get trayProxyOnly => 'Proxy service only';

  @override
  String get traySetSystemProxy => 'Set system proxy';

  @override
  String errPortInUse(String port) {
    return 'Port $port is used by another program, so the app cannot reach its core.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'Port $port is used by another program, so the proxy cannot start.';
  }

  @override
  String get changePort => 'Change port';

  @override
  String get portDialogTitle => 'Choose a port';

  @override
  String portDialogBody(String port) {
    return 'Port $port is taken. A free port is suggested below; you can type another one.';
  }

  @override
  String get portChangeBody =>
      'Apps connect to this port. Choose one from 1024 to 65535.';

  @override
  String get portLabel => 'Port';

  @override
  String get portInvalid => 'Enter a port from 1024 to 65535';

  @override
  String get portBusy => 'This port is in use too';

  @override
  String get portInUse => 'Another program uses this port';

  @override
  String get save => 'Save';

  @override
  String get proxyPort => 'Proxy port';

  @override
  String get appPort => 'App port';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get welcomeBody =>
      'Choose your language and your country. Sites of your country open directly, without the VPN, which is faster and saves quota.';

  @override
  String get start => 'Start';

  @override
  String routingSuggestTitle(String country) {
    return 'Route $country directly?';
  }

  @override
  String routingSuggestBody(String country) {
    return 'Sites and IPs of $country would open directly, without the VPN. You can change this in Routing.';
  }

  @override
  String get yes => 'Yes';

  @override
  String get notNow => 'Not now';

  @override
  String get navServers => 'Servers';

  @override
  String get navLogs => 'Logs';

  @override
  String get realDelay => 'Real delay';

  @override
  String noticePort(String port) {
    return 'Mozilla\'s proxy does not connect to port $port. Only ports 80, 443, 8080 and 8443 go through the VPN.';
  }

  @override
  String get noticeCommand =>
      'This type of connection isn\'t supported by the VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count times, last $time';
  }

  @override
  String get dismiss => 'Dismiss';

  @override
  String get modeRecommended => 'Recommended';

  @override
  String get modeFastest => 'Fastest';

  @override
  String get modeRecommendedHint => 'Mozilla picks the location for you.';

  @override
  String get modeFastestHint =>
      'The location with the lowest delay at each connection.';

  @override
  String get testDelay => 'Test real delay';

  @override
  String get testingDelay => 'Testing… this can take a minute';

  @override
  String get search => 'Search';

  @override
  String get noAnswer => 'No answer';

  @override
  String get noLocationAnswered =>
      'No server answered; the servers are filtered on this internet. Turn on WARP in Settings so the app can test through it.';

  @override
  String get noLocationAnsweredWarp =>
      'No server answered, not even through WARP. Try another internet.';

  @override
  String get noLocationAnsweredPlain =>
      'No server answered. Try another internet.';

  @override
  String get noLocationAnsweredWarpLater =>
      'No server answered. WARP is still finding a way; test again in a moment.';

  @override
  String get dataUsage => 'Data usage';

  @override
  String get usageToday => 'Today';

  @override
  String get usageYesterday => 'Yesterday';

  @override
  String get usageNone => 'Nothing used yet.';

  @override
  String get usageDown => 'Download';

  @override
  String get usageUp => 'Upload';

  @override
  String get usageVpn => 'VPN traffic';

  @override
  String get usageDirect => 'Direct traffic';

  @override
  String get usageReset => 'Reset data usage';

  @override
  String get usageResetTitle => 'Reset data usage';

  @override
  String get usageResetBody =>
      'All data usage history will be deleted. This cannot be undone.';

  @override
  String get usageResetConfirm => 'Reset';

  @override
  String get usageTotal => 'Total';

  @override
  String get usageAll => 'All';

  @override
  String get usageWeek => 'Last 7 days';

  @override
  String get usageMonth => 'Last 30 days';

  @override
  String usagePage(int page, int pages) {
    return 'Page $page of $pages';
  }

  @override
  String get usageNewer => 'Newer days';

  @override
  String get usageOlder => 'Older days';

  @override
  String delayProgress(int done, int total) {
    return '$done of $total tested';
  }

  @override
  String get stopDelayTest => 'Stop';

  @override
  String testedAgo(String ago) {
    return 'Tested $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered of $total answered';
  }

  @override
  String get noServers =>
      'No servers yet. They appear once the core reaches Mozilla.';

  @override
  String get levelAll => 'All';

  @override
  String get filter => 'Filter';

  @override
  String get follow => 'Auto-scroll';

  @override
  String get clear => 'Clear';

  @override
  String get copyAll => 'Copy';

  @override
  String get logsCopied => 'Logs copied';

  @override
  String get noLogs => 'No log lines yet.';

  @override
  String get sectionAccounts => 'Account switching';

  @override
  String get switchThreshold => 'Switch account at';

  @override
  String get switchThresholdHint =>
      'The next account takes over when this share of the quota is used.';

  @override
  String get signInMethod => 'Sign-in method';

  @override
  String get signInMethodBrowser => 'Sign in with the browser';

  @override
  String get signInMethodApi => 'Sign in directly';

  @override
  String get browserSignInBroken => 'The sign-in page could not be opened.';

  @override
  String get browserSignInBlocked =>
      'Mozilla did not complete the final step of adding the account (HTTP 406).';

  @override
  String get browserSignInFallback => 'Sign in with email and password';

  @override
  String get backupExport => 'Save a backup';

  @override
  String get backupImport => 'Import a backup';

  @override
  String backupSaved(String name) {
    return 'Saved: $name';
  }

  @override
  String get backupImportTitle => 'Add these accounts?';

  @override
  String get backupAccountExists => 'Already added; it signs in from the file';

  @override
  String get backupImportAction => 'Add';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts added',
      one: '1 account added',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS servers';

  @override
  String get dnsSystem => 'System';

  @override
  String get dnsAuto => 'Auto (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Custom';

  @override
  String get dnsCustomHint =>
      'One per line: https://…/dns-query, tls://…, or an IP address.';

  @override
  String get dnsFallback => 'Fall back to the system DNS';

  @override
  String get testDns => 'Test DNS';

  @override
  String get transport => 'Protocol';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP version';

  @override
  String get ipVersionAuto => 'Auto (IPv4, then IPv6)';

  @override
  String get ipVersionDual => 'Both at once (dual-stack)';

  @override
  String get ipVersionV6First => 'IPv6 first, then IPv4';

  @override
  String get ipVersionV4 => 'IPv4 only';

  @override
  String get ipVersionV6 => 'IPv6 only';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'The VPN interface\'s packet size, 1280 to 9000. Empty: automatic.';

  @override
  String get tunMtuInvalid => 'A number from 1280 to 9000, or empty';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Direct';

  @override
  String get directRulesHint =>
      'Sites and addresses in this list open without the VPN, straight through your own internet.';

  @override
  String get restoreRegionRules => 'Restore the region\'s rules';

  @override
  String get blockRules => 'Block';

  @override
  String get blockRulesHint =>
      'Sites and addresses in this list are blocked: ads, for example, or sites you never want to open.';

  @override
  String get proxyRules => 'Always through the proxy';

  @override
  String get proxyRulesHint =>
      'Sites and addresses in this list always go through the proxy, even when the Direct or Block list names them too.';

  @override
  String get rulesTitle => 'Rules';

  @override
  String get ruleSyntaxTitle => 'How to write a rule';

  @override
  String get resolveDomains => 'Look up names for IP rules';

  @override
  String get routingLists => 'Geo files';

  @override
  String routingMissingTags(String rules) {
    return 'Left out because the lists have no such tag: $rules. Another list source may have it.';
  }

  @override
  String get listSourceNoIranTitle => 'These lists are incomplete for Iran';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source has no list of Iran\'s sites, so they go through the VPN. For Iran, $better is better.';
  }

  @override
  String get listSourceNoIranConfirm => 'Use anyway';

  @override
  String get listSource => 'List source';

  @override
  String get listSourceCustom => 'Set by hand';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Updated $ago';
  }

  @override
  String get updateLists => 'Update the geo files';

  @override
  String get listsUpdated => 'The geo files were updated.';

  @override
  String get testDestination => 'Test a destination';

  @override
  String get destinationHint => 'A name, an address, or a URL';

  @override
  String get check => 'Check';

  @override
  String get routeDirect => 'Goes directly';

  @override
  String get routeProxy => 'Goes through the VPN';

  @override
  String get routeBlock => 'Blocked';

  @override
  String ruleMatched(String rule) {
    return 'Rule: $rule';
  }

  @override
  String get portRefusedNote =>
      'Mozilla\'s proxy does not connect to this port.';

  @override
  String get sectionAdvanced => 'Advanced';

  @override
  String get tlsFragment => 'TLS fragmentation';

  @override
  String get tlsFragmentAuto => 'Automatic';

  @override
  String get tlsFragmentAutoHint =>
      'Tries other methods if the normal connection fails.';

  @override
  String get tlsFragmentOff => 'Off';

  @override
  String get tlsFragmentFirstByte => 'First byte';

  @override
  String get tlsFragmentSni => 'Server name (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Splits the TLS header at the first byte (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Splits the server name (SNI) across TCP packets';

  @override
  String get tlsFragmentRecord => 'TLS record';

  @override
  String get tlsFragmentRecordHint =>
      'Splits the server name (SNI) across two TLS records';

  @override
  String get tlsFragmentOffHint => 'Normal TLS connection';

  @override
  String get sectionBypass => 'If Mozilla is blocked';

  @override
  String get sharedRelay => 'Shared relay';

  @override
  String get sharedRelayHint =>
      'Use the app\'s shared relays if Mozilla blocks your region. An enabled personal relay takes priority.';

  @override
  String get personalRelay => 'Personal relay';

  @override
  String get apiRelay => 'Relay server';

  @override
  String get apiRelayUse => 'Use the relay server';

  @override
  String get apiRelayHint =>
      'Your own Cloudflare Worker, or relay.php on your own host.\nUsed only when Mozilla doesn\'t answer directly: the sign-in, accounts, and server list go through it, not the VPN traffic.';

  @override
  String get upstreamProxy => 'Upstream proxy';

  @override
  String get upstreamProxyOn => 'Upstream proxy is on';

  @override
  String get upstreamProxyAddress => 'Proxy address';

  @override
  String get upstreamProxyPort => 'Port';

  @override
  String get upstreamProxyHint =>
      'The connection to Mozilla goes through this proxy, for networks that block or slow Mozilla.\nIf the proxy runs on this device, leave it out of the VPN.';

  @override
  String get upstreamProxyInvalid =>
      'Enter the proxy\'s address, such as 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'Enter a port from 1 to 65535.';

  @override
  String get upstreamProxyOwn =>
      'That\'s this app\'s own proxy. Enter another one.';

  @override
  String get apiRelayInvalid => 'Must be an https:// address.';

  @override
  String get listenAddress => 'Listen on';

  @override
  String get listenLocal => '127.0.0.1 · this device only';

  @override
  String get listenAll => '0.0.0.0 · all networks (LAN)';

  @override
  String get proxyUsername => 'Proxy username';

  @override
  String get proxyPassword => 'Proxy password';

  @override
  String get proxyLoginHint =>
      'Apps must sign in with these. Leave both empty for no login.';

  @override
  String get loginBothOrNone => 'Fill in both, or leave both empty.';

  @override
  String get proxyLogin => 'Proxy login';

  @override
  String get idleSleep => 'Sleep when idle after';

  @override
  String get sleepNever => 'Never';

  @override
  String sleepMinutes(int count) {
    return '$count minutes';
  }

  @override
  String get sleepHour => '1 hour';

  @override
  String get showPublicIp => 'Show the public IP';

  @override
  String get speedInNotification => 'Show speed in the notification';

  @override
  String get showAppModeSwitch => 'Quick VPN mode switch';

  @override
  String get liveTraffic => 'Current speed';

  @override
  String get totalTraffic => 'Total traffic';

  @override
  String get verboseLogs => 'Detailed logs';

  @override
  String get webDashboard => 'Web dashboard';

  @override
  String get webDashboardOpen => 'Open';

  @override
  String get webDashboardHint => 'Advanced settings and more tools';

  @override
  String numberInvalid(int min, int max) {
    return 'Enter a number from $min to $max';
  }

  @override
  String get notifySwitchedTitle => 'Switched account';

  @override
  String notifySwitchedBody(String name) {
    return 'Now using $name.';
  }

  @override
  String get notifySignInTitle => 'Sign-in needed';

  @override
  String get notifySignInBody =>
      'An account must be signed in again on the Accounts page.';

  @override
  String get navAbout => 'About';

  @override
  String get appVersionLabel => 'App version';

  @override
  String get coreVersionLabel => 'Core version';

  @override
  String get checkUpdates => 'Check for updates';

  @override
  String get checkingUpdates => 'Checking…';

  @override
  String get upToDate => 'You have the latest version.';

  @override
  String updateAvailable(String version) {
    return 'Version $version is available.';
  }

  @override
  String updateRequired(String version) {
    return 'Please update to version $version. This update is required.';
  }

  @override
  String get download => 'Download';

  @override
  String updateCheckFailed(String error) {
    return 'Could not check for updates: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'Could not reach GitHub. Check your internet connection and try again.';

  @override
  String get updateNow => 'Update';

  @override
  String updateDownloading(String version) {
    return 'Downloading version $version…';
  }

  @override
  String updateReady(String version) {
    return 'Version $version is ready to install.';
  }

  @override
  String updateInstalling(String version) {
    return 'Installing version $version. The app will close and open again.';
  }

  @override
  String updateFailed(String version) {
    return 'Couldn\'t update to version $version.';
  }

  @override
  String updateDone(String version) {
    return 'Updated to version $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'The update to version $version didn\'t finish, so the app went back to the previous version.';
  }

  @override
  String updateDenied(String version) {
    return 'The system didn\'t let the app replace its files, so version $version wasn\'t installed. Download it and install it by hand.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS didn\'t let the app update itself to version $version. Allow Arman VPN in System Settings › Privacy & Security › App Management, or download the new version.';
  }

  @override
  String get repoNotSet => 'The GitHub repository is not set yet.';

  @override
  String get sourceCode => 'Source code';

  @override
  String get tapToConnect => 'Click to connect';

  @override
  String get tapToDisconnect => 'Click to disconnect';

  @override
  String get startOnBoot => 'Start on boot';

  @override
  String get connectOnStartup => 'Connect on startup';

  @override
  String get autostartShowsWindow => 'Show the app\'s window';

  @override
  String get proxyServiceActive => 'Proxy service active';

  @override
  String get navHome => 'Home';

  @override
  String get groupApp => 'App';

  @override
  String get groupNetwork => 'Network';

  @override
  String get stateOff => 'Disconnected';

  @override
  String get tapToConnectPhone => 'Tap to connect';

  @override
  String get tapToDisconnectPhone => 'Tap to disconnect';

  @override
  String get tapToConnectTv => 'Press OK to connect';

  @override
  String get tapToDisconnectTv => 'Press OK to disconnect';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Recommended location';

  @override
  String dataLeftOf(String limit) {
    return 'of $limit';
  }

  @override
  String get homeLocation => 'Location';

  @override
  String get connectedTo => 'Connected to';

  @override
  String get vpnNotAllowed =>
      'The VPN needs your permission. Tap the button again and allow it.';

  @override
  String get dataUsedTitle => 'Data used';

  @override
  String get monthlyData => 'Data';

  @override
  String get bypassApps => 'Per-app proxy';

  @override
  String get appClipboardImport => 'Import from Clipboard';

  @override
  String get appClipboardExport => 'Export to Clipboard';

  @override
  String get appClipboardUnavailable => 'Couldn\'t access the clipboard.';

  @override
  String get appClipboardNoMatches =>
      'No installed apps match the package names in the clipboard.';

  @override
  String get appClipboardMerge => 'Merge';

  @override
  String get appClipboardReplace => 'Replace';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Found $count installed apps.',
      one: 'Found 1 installed app.',
    );
    return '$_temp0 Add the matches to the current selection or replace it?';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count apps.',
      one: 'Imported 1 app.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copied $count package names.',
      one: 'Copied 1 package name.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'Couldn\'t connect. Check your internet.';

  @override
  String get failUnreachable =>
      'Couldn\'t reach Mozilla\'s servers. Try another internet connection.';

  @override
  String get failUpstreamProxy =>
      'Couldn\'t reach Mozilla through your upstream proxy. Check that it\'s running.';

  @override
  String get failInsideVpn =>
      'This internet already goes through a VPN. Turn it off.';

  @override
  String get failRefused =>
      'Mozilla\'s server refused the connection. Try again in a few minutes.';

  @override
  String get failLocationRefused =>
      'This country isn\'t open to your account. Choose another country.';

  @override
  String get useRecommendedLocation => 'Use the recommended location';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'You chose $chosen, but your IP is in $exit.';
  }

  @override
  String get failSignIn =>
      'This account\'s sign-in has expired. Sign in again on the Accounts page.';

  @override
  String get failQuota => 'This month\'s data is used up. Add another account.';

  @override
  String get failNotEntitled =>
      'Mozilla doesn\'t let this account use the VPN. Add another account.';

  @override
  String get failRegion =>
      'Mozilla doesn\'t offer its service in your country.';

  @override
  String get failServer =>
      'Mozilla\'s service has a temporary problem. The app tries again by itself.';

  @override
  String get failNoAccount => 'No account is ready. Open the Accounts page.';

  @override
  String get failTestSite =>
      'Connected to the server, but sites don\'t open. Try another country.';

  @override
  String get failOther => 'Couldn\'t connect. Try again.';

  @override
  String get failNoInternet => 'No internet. Check Wi-Fi or mobile data.';

  @override
  String get waitingForNetwork => 'Waiting for an internet connection…';

  @override
  String proxyStartFailed(String port) {
    return 'The proxy couldn\'t start on port $port. Choose another port.';
  }

  @override
  String get connectionSettings => 'Connection settings';

  @override
  String get appModeExclude => 'Bypass selected apps';

  @override
  String get appModeInclude => 'Proxy selected apps';

  @override
  String get appModeExcludeHint =>
      'Selected apps connect directly, not through the VPN: for example banking apps that refuse foreign addresses.';

  @override
  String get appModeIncludeHint =>
      'Only the selected apps go through the VPN; the others connect directly.';

  @override
  String get modeAllApps => 'All apps';

  @override
  String get modeAllAppsHint => 'All apps go through the VPN';

  @override
  String get modeSelectedApps => 'Selected apps';

  @override
  String get modeSelectedAppsHint => 'Only the selected apps';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps through the VPN',
      one: '1 app through the VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps connect directly',
      one: '1 app connects directly',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn =>
      'All of the phone\'s traffic goes through the VPN.';

  @override
  String fromRegionList(String region) {
    return 'Suggested: on the $region list';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Connection mode';

  @override
  String get modeProxyHint =>
      'Only apps set up to use the proxy go through it.';

  @override
  String get modeSystemProxyHint =>
      'Windows and most apps go through the proxy.';

  @override
  String get modeSystemProxyHintOther =>
      'Browsers and most apps go through the proxy.';

  @override
  String get suggestedApps => 'Suggested apps';

  @override
  String get showSystemApps => 'Show system apps';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suggested apps selected',
      one: '1 suggested app selected',
      zero: 'The suggested apps are already selected',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Automatic';

  @override
  String get locationsSection => 'Locations';

  @override
  String get dnsSummaryOk => 'Encrypted DNS works';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count names did not resolve',
      one: '1 name did not resolve',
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
          'Your network\'s DNS answered $count names with a filtering address. This app does not use it for them.',
      one: 'Your network\'s DNS answered 1 name with a filtering address. This app does not use it for them.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Answer:';

  @override
  String get dnsNetworkAnswer => 'Network DNS:';

  @override
  String get dnsFiltered => 'filtered';

  @override
  String get rulesSyntaxTitle => 'One rule per line';

  @override
  String get ruleDomain => 'The site and its subdomains';

  @override
  String get ruleFull => 'Exactly this name';

  @override
  String get ruleKeyword => 'Names that contain the word';

  @override
  String get ruleGeosite => 'Sites of a tag in the geo files';

  @override
  String get ruleGeoip => 'Addresses of a country in the geo files';

  @override
  String get ruleIp => 'An address or a network';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Proxy only';

  @override
  String get noNetwork =>
      'No internet connection. Turn on Wi-Fi or mobile data.';

  @override
  String get blockAds => 'Block ads';

  @override
  String systemProxyTakenBy(String address) {
    return 'Another program set the system proxy to $address, so traffic doesn\'t go through the VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'Another program turned the system proxy off, so traffic doesn\'t go through the VPN.';

  @override
  String get setSystemProxyAgain => 'Set it again';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'All $os traffic goes through the VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'Waiting for permission to install the TUN service…';

  @override
  String get tunInstallCancelled =>
      'TUN mode needs administrator permission once. It wasn\'t given, so the mode didn\'t change.';

  @override
  String tunInstallFailed(String error) {
    return 'Couldn\'t install the TUN service: $error';
  }

  @override
  String get tunStarting => 'Starting TUN mode…';

  @override
  String get tunFailed => 'TUN mode couldn\'t start. Trying again…';

  @override
  String get tunLost => 'TUN mode stopped unexpectedly. Trying again…';

  @override
  String get tunNotRunning => 'The TUN service isn\'t running. Trying again…';

  @override
  String get tunMissing => 'The TUN service isn\'t installed.';

  @override
  String get tunOutdated =>
      'The TUN service is older than this app. Install it again to use TUN mode.';

  @override
  String get tunAppOutdated =>
      'The TUN service is newer than this app. Update the app to use TUN mode.';

  @override
  String get tunBusy => 'Another copy of Arman VPN is using TUN mode.';

  @override
  String get tunNoDriver =>
      'The system\'s TUN driver isn\'t available. Restart the computer and try again.';

  @override
  String get tunInstall => 'Install';

  @override
  String get tunInstallAgain => 'Install again';

  @override
  String get trayTunMode => 'TUN mode (all apps)';

  @override
  String get removeTunService => 'Remove the TUN service';

  @override
  String get removeTunServiceHint =>
      'Removes the system service that TUN mode uses. Choosing TUN again installs it again.';

  @override
  String get tunServiceRemoved => 'The TUN service was removed.';

  @override
  String get tunInstallPrompt =>
      'Arman VPN wants to install the service for TUN mode.';

  @override
  String get tunRemovePrompt =>
      'Arman VPN wants to remove the service for TUN mode.';

  @override
  String tunRemoveFailed(String error) {
    return 'Couldn\'t remove the TUN service: $error';
  }

  @override
  String get sectionTun => 'TUN settings';

  @override
  String get tunPrograms => 'Programs that bypass the VPN';

  @override
  String get tunProgramsHint =>
      'They connect directly, not through Mozilla. Only for programs that work without a VPN.';

  @override
  String get tunProgramsEmpty => 'No programs yet.';

  @override
  String get addProgram => 'Add program';

  @override
  String get programFiles => 'Programs';

  @override
  String get tunProgramAll => 'All traffic direct';

  @override
  String get tunProgramAllHint => 'The whole program connects directly.';

  @override
  String get tunProgramUdp => 'Only UDP direct';

  @override
  String get tunProgramUdpHint =>
      'Only its UDP connects directly; the rest goes through the VPN.';

  @override
  String get udpNoticeSetting => 'Notice when UDP is blocked';

  @override
  String udpNoticeBody(String program) {
    return '$program\'s UDP traffic can\'t go through the VPN.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'The upstream proxy $address is on this computer, but its program was not found. Add it to “Programs that bypass the VPN” (Settings, TUN), or its connections loop back into the VPN.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'The upstream proxy $address is on this computer, and in TUN mode its connections loop back into the VPN. Use the system proxy mode, or a proxy on another device.';
  }

  @override
  String get dontShowAgain => 'Don\'t show again';

  @override
  String get addRunningProgram => 'From running programs';

  @override
  String get addProgramFile => 'Choose a file…';

  @override
  String get addProgramName => 'Type a name…';

  @override
  String get programNameHint =>
      'A program\'s file name, such as steam.exe; * stands for any text (steam* is every Steam program).';

  @override
  String get runningProgramsEmpty => 'No other programs are running.';

  @override
  String get tabLog => 'Log';

  @override
  String get tabConnections => 'Connections';

  @override
  String get connectionsEmpty => 'No connections yet.';

  @override
  String connectionsOpen(int count) {
    return '$count open';
  }

  @override
  String get connTime => 'Time';

  @override
  String get connRoute => 'Rule';

  @override
  String get connDestination => 'Destination';

  @override
  String get connInbound => 'Inbound';

  @override
  String get connProtocol => 'Protocol';

  @override
  String get connColumns => 'Columns';

  @override
  String get connTraffic => 'Traffic';

  @override
  String get connDuration => 'Duration';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Direct';

  @override
  String get connRouteBlocked => 'Blocked';

  @override
  String get connRoutePort => 'Port refused';

  @override
  String get connRouteFailed => 'Failed';

  @override
  String get testRelay => 'Test relay health';

  @override
  String get relayTestTitle => 'Relay health test';

  @override
  String get relayTestHint =>
      'Checks only the relay. No Mozilla request or account information is sent.';

  @override
  String get relayTestPassed => 'Relay is ready';

  @override
  String get relayTestFailed => 'Relay health could not be confirmed';

  @override
  String get relayTestCopy => 'Copy report';

  @override
  String get relayTestInterrupted =>
      'The test ended before a complete result was received.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'When your network blocks Mozilla, the connection goes through Cloudflare\'s WARP.';

  @override
  String get warpUnavailable => 'WARP is not included in this build.';

  @override
  String get warpServer => 'WARP server';

  @override
  String get warpSitesSee => 'Sites see';

  @override
  String get warpLog => 'WARP log';

  @override
  String get warpHelped => 'Connected through WARP';

  @override
  String get warpNetwork => 'Your network';

  @override
  String get warpTest => 'Test WARP';

  @override
  String get warpTesting => 'Testing…';

  @override
  String get warpTestFailed => 'Did not work';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'WARP\'s own exit';

  @override
  String get warpLogCopy => 'Copy the log';

  @override
  String get warpLogClear => 'Clear the log';

  @override
  String get warpPath => 'Connection path';

  @override
  String get warpOnlyWarnTitle => 'Use WARP only?';

  @override
  String get warpOnlyWarn =>
      'Mozilla won\'t be used, and all connections will go through WARP. Are you sure?';

  @override
  String get warpOnlyConfirm => 'Turn on';

  @override
  String get warpAdvanced => 'WARP settings';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'Enter a domain such as chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      'Enter an IP and port such as 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Suggested names';

  @override
  String get warpSniInUse => 'in use now';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'A number from 576 to 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'HTTP/3 only';

  @override
  String get warpServices => 'Apps through WARP';

  @override
  String get warpServicesHint =>
      'Whatever you choose or add here goes through WARP instead of Mozilla. When WARP is not connected, it goes through Mozilla.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Other sites';

  @override
  String get warpRulesHint => 'Domains or IPs, one per line';

  @override
  String get warpOtherPorts => 'Ports Mozilla does not support';

  @override
  String get warpOtherPortsHint =>
      'TCP and UDP traffic on these ports goes through WARP.';

  @override
  String get failWarp => 'WARP is finding a way through. Please wait.';

  @override
  String get upstreamProxyTest => 'Test';

  @override
  String get upstreamProxyWorks => 'The proxy works';

  @override
  String get upstreamProxyNoAnswer =>
      'Nothing came back through this proxy. Check the address, the port, and the login.';

  @override
  String get warpMode => 'WARP mode';

  @override
  String get warpModeAuto => 'Automatic';

  @override
  String get warpModeAutoHint =>
      'Connects to Mozilla directly first, and through WARP if that fails.';

  @override
  String get warpModeAlways => 'Always through WARP';

  @override
  String get warpModeAlwaysHint =>
      'The connection to Mozilla always goes through WARP.';

  @override
  String get warpModeOnly => 'WARP only';

  @override
  String get warpModeOnlyHint =>
      'Mozilla is skipped and everything goes through WARP.';

  @override
  String get warpModeOff => 'Off';

  @override
  String get warpModeOffHint => 'WARP isn\'t used.';

  @override
  String get failWarpGaveUp => 'WARP couldn\'t connect. Try again.';

  @override
  String get resetSettings => 'Reset settings';

  @override
  String get resetSettingsText =>
      'Are you sure you want to go back to the default settings?';

  @override
  String get reset => 'Reset';

  @override
  String get resetSettingsDone => 'Settings reset';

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
