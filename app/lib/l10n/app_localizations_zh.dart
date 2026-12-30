// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => '概览';

  @override
  String get navAccounts => '账户';

  @override
  String get navSettings => '设置';

  @override
  String get stateConnected => '已连接';

  @override
  String get stateConnecting => '正在连接…';

  @override
  String get stateWaiting => '等待中';

  @override
  String get waitingForAccount => '在“账户”页添加 Firefox 账户后即可连接。';

  @override
  String get waitingForEnabledAccount => '所有账户都已关闭。请在“账户”页启用一个。';

  @override
  String get stateError => '错误';

  @override
  String get stateUnknown => '未知';

  @override
  String get restartProxy => '重启代理';

  @override
  String copied(String value) {
    return '已复制 $value';
  }

  @override
  String get activeAccount => '当前账户';

  @override
  String get noActiveAccount => '暂无使用中的账户';

  @override
  String get quotaNotRead => '尚未获取流量信息';

  @override
  String get unlimited => '不限量';

  @override
  String usedOf(String used, String limit) {
    return '已用 $used / $limit';
  }

  @override
  String resets(String date) {
    return '$date 重置';
  }

  @override
  String switchAt(int percent) {
    return '流量用到 $percent% 时切换账户';
  }

  @override
  String get publicIp => '公网 IP';

  @override
  String get testConnection => '测试连接';

  @override
  String get testing => '正在测试…';

  @override
  String get testFailed => '失败';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => '刚刚';

  @override
  String minutesAgo(int n) {
    return '$n 分钟前';
  }

  @override
  String hoursAgo(int n) {
    return '$n 小时前';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return '$time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d 天 $h 小时';
  }

  @override
  String durationHours(int h, int m) {
    return '$h 小时 $m 分';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m 分 $s 秒';
  }

  @override
  String durationSeconds(int s) {
    return '$s 秒';
  }

  @override
  String accountsGuide(String size) {
    return '每个 Firefox 账户每月有 $size 流量。你可以添加多个账户：一个用完后，应用会自动切换到下一个。';
  }

  @override
  String get accountsGuideUnlimited => 'Firefox 账户目前流量不限量。';

  @override
  String accountsOrderNote(int percent) {
    return '按此列表顺序使用：每个账户用到 $percent%，最后一个用到流量耗尽。';
  }

  @override
  String get addAccount => '添加账户';

  @override
  String lowQuotaNotice(String size) {
    return '此账户的流量快用完了。再添加一个账户，可再获得 $size。';
  }

  @override
  String get noAccounts => '还没有账户';

  @override
  String get noAccountsHint => '添加 Firefox 账户即可连接。';

  @override
  String get delayTestFailed => '无法测量服务器延迟。请检查网络。';

  @override
  String get delayFromLastTest => '来自上次测试';

  @override
  String get createAccountTitle => '还没有 Firefox 账户？';

  @override
  String get createAccountHint =>
      '可在 accounts.firefox.com 免费注册，然后回到这里点击“添加账户”。';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get statusActive => '使用中';

  @override
  String get statusReady => '可用';

  @override
  String get statusNeedsSignIn => '需要登录';

  @override
  String get statusRefused => '被拒绝';

  @override
  String get statusReserved => '备用';

  @override
  String get statusUnavailable => '不可用';

  @override
  String statusUnavailableUntil(String date) {
    return '$date 前不可用';
  }

  @override
  String get statusDisabled => '已停用';

  @override
  String get statusEnabled => '已启用';

  @override
  String get useNow => '立即使用';

  @override
  String get signInAgain => '重新登录';

  @override
  String reasonQuotaThreshold(int percent) {
    return '此账户已用掉 $percent% 的流量，已切换到下一个账户。';
  }

  @override
  String get reasonQuotaExhausted => '本月流量已用完；每月重置后会再次使用。';

  @override
  String get reasonSignInRequired => '请重新登录以使用此账户。';

  @override
  String get reasonSignInConfirm => 'Mozilla 要求确认登录：请点“重新登录”（只需验证码）。';

  @override
  String reasonSignInFailed(String detail) {
    return '自动登录失败（$detail）。请重新登录。';
  }

  @override
  String reasonSignInWait(String time) {
    return '上次自动登录后不久就失效了；下次尝试时间为 $time。';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return '自动登录未能完成（$detail）；将在 $time 重试。';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla 拒绝了此账户。请重新登录该账户；如果仍被拒绝，说明 Mozilla 不为此账户提供 VPN（通常是临时邮箱注册的账户），请添加其他账户。';

  @override
  String get more => '更多';

  @override
  String get refreshQuota => '刷新流量';

  @override
  String get remove => '删除';

  @override
  String get removeTitle => '删除账户？';

  @override
  String removeBody(String name) {
    return '$name 及其保存的登录信息将从这台电脑上删除。之后可以重新添加。';
  }

  @override
  String get unlimitedQuota => '不限流量';

  @override
  String get signInTitle => '登录';

  @override
  String get signInIntro => '使用 Firefox 账户登录。';

  @override
  String get email => '邮箱';

  @override
  String get emailInvalid => '请输入账户邮箱';

  @override
  String get password => '密码';

  @override
  String get passwordEmpty => '请输入密码';

  @override
  String get show => '显示';

  @override
  String get hide => '隐藏';

  @override
  String get signIn => '登录';

  @override
  String get continueLabel => '继续';

  @override
  String get done => '完成';

  @override
  String get close => '关闭';

  @override
  String get noBrowserTitle => '此设备没有浏览器';

  @override
  String get noBrowserText => '请在手机或电脑上打开此地址：';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '重试';

  @override
  String get signingIn => '正在登录…';

  @override
  String get accountReady => '账户已就绪';

  @override
  String get accountReadyHint => '已添加到账户列表末尾。';

  @override
  String get captchaLabel => '图片中的字符';

  @override
  String get codeLabel => '验证码';

  @override
  String get captchaBroken => '无法显示验证码图片。';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla 已向 $email 发送验证码，请在此输入。';
  }

  @override
  String get stepTotp => '请输入身份验证器应用中的验证码。';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla 检测到此次登录异常，已向 $email 发送解锁码，请在此输入。';
  }

  @override
  String get stepCaptcha => '请输入图片中的字符。';

  @override
  String stepEmailLink(String email) {
    return '请打开 Mozilla 发送到 $email 的确认链接，确认后将自动继续。';
  }

  @override
  String get signInFailed => '未能添加账户。';

  @override
  String get signInCancelled => '登录已取消。';

  @override
  String get signInNoAccount => '此邮箱没有 Firefox 账户。';

  @override
  String get signInNoAccountHint =>
      '请检查邮箱地址，或用它在 Mozilla 网站免费创建一个 Firefox 账户，在邮箱中确认后再在此添加。';

  @override
  String get createAccountButton => '创建 Firefox 账户';

  @override
  String get signInWrongPassword => '密码错误。';

  @override
  String get signInNoPassword =>
      '此账户没有密码：它是通过 Google 或 Apple 登录创建的。请先设置密码，然后在此用该密码登录。';

  @override
  String get setPasswordButton => '设置密码';

  @override
  String get signInTooManyAttempts => '尝试次数过多。请稍候再试。';

  @override
  String get signInUnblockRejected => '解锁码未被接受。请使用 Mozilla 最新邮件中的验证码。';

  @override
  String get signInWrongCode =>
      '验证码错误或已过期。请使用 Mozilla 最新邮件中的验证码；发送新验证码后，旧的即失效。';

  @override
  String get signInWrongTotp => '验证码错误。请输入身份验证器应用当前显示的验证码。';

  @override
  String get signInTooManyCodes => '错误的验证码过多。请重新开始登录。';

  @override
  String get signInTimedOut => '登录耗时过长。请重新开始。';

  @override
  String get signInNetwork => '无法连接 Mozilla。请检查网络后重试。';

  @override
  String get signInDns => 'DNS 没有响应。请在设置中打开系统 DNS，或重置设置。';

  @override
  String get coreConnecting => '正在连接核心…';

  @override
  String get coreLost => '与核心的连接已断开，正在重试…';

  @override
  String get cantReachCore => '无法连接到核心';

  @override
  String get startingCore => '正在启动核心…';

  @override
  String get retry => '重试';

  @override
  String errNoCore(String path) {
    return '在应用旁边找不到核心程序（$path）。';
  }

  @override
  String errCoreExited(String detail) {
    return '核心已停止：$detail';
  }

  @override
  String get errNotAnswering => '核心没有响应。';

  @override
  String get errRefused => '核心拒绝了本应用的连接，它可能属于另一个正在运行的副本。';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsNoMatch => '没有匹配结果';

  @override
  String get sectionGeneral => '常规';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get theme => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get closeBehavior => '关闭窗口时';

  @override
  String get closeAsk => '每次询问';

  @override
  String get closeTray => '最小化到托盘';

  @override
  String get closeQuit => '退出应用';

  @override
  String get sectionConnection => '连接';

  @override
  String get localProxy => '本地代理';

  @override
  String get systemProxy => '系统代理';

  @override
  String get sectionRouting => '分流';

  @override
  String get routingDirect => '本地网站直连';

  @override
  String get routingDirectHint => '所选国家的网站和 IP 不走 VPN，打开更快，也节省流量。';

  @override
  String get region => '国家';

  @override
  String get regionIr => '伊朗';

  @override
  String get regionCn => '中国';

  @override
  String get regionRu => '俄罗斯';

  @override
  String get regionAf => '阿富汗';

  @override
  String get regionTr => '土耳其';

  @override
  String get regionId => '印度尼西亚';

  @override
  String get regionBr => '巴西';

  @override
  String get regionNone => '无';

  @override
  String get saved => '已保存';

  @override
  String get dataFolder => '数据文件夹';

  @override
  String get openFolder => '打开文件夹';

  @override
  String get unofficialNote => '非官方客户端，与 Mozilla 无关。';

  @override
  String get closeTitle => '关闭窗口？';

  @override
  String get closeBody => '最小化到托盘后 VPN 保持连接；退出则会断开。';

  @override
  String get rememberChoice => '记住我的选择';

  @override
  String get minimizeToTray => '最小化到托盘';

  @override
  String get quit => '退出';

  @override
  String get trayOpen => '打开';

  @override
  String get trayQuit => '退出';

  @override
  String get trayProxyOnly => '仅代理服务';

  @override
  String get traySetSystemProxy => '设置系统代理';

  @override
  String errPortInUse(String port) {
    return '端口 $port 被其他程序占用，应用无法连接到核心。';
  }

  @override
  String proxyPortInUse(String port) {
    return '端口 $port 被其他程序占用，代理无法启动。';
  }

  @override
  String get changePort => '更改端口';

  @override
  String get portDialogTitle => '选择端口';

  @override
  String portDialogBody(String port) {
    return '端口 $port 已被占用。下方已推荐一个空闲端口，你也可以输入其他端口。';
  }

  @override
  String get portChangeBody => '其他应用通过此端口连接。请选择 1024 到 65535 之间的端口。';

  @override
  String get portLabel => '端口';

  @override
  String get portInvalid => '请输入 1024 到 65535 之间的端口';

  @override
  String get portBusy => '此端口也已被占用';

  @override
  String get portInUse => '其他程序正在使用此端口';

  @override
  String get save => '保存';

  @override
  String get proxyPort => '代理端口';

  @override
  String get appPort => '应用端口';

  @override
  String get welcomeTitle => '欢迎';

  @override
  String get welcomeBody => '请选择语言和所在国家。本国网站将直连访问，不走 VPN，速度更快，也节省流量。';

  @override
  String get start => '开始';

  @override
  String routingSuggestTitle(String country) {
    return '$country网站直连？';
  }

  @override
  String routingSuggestBody(String country) {
    return '$country的网站和 IP 将直连访问，不走 VPN。可在“分流”中更改。';
  }

  @override
  String get yes => '是';

  @override
  String get notNow => '暂不';

  @override
  String get navServers => '服务器';

  @override
  String get navLogs => '日志';

  @override
  String get realDelay => '真实延迟';

  @override
  String noticePort(String port) {
    return 'Mozilla 代理不支持端口 $port，只有 80、443、8080 和 8443 端口可以走 VPN。';
  }

  @override
  String get noticeCommand => 'VPN 不支持此类连接。';

  @override
  String noticeTimes(int count, String time) {
    return '$count 次，最近一次 $time';
  }

  @override
  String get dismiss => '忽略';

  @override
  String get modeRecommended => '推荐';

  @override
  String get modeFastest => '最快';

  @override
  String get modeRecommendedHint => '由 Mozilla 为你选择节点。';

  @override
  String get modeFastestHint => '每次连接时自动选择延迟最低的节点。';

  @override
  String get testDelay => '测试真实延迟';

  @override
  String get testingDelay => '正在测试…可能需要一分钟';

  @override
  String get search => '搜索';

  @override
  String get noAnswer => '无响应';

  @override
  String get noLocationAnswered => '没有服务器响应；此网络屏蔽了服务器。请在设置中开启 WARP，让应用通过它测试。';

  @override
  String get noLocationAnsweredWarp => '没有服务器响应，即使通过 WARP 也没有。请换一个网络试试。';

  @override
  String get noLocationAnsweredPlain => '没有服务器响应。请换一个网络试试。';

  @override
  String get noLocationAnsweredWarpLater => '没有服务器响应。WARP 仍在寻找线路，请稍后再测试。';

  @override
  String get dataUsage => '流量统计';

  @override
  String get usageToday => '今天';

  @override
  String get usageYesterday => '昨天';

  @override
  String get usageNone => '尚无使用记录。';

  @override
  String get usageDown => '下载';

  @override
  String get usageUp => '上传';

  @override
  String get usageVpn => 'VPN 流量';

  @override
  String get usageDirect => '直连流量';

  @override
  String get usageReset => '重置流量统计';

  @override
  String get usageResetTitle => '重置流量统计';

  @override
  String get usageResetBody => '所有日期的流量统计都将被删除，且无法恢复。';

  @override
  String get usageResetConfirm => '重置';

  @override
  String get usageTotal => '合计';

  @override
  String get usageAll => '全部';

  @override
  String get usageWeek => '最近 7 天';

  @override
  String get usageMonth => '最近 30 天';

  @override
  String usagePage(int page, int pages) {
    return '第 $page 页，共 $pages 页';
  }

  @override
  String get usageNewer => '较新的日期';

  @override
  String get usageOlder => '较早的日期';

  @override
  String delayProgress(int done, int total) {
    return '已测试 $done/$total';
  }

  @override
  String get stopDelayTest => '停止';

  @override
  String testedAgo(String ago) {
    return '$ago测试';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered/$total 个节点有响应';
  }

  @override
  String get noServers => '暂无服务器。核心连接到 Mozilla 后即会显示。';

  @override
  String get levelAll => '全部';

  @override
  String get filter => '筛选';

  @override
  String get follow => '自动滚动';

  @override
  String get clear => '清空';

  @override
  String get copyAll => '复制';

  @override
  String get logsCopied => '日志已复制';

  @override
  String get noLogs => '暂无日志。';

  @override
  String get sectionAccounts => '自动切换账户';

  @override
  String get switchThreshold => '切换阈值';

  @override
  String get switchThresholdHint => '流量用到此比例时，自动切换到下一个账户。';

  @override
  String get signInMethod => '登录方式';

  @override
  String get signInMethodBrowser => '通过浏览器登录';

  @override
  String get signInMethodApi => '直接登录';

  @override
  String get browserSignInBroken => '无法打开登录页面。';

  @override
  String get browserSignInBlocked => 'Mozilla 未能完成添加账号的最后一步（HTTP 406）。';

  @override
  String get browserSignInFallback => '使用邮箱和密码登录';

  @override
  String get backupExport => '保存备份';

  @override
  String get backupImport => '导入备份';

  @override
  String backupSaved(String name) {
    return '已保存：$name';
  }

  @override
  String get backupImportTitle => '添加这些账户？';

  @override
  String get backupAccountExists => '已添加；将使用文件中的登录信息';

  @override
  String get backupImportAction => '添加';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已添加 $count 个账户',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS 服务器';

  @override
  String get dnsSystem => '系统';

  @override
  String get dnsAuto => '自动（Cloudflare、Google、Quad9）';

  @override
  String get dnsCustom => '自定义';

  @override
  String get dnsCustomHint => '每行一个：https://…/dns-query、tls://… 或 IP 地址。';

  @override
  String get dnsFallback => '回退到系统 DNS';

  @override
  String get testDns => '测试 DNS';

  @override
  String get transport => '协议';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP 版本';

  @override
  String get ipVersionAuto => '自动（先 IPv4，再 IPv6）';

  @override
  String get ipVersionDual => '同时使用两者（双栈）';

  @override
  String get ipVersionV6First => '先 IPv6，再 IPv4';

  @override
  String get ipVersionV4 => '仅 IPv4';

  @override
  String get ipVersionV6 => '仅 IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint => 'VPN 接口的数据包大小，1280 到 9000。留空：自动。';

  @override
  String get tunMtuInvalid => '1280 到 9000 之间的数字，或留空';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => '直连';

  @override
  String get directRulesHint => '此列表中的网站和地址不经 VPN，直接通过你自己的网络打开。';

  @override
  String get restoreRegionRules => '恢复该国家的默认规则';

  @override
  String get blockRules => '拦截';

  @override
  String get blockRulesHint => '此列表中的网站和地址会被拦截：例如广告，或你永远不想打开的网站。';

  @override
  String get proxyRules => '始终走代理';

  @override
  String get proxyRulesHint => '此列表中的网站和地址始终走代理，即使直连或拦截列表中也有它们。';

  @override
  String get rulesTitle => '规则';

  @override
  String get ruleSyntaxTitle => '如何编写规则';

  @override
  String get resolveDomains => 'IP 规则也应用于域名';

  @override
  String get routingLists => 'Geo 文件';

  @override
  String routingMissingTags(String rules) {
    return '已跳过，因为列表中没有该标签：$rules。其他列表来源可能有。';
  }

  @override
  String get listSourceNoIranTitle => '这些列表对伊朗不完整';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source 没有伊朗网站的列表，所以这些网站经 VPN。对伊朗来说，$better 更好。';
  }

  @override
  String get listSourceNoIranConfirm => '仍然使用';

  @override
  String get listSource => '列表来源';

  @override
  String get listSourceCustom => '手动设置';

  @override
  String listsUpdatedAgo(String ago) {
    return '更新于 $ago';
  }

  @override
  String get updateLists => '更新 Geo 文件';

  @override
  String get listsUpdated => 'Geo 文件已更新。';

  @override
  String get testDestination => '测试分流';

  @override
  String get destinationHint => '域名、IP 或网址';

  @override
  String get check => '检查';

  @override
  String get routeDirect => '直连';

  @override
  String get routeProxy => '走 VPN';

  @override
  String get routeBlock => '已拦截';

  @override
  String ruleMatched(String rule) {
    return '规则：$rule';
  }

  @override
  String get portRefusedNote => 'Mozilla 代理不支持此端口。';

  @override
  String get sectionAdvanced => '高级';

  @override
  String get tlsFragment => 'TLS 分片';

  @override
  String get tlsFragmentAuto => '自动';

  @override
  String get tlsFragmentAutoHint => '如果常规连接失败，则尝试其他方法。';

  @override
  String get tlsFragmentOff => '关闭';

  @override
  String get tlsFragmentFirstByte => '首字节';

  @override
  String get tlsFragmentSni => '服务器名称 (SNI)';

  @override
  String get tlsFragmentFirstByteHint => '在首字节处拆分 TLS 头部 (0x16)';

  @override
  String get tlsFragmentSniHint => '将服务器名称 (SNI) 拆分到多个 TCP 数据包';

  @override
  String get tlsFragmentRecord => 'TLS 记录';

  @override
  String get tlsFragmentRecordHint => '将服务器名称 (SNI) 拆分到两条 TLS 记录';

  @override
  String get tlsFragmentOffHint => '普通 TLS 连接';

  @override
  String get sectionBypass => '如果 Mozilla 被封锁';

  @override
  String get sharedRelay => '共享中继';

  @override
  String get sharedRelayHint => '如果 Mozilla 屏蔽了你所在的地区，则使用应用的共享中继。已启用的个人中继优先。';

  @override
  String get personalRelay => '个人中继';

  @override
  String get apiRelay => '中继服务器';

  @override
  String get apiRelayUse => '使用中继服务器';

  @override
  String get apiRelayHint =>
      '你自己的 Cloudflare Worker，或你自己主机上的 relay.php。\n仅在 Mozilla 无法直接应答时使用：登录、账户和服务器列表经过它，VPN 流量不经过。';

  @override
  String get upstreamProxy => '上游代理';

  @override
  String get upstreamProxyOn => '上游代理已开启';

  @override
  String get upstreamProxyAddress => '代理地址';

  @override
  String get upstreamProxyPort => '端口';

  @override
  String get upstreamProxyHint =>
      '与 Mozilla 的连接通过此代理，适用于封锁或限速 Mozilla 的网络。\n如果代理运行在本设备上，请将其排除在 VPN 之外。';

  @override
  String get upstreamProxyInvalid => '请输入代理地址，例如 127.0.0.1。';

  @override
  String get upstreamProxyInvalidPort => '请输入 1 到 65535 之间的端口。';

  @override
  String get upstreamProxyOwn => '这是本应用自己的代理。请输入其他代理。';

  @override
  String get apiRelayInvalid => '必须是 https:// 地址。';

  @override
  String get listenAddress => '允许连接的设备';

  @override
  String get listenLocal => '127.0.0.1 · 仅本设备';

  @override
  String get listenAll => '0.0.0.0 · 所有网络（LAN）';

  @override
  String get proxyUsername => '代理用户名';

  @override
  String get proxyPassword => '代理密码';

  @override
  String get proxyLoginHint => '应用连接代理时需填写这些信息。两项都留空则无需验证。';

  @override
  String get loginBothOrNone => '请同时填写两项，或都留空。';

  @override
  String get proxyLogin => '代理认证';

  @override
  String get idleSleep => '空闲后休眠';

  @override
  String get sleepNever => '从不';

  @override
  String sleepMinutes(int count) {
    return '$count 分钟';
  }

  @override
  String get sleepHour => '1 小时';

  @override
  String get showPublicIp => '显示公网 IP';

  @override
  String get speedInNotification => '在通知中显示速度';

  @override
  String get showAppModeSwitch => '快速切换 VPN 模式';

  @override
  String get liveTraffic => '实时速度';

  @override
  String get totalTraffic => '总流量';

  @override
  String get verboseLogs => '详细日志';

  @override
  String get webDashboard => '网页控制面板';

  @override
  String get webDashboardOpen => '打开';

  @override
  String get webDashboardHint => '高级设置和更多工具';

  @override
  String numberInvalid(int min, int max) {
    return '请输入 $min 到 $max 之间的数字';
  }

  @override
  String get notifySwitchedTitle => '已切换账户';

  @override
  String notifySwitchedBody(String name) {
    return '现在使用 $name。';
  }

  @override
  String get notifySignInTitle => '需要登录';

  @override
  String get notifySignInBody => '有账户需要在“账户”页面重新登录。';

  @override
  String get navAbout => '关于';

  @override
  String get appVersionLabel => '应用版本';

  @override
  String get coreVersionLabel => '核心版本';

  @override
  String get checkUpdates => '检查更新';

  @override
  String get checkingUpdates => '正在检查…';

  @override
  String get upToDate => '已是最新版本。';

  @override
  String updateAvailable(String version) {
    return '新版本 $version 已发布。';
  }

  @override
  String updateRequired(String version) {
    return '请更新至 $version 版本。此更新为必要更新。';
  }

  @override
  String get download => '下载';

  @override
  String updateCheckFailed(String error) {
    return '无法检查更新：$error';
  }

  @override
  String get updateCheckNoNetwork => '无法连接到 GitHub。请检查网络连接后重试。';

  @override
  String get updateNow => '更新';

  @override
  String updateDownloading(String version) {
    return '正在下载版本 $version…';
  }

  @override
  String updateReady(String version) {
    return '版本 $version 已可安装。';
  }

  @override
  String updateInstalling(String version) {
    return '正在安装版本 $version，应用将关闭并重新打开。';
  }

  @override
  String updateFailed(String version) {
    return '无法更新到版本 $version。';
  }

  @override
  String updateDone(String version) {
    return '已更新到版本 $version。';
  }

  @override
  String updateRolledBack(String version) {
    return '更新到版本 $version 未能完成，应用已恢复到之前的版本。';
  }

  @override
  String updateDenied(String version) {
    return '系统不允许应用替换其文件，因此版本 $version 未安装。请下载并手动安装。';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS 不允许应用自行更新到版本 $version。请在System Settings › Privacy & Security › App Management中允许 Arman VPN，或下载新版本。';
  }

  @override
  String get repoNotSet => '尚未设置 GitHub 仓库。';

  @override
  String get sourceCode => '源代码';

  @override
  String get tapToConnect => '点击连接';

  @override
  String get tapToDisconnect => '点击断开';

  @override
  String get startOnBoot => '开机启动';

  @override
  String get connectOnStartup => '开机自动连接';

  @override
  String get autostartShowsWindow => '显示应用窗口';

  @override
  String get proxyServiceActive => '代理服务运行中';

  @override
  String get navHome => '首页';

  @override
  String get groupApp => '应用';

  @override
  String get groupNetwork => '网络';

  @override
  String get stateOff => '已断开';

  @override
  String get tapToConnectPhone => '点击连接';

  @override
  String get tapToDisconnectPhone => '点击断开';

  @override
  String get tapToConnectTv => '按 OK 键连接';

  @override
  String get tapToDisconnectTv => '按 OK 键断开';

  @override
  String lanAddress(String address) {
    return '局域网 $address';
  }

  @override
  String get recommendedLocation => '推荐节点';

  @override
  String dataLeftOf(String limit) {
    return '共 $limit';
  }

  @override
  String get homeLocation => '节点';

  @override
  String get connectedTo => '已连接到';

  @override
  String get vpnNotAllowed => 'VPN 需要你的授权。请再次点击按钮并允许。';

  @override
  String get dataUsedTitle => '已用流量';

  @override
  String get monthlyData => '流量';

  @override
  String get bypassApps => '分应用代理';

  @override
  String get appClipboardImport => '从剪贴板导入';

  @override
  String get appClipboardExport => '导出到剪贴板';

  @override
  String get appClipboardUnavailable => '无法访问剪贴板。';

  @override
  String get appClipboardNoMatches => '剪贴板中的包名与任何已安装的应用都不匹配。';

  @override
  String get appClipboardMerge => '合并';

  @override
  String get appClipboardReplace => '替换';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '找到 $count 个匹配的已安装应用。要将它们添加到当前选择，还是替换当前选择？',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已导入 $count 个应用。',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已复制 $count 个包名。',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => '无法连接。请检查网络。';

  @override
  String get failUnreachable => '无法连接到 Mozilla 的服务器。请尝试其他网络。';

  @override
  String get failUpstreamProxy => '无法通过上游代理连接到 Mozilla。请检查代理是否正在运行。';

  @override
  String get failInsideVpn => '此网络已经通过 VPN。请将其关闭。';

  @override
  String get failRefused => 'Mozilla 服务器拒绝了连接。请几分钟后再试。';

  @override
  String get failLocationRefused => '这个国家不对你的账户开放。请选择其他国家。';

  @override
  String get useRecommendedLocation => '使用推荐节点';

  @override
  String exitMismatch(String exit, String chosen) {
    return '你选择了$chosen，但你的 IP 在$exit。';
  }

  @override
  String get failSignIn => '此账户的登录已过期。请在“账户”页重新登录。';

  @override
  String get failQuota => '本月流量已用完。请添加另一个账户。';

  @override
  String get failNotEntitled => 'Mozilla 不允许此账户使用 VPN。请添加另一个账户。';

  @override
  String get failRegion => 'Mozilla 不在你所在的国家提供服务。';

  @override
  String get failServer => 'Mozilla 服务暂时出现问题。应用会自动重试。';

  @override
  String get failNoAccount => '没有可用的账户。请打开“账户”页。';

  @override
  String get failTestSite => '已连接服务器，但网站打不开。请换一个国家试试。';

  @override
  String get failOther => '无法连接。请重试。';

  @override
  String get failNoInternet => '无网络连接。请检查 Wi-Fi 或移动数据。';

  @override
  String get waitingForNetwork => '正在等待网络连接…';

  @override
  String proxyStartFailed(String port) {
    return '代理无法在端口 $port 上启动。请选择其他端口。';
  }

  @override
  String get connectionSettings => '连接设置';

  @override
  String get appModeExclude => '绕行所选应用';

  @override
  String get appModeInclude => '仅代理所选应用';

  @override
  String get appModeExcludeHint => '所选应用直连，不走 VPN，例如拒绝境外 IP 的银行应用。';

  @override
  String get appModeIncludeHint => '仅所选应用走 VPN，其他应用直连。';

  @override
  String get modeAllApps => '所有应用';

  @override
  String get modeAllAppsHint => '所有应用都经过 VPN';

  @override
  String get modeSelectedApps => '选定的应用';

  @override
  String get modeSelectedAppsHint => '仅选定的应用';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个应用走 VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个应用直连',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => '手机的所有流量都经过 VPN。';

  @override
  String fromRegionList(String region) {
    return '推荐（$region列表）';
  }

  @override
  String get modeProxy => '代理';

  @override
  String get connectionMode => '连接模式';

  @override
  String get modeProxyHint => '仅对已设置代理的应用生效。';

  @override
  String get modeSystemProxyHint => 'Windows 和大多数应用都走代理。';

  @override
  String get modeSystemProxyHintOther => '浏览器和大多数应用都走代理。';

  @override
  String get suggestedApps => '推荐应用';

  @override
  String get showSystemApps => '显示系统应用';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选中 $count 个推荐应用',
      zero: '推荐应用已全部选中',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => '自动';

  @override
  String get locationsSection => '节点';

  @override
  String get dnsSummaryOk => '加密 DNS 工作正常';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个域名解析失败',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return '经由 $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '当前网络的 DNS 对 $count 个域名返回了过滤地址，本应用不会采用这些结果。',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => '结果：';

  @override
  String get dnsNetworkAnswer => '网络 DNS：';

  @override
  String get dnsFiltered => '被过滤';

  @override
  String get rulesSyntaxTitle => '每行一条规则';

  @override
  String get ruleDomain => '该网站及其子域名';

  @override
  String get ruleFull => '仅匹配此域名';

  @override
  String get ruleKeyword => '包含此关键词的域名';

  @override
  String get ruleGeosite => 'Geo 文件中指定标签的网站';

  @override
  String get ruleGeoip => 'Geo 文件中指定国家的 IP';

  @override
  String get ruleIp => '单个 IP 或网段';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => '仅代理';

  @override
  String get noNetwork => '无网络连接。请打开 Wi-Fi 或移动数据。';

  @override
  String get blockAds => '拦截广告';

  @override
  String systemProxyTakenBy(String address) {
    return '另一个程序将系统代理改为 $address，流量不再经过 VPN。';
  }

  @override
  String get systemProxyTakenOff => '另一个程序关闭了系统代理，流量不再经过 VPN。';

  @override
  String get setSystemProxyAgain => '重新设置';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return '$os 的所有流量都走 VPN。';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => '正在等待安装 TUN 服务的许可…';

  @override
  String get tunInstallCancelled => 'TUN 模式需要一次管理员权限。未获得权限，模式未更改。';

  @override
  String tunInstallFailed(String error) {
    return '无法安装 TUN 服务：$error';
  }

  @override
  String get tunStarting => '正在开启 TUN 模式…';

  @override
  String get tunFailed => 'TUN 模式未能开启，正在重试…';

  @override
  String get tunLost => 'TUN 模式意外停止，正在重试…';

  @override
  String get tunNotRunning => 'TUN 服务未在运行，正在重试…';

  @override
  String get tunMissing => 'TUN 服务未安装。';

  @override
  String get tunOutdated => 'TUN 服务比此应用旧。请重新安装以使用 TUN 模式。';

  @override
  String get tunAppOutdated => 'TUN 服务比此应用新。请更新应用以使用 TUN 模式。';

  @override
  String get tunBusy => '另一个 Arman VPN 副本正在使用 TUN 模式。';

  @override
  String get tunNoDriver => '系统的 TUN 驱动不可用。请重启电脑后重试。';

  @override
  String get tunInstall => '安装';

  @override
  String get tunInstallAgain => '重新安装';

  @override
  String get trayTunMode => 'TUN 模式（所有应用）';

  @override
  String get removeTunService => '移除 TUN 服务';

  @override
  String get removeTunServiceHint => '移除 TUN 模式使用的系统服务。再次选择 TUN 时会重新安装。';

  @override
  String get tunServiceRemoved => '已移除 TUN 服务。';

  @override
  String get tunInstallPrompt => 'Arman VPN 想要安装 TUN 模式的服务。';

  @override
  String get tunRemovePrompt => 'Arman VPN 想要移除 TUN 模式的服务。';

  @override
  String tunRemoveFailed(String error) {
    return '无法移除 TUN 服务：$error';
  }

  @override
  String get sectionTun => 'TUN 设置';

  @override
  String get tunPrograms => '绕过 VPN 的程序';

  @override
  String get tunProgramsHint => '它们直连，不经过 Mozilla。仅适用于不用 VPN 也能正常工作的程序。';

  @override
  String get tunProgramsEmpty => '还没有程序。';

  @override
  String get addProgram => '添加程序';

  @override
  String get programFiles => '程序';

  @override
  String get tunProgramAll => '全部流量直连';

  @override
  String get tunProgramAllHint => '整个程序直连。';

  @override
  String get tunProgramUdp => '仅 UDP 直连';

  @override
  String get tunProgramUdpHint => '仅其 UDP 直连；其余流量走 VPN。';

  @override
  String get udpNoticeSetting => 'UDP 被拦截时提示';

  @override
  String udpNoticeBody(String program) {
    return '$program 的 UDP 流量无法经过 VPN。';
  }

  @override
  String upstreamLoopBody(String address) {
    return '上游代理 $address 在这台电脑上，但未找到它的程序。请把它加入“绕过 VPN 的程序”（设置，TUN），否则它的连接会循环回到 VPN。';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return '上游代理 $address 在这台电脑上，在 TUN 模式下它的连接会循环回到 VPN。请使用系统代理模式，或其他设备上的代理。';
  }

  @override
  String get dontShowAgain => '不再显示';

  @override
  String get addRunningProgram => '从正在运行的程序中选择';

  @override
  String get addProgramFile => '选择文件…';

  @override
  String get addProgramName => '输入名称…';

  @override
  String get programNameHint =>
      '程序的文件名，例如 steam.exe；* 代表任意文字（steam* 即 Steam 的所有程序）。';

  @override
  String get runningProgramsEmpty => '没有其他正在运行的程序。';

  @override
  String get tabLog => '日志';

  @override
  String get tabConnections => '连接';

  @override
  String get connectionsEmpty => '暂无连接。';

  @override
  String connectionsOpen(int count) {
    return '$count 个打开';
  }

  @override
  String get connTime => '时间';

  @override
  String get connRoute => '规则';

  @override
  String get connDestination => '目标';

  @override
  String get connInbound => '入站';

  @override
  String get connProtocol => '协议';

  @override
  String get connColumns => '列';

  @override
  String get connTraffic => '流量';

  @override
  String get connDuration => '时长';

  @override
  String get connRouteVpn => '代理';

  @override
  String get connRouteDirect => '直连';

  @override
  String get connRouteBlocked => '已拦截';

  @override
  String get connRoutePort => '端口被拒';

  @override
  String get connRouteFailed => '失败';

  @override
  String get testRelay => '测试中继状态';

  @override
  String get relayTestTitle => '中继状态测试';

  @override
  String get relayTestHint => '仅检查中继，不向 Mozilla 发送请求或账户信息。';

  @override
  String get relayTestPassed => '中继已就绪';

  @override
  String get relayTestFailed => '无法确认中继状态';

  @override
  String get relayTestCopy => '复制报告';

  @override
  String get relayTestInterrupted => '测试在收到完整结果前结束。';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint => '当您的网络屏蔽 Mozilla 时，连接将经由 Cloudflare 的 WARP。';

  @override
  String get warpUnavailable => '此版本不包含 WARP。';

  @override
  String get warpServer => 'WARP 服务器';

  @override
  String get warpSitesSee => '网站看到的';

  @override
  String get warpLog => 'WARP 日志';

  @override
  String get warpHelped => '已通过 WARP 连接';

  @override
  String get warpNetwork => '您的网络';

  @override
  String get warpTest => '测试 WARP';

  @override
  String get warpTesting => '正在测试…';

  @override
  String get warpTestFailed => '不可用';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'WARP 自身的出口';

  @override
  String get warpLogCopy => '复制日志';

  @override
  String get warpLogClear => '清除日志';

  @override
  String get warpPath => '连接路径';

  @override
  String get warpOnlyWarnTitle => '仅使用 WARP？';

  @override
  String get warpOnlyWarn => '将不使用 Mozilla，所有连接都经过 WARP。确定吗？';

  @override
  String get warpOnlyConfirm => '开启';

  @override
  String get warpAdvanced => 'WARP 设置';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => '请输入域名，例如 chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid => '请输入 IP 和端口，例如 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => '推荐名称';

  @override
  String get warpSniInUse => '正在使用';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => '576 到 1500 之间的数字';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => '仅限 HTTP/3';

  @override
  String get warpServices => '经 WARP 的应用';

  @override
  String get warpServicesHint =>
      '你在这里选择或添加的一切都经 WARP 而不是 Mozilla。WARP 未连接时，经 Mozilla。';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => '其他网站';

  @override
  String get warpRulesHint => '域名或 IP，每行一个';

  @override
  String get warpOtherPorts => 'Mozilla 不支持的端口';

  @override
  String get warpOtherPortsHint => '这些端口上的 TCP 和 UDP 流量经 WARP。';

  @override
  String get failWarp => 'WARP 正在寻找连接途径。请稍候。';

  @override
  String get upstreamProxyTest => '测试';

  @override
  String get upstreamProxyWorks => '代理可用';

  @override
  String get upstreamProxyNoAnswer => '通过此代理没有收到任何回应。请检查地址、端口和登录信息。';

  @override
  String get warpMode => 'WARP 模式';

  @override
  String get warpModeAuto => '自动';

  @override
  String get warpModeAutoHint => '先直接连接 Mozilla，不行再通过 WARP。';

  @override
  String get warpModeAlways => '始终通过 WARP';

  @override
  String get warpModeAlwaysHint => '与 Mozilla 的连接始终经过 WARP。';

  @override
  String get warpModeOnly => '仅 WARP';

  @override
  String get warpModeOnlyHint => '跳过 Mozilla，所有流量都经过 WARP。';

  @override
  String get warpModeOff => '关闭';

  @override
  String get warpModeOffHint => '不使用 WARP。';

  @override
  String get failWarpGaveUp => 'WARP 无法连接。请重试。';

  @override
  String get resetSettings => '重置设置';

  @override
  String get resetSettingsText => '确定要恢复为默认设置吗？';

  @override
  String get reset => '重置';

  @override
  String get resetSettingsDone => '设置已重置';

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

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => '總覽';

  @override
  String get navAccounts => '帳號';

  @override
  String get navSettings => '設定';

  @override
  String get stateConnected => '已連線';

  @override
  String get stateConnecting => '正在連線…';

  @override
  String get stateWaiting => '等待中';

  @override
  String get waitingForAccount => '請在「帳號」頁面新增 Firefox Account 以連線。';

  @override
  String get waitingForEnabledAccount => '所有帳號都已關閉。請在「帳號」頁面啟用一個。';

  @override
  String get stateError => '錯誤';

  @override
  String get stateUnknown => '未知';

  @override
  String get restartProxy => '重新啟動代理';

  @override
  String copied(String value) {
    return '已複製 $value';
  }

  @override
  String get activeAccount => '目前帳號';

  @override
  String get noActiveAccount => '沒有使用中的帳號';

  @override
  String get quotaNotRead => '尚未取得流量資訊';

  @override
  String get unlimited => '無限制';

  @override
  String usedOf(String used, String limit) {
    return '已用 $used / $limit';
  }

  @override
  String resets(String date) {
    return '$date 重新計算';
  }

  @override
  String switchAt(int percent) {
    return '達到 $percent% 時切換帳號';
  }

  @override
  String get publicIp => '公用 IP';

  @override
  String get testConnection => '測試連線';

  @override
  String get testing => '正在測試…';

  @override
  String get testFailed => '失敗';

  @override
  String milliseconds(int value) {
    return '$value 毫秒';
  }

  @override
  String get justNow => '剛剛';

  @override
  String minutesAgo(int n) {
    return '$n 分鐘前';
  }

  @override
  String hoursAgo(int n) {
    return '$n 小時前';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天前',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return '於 $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d 天 $h 小時';
  }

  @override
  String durationHours(int h, int m) {
    return '$h 小時 $m 分';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m 分 $s 秒';
  }

  @override
  String durationSeconds(int s) {
    return '$s 秒';
  }

  @override
  String accountsGuide(String size) {
    return '每個 Firefox 帳號每月有 $size 流量。你可以新增多個帳號：一個用完後，應用程式會自動切換到下一個。';
  }

  @override
  String get accountsGuideUnlimited => 'Firefox 帳號目前流量不限量。';

  @override
  String accountsOrderNote(int percent) {
    return '依此清單順序使用：每個帳戶用到 $percent%，最後一個用到流量用完。';
  }

  @override
  String get addAccount => '新增帳號';

  @override
  String lowQuotaNotice(String size) {
    return '此帳號的流量快用完了。再新增一個帳號，可再獲得 $size。';
  }

  @override
  String get noAccounts => '尚無帳號';

  @override
  String get noAccountsHint => '新增一個 Firefox Account 以連線。';

  @override
  String get delayTestFailed => '無法測量伺服器延遲。請檢查網路。';

  @override
  String get delayFromLastTest => '來自上次測試';

  @override
  String get createAccountTitle => '還沒有 Firefox Account？';

  @override
  String get createAccountHint => '可在 accounts.firefox.com 免費註冊，再回來點選「新增帳號」。';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get statusActive => '使用中';

  @override
  String get statusReady => '可用';

  @override
  String get statusNeedsSignIn => '需要登入';

  @override
  String get statusRefused => '被拒絕';

  @override
  String get statusReserved => '已保留';

  @override
  String get statusUnavailable => '無法使用';

  @override
  String statusUnavailableUntil(String date) {
    return '$date 前無法使用';
  }

  @override
  String get statusDisabled => '已停用';

  @override
  String get statusEnabled => '已啟用';

  @override
  String get useNow => '立即使用';

  @override
  String get signInAgain => '重新登入';

  @override
  String reasonQuotaThreshold(int percent) {
    return '此帳號已用掉 $percent% 的流量，已切換到下一個帳號。';
  }

  @override
  String get reasonQuotaExhausted => '本月流量已用完；每月重設後會再次使用。';

  @override
  String get reasonSignInRequired => '請重新登入以使用此帳號。';

  @override
  String get reasonSignInConfirm => 'Mozilla 要求確認登入：請按「重新登入」（只需驗證碼）。';

  @override
  String reasonSignInFailed(String detail) {
    return '自動登入失敗（$detail）。請重新登入。';
  }

  @override
  String reasonSignInWait(String time) {
    return '上次自動登入後不久就失效了；下次嘗試時間為 $time。';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return '自動登入未能完成（$detail）；將在 $time 重試。';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla 拒絕了此帳戶。請重新登入該帳戶；如果仍被拒絕，表示 Mozilla 不為此帳戶提供 VPN（通常是臨時信箱註冊的帳戶），請新增其他帳戶。';

  @override
  String get more => '更多';

  @override
  String get refreshQuota => '重新整理流量';

  @override
  String get remove => '移除';

  @override
  String get removeTitle => '要移除帳號嗎？';

  @override
  String removeBody(String name) {
    return '$name 及其儲存的登入資訊將從這台電腦上移除。之後可以重新新增。';
  }

  @override
  String get unlimitedQuota => '無限流量';

  @override
  String get signInTitle => '登入';

  @override
  String get signInIntro => '使用 Firefox Account 登入。';

  @override
  String get email => '電子郵件';

  @override
  String get emailInvalid => '請輸入帳號的電子郵件';

  @override
  String get password => '密碼';

  @override
  String get passwordEmpty => '請輸入密碼';

  @override
  String get show => '顯示';

  @override
  String get hide => '隱藏';

  @override
  String get signIn => '登入';

  @override
  String get continueLabel => '繼續';

  @override
  String get done => '完成';

  @override
  String get close => '關閉';

  @override
  String get noBrowserTitle => '此裝置沒有瀏覽器';

  @override
  String get noBrowserText => '請在手機或電腦上開啟此位址：';

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '再試一次';

  @override
  String get signingIn => '正在登入…';

  @override
  String get accountReady => '帳號已就緒';

  @override
  String get accountReadyHint => '已排在帳號清單的最後。';

  @override
  String get captchaLabel => '圖片中的字元';

  @override
  String get codeLabel => '驗證碼';

  @override
  String get captchaBroken => '無法顯示 CAPTCHA 圖片。';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla 已將驗證碼寄到 $email，請在此輸入。';
  }

  @override
  String get stepTotp => '請輸入驗證器應用程式中的驗證碼。';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla 認為這次登入異常，已將解除封鎖碼寄到 $email，請在此輸入。';
  }

  @override
  String get stepCaptcha => '請輸入圖片中的字元。';

  @override
  String stepEmailLink(String email) {
    return '請開啟 Mozilla 寄到 $email 的確認連結，之後會自動繼續。';
  }

  @override
  String get signInFailed => '未能新增帳號。';

  @override
  String get signInCancelled => '已取消登入。';

  @override
  String get signInNoAccount => '此電子郵件沒有 Firefox Account。';

  @override
  String get signInNoAccountHint =>
      '請檢查電子郵件地址，或用它在 Mozilla 網站免費建立 Firefox Account，從信箱確認後再在此新增。';

  @override
  String get createAccountButton => '建立 Firefox Account';

  @override
  String get signInWrongPassword => '密碼錯誤。';

  @override
  String get signInNoPassword =>
      '此帳號沒有密碼：它是透過 Google 或 Apple 登入建立的。請先設定密碼，再於此用該密碼登入。';

  @override
  String get setPasswordButton => '設定密碼';

  @override
  String get signInTooManyAttempts => '嘗試次數過多。請稍候再試。';

  @override
  String get signInUnblockRejected => '解除封鎖碼未被接受。請使用 Mozilla 最新郵件中的代碼。';

  @override
  String get signInWrongCode =>
      '驗證碼錯誤或已過期。請使用 Mozilla 最新郵件中的驗證碼；寄出新驗證碼後，舊的即失效。';

  @override
  String get signInWrongTotp => '驗證碼錯誤。請輸入驗證器應用程式目前顯示的驗證碼。';

  @override
  String get signInTooManyCodes => '錯誤的驗證碼過多。請重新開始登入。';

  @override
  String get signInTimedOut => '登入耗時過長。請重新開始。';

  @override
  String get signInNetwork => '無法連線到 Mozilla。請檢查網路後再試。';

  @override
  String get signInDns => 'DNS 沒有回應。請在設定中開啟系統 DNS，或重設設定。';

  @override
  String get coreConnecting => '正在連線到核心…';

  @override
  String get coreLost => '與核心的連線已中斷，正在重試…';

  @override
  String get cantReachCore => '無法連線到核心';

  @override
  String get startingCore => '正在啟動核心…';

  @override
  String get retry => '重試';

  @override
  String errNoCore(String path) {
    return '在應用程式旁找不到核心程式（$path）。';
  }

  @override
  String errCoreExited(String detail) {
    return '核心已停止：$detail';
  }

  @override
  String get errNotAnswering => '核心沒有回應。';

  @override
  String get errRefused => '核心拒絕連線，可能屬於另一個正在執行的副本。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsNoMatch => '沒有符合的結果';

  @override
  String get sectionGeneral => '一般';

  @override
  String get language => '語言';

  @override
  String get languageSystem => '系統預設';

  @override
  String get theme => '主題';

  @override
  String get themeSystem => '跟隨系統';

  @override
  String get themeLight => '淺色';

  @override
  String get themeDark => '深色';

  @override
  String get closeBehavior => '關閉視窗時';

  @override
  String get closeAsk => '每次詢問';

  @override
  String get closeTray => '最小化到系統匣';

  @override
  String get closeQuit => '結束應用程式';

  @override
  String get sectionConnection => '連線';

  @override
  String get localProxy => '本機代理';

  @override
  String get systemProxy => '系統代理';

  @override
  String get sectionRouting => '分流';

  @override
  String get routingDirect => '本地網站直接連線';

  @override
  String get routingDirectHint => '所選國家的網站和 IP 不經過 VPN，開啟更快，也更省流量。';

  @override
  String get region => '國家';

  @override
  String get regionIr => '伊朗';

  @override
  String get regionCn => '中國';

  @override
  String get regionRu => '俄羅斯';

  @override
  String get regionAf => '阿富汗';

  @override
  String get regionTr => '土耳其';

  @override
  String get regionId => '印尼';

  @override
  String get regionBr => '巴西';

  @override
  String get regionNone => '無';

  @override
  String get saved => '已儲存';

  @override
  String get dataFolder => '資料儲存位置';

  @override
  String get openFolder => '開啟資料夾';

  @override
  String get unofficialNote => '非官方用戶端，與 Mozilla 無關。';

  @override
  String get closeTitle => '要關閉視窗嗎？';

  @override
  String get closeBody => '最小化到系統匣時，VPN 會保持連線；結束則會中斷連線。';

  @override
  String get rememberChoice => '記住我的選擇';

  @override
  String get minimizeToTray => '最小化到系統匣';

  @override
  String get quit => '結束';

  @override
  String get trayOpen => '開啟';

  @override
  String get trayQuit => '結束';

  @override
  String get trayProxyOnly => '僅代理服務';

  @override
  String get traySetSystemProxy => '設定系統代理';

  @override
  String errPortInUse(String port) {
    return '連接埠 $port 已被其他程式使用，應用程式無法連線到核心。';
  }

  @override
  String proxyPortInUse(String port) {
    return '連接埠 $port 已被其他程式使用，代理無法啟動。';
  }

  @override
  String get changePort => '變更連接埠';

  @override
  String get portDialogTitle => '選擇連接埠';

  @override
  String portDialogBody(String port) {
    return '連接埠 $port 已被佔用。下方已建議一個可用的連接埠，您也可以輸入其他連接埠。';
  }

  @override
  String get portChangeBody => '應用程式會連線到此連接埠。請選擇 1024 到 65535 之間的連接埠。';

  @override
  String get portLabel => '連接埠';

  @override
  String get portInvalid => '請輸入 1024 到 65535 之間的連接埠';

  @override
  String get portBusy => '這個連接埠也在使用中';

  @override
  String get portInUse => '其他程式正在使用此連接埠';

  @override
  String get save => '儲存';

  @override
  String get proxyPort => '代理連接埠';

  @override
  String get appPort => '應用程式連接埠';

  @override
  String get welcomeTitle => '歡迎';

  @override
  String get welcomeBody => '請選擇語言和國家。您所在國家的網站會直接開啟，不經過 VPN，速度更快，也更省流量。';

  @override
  String get start => '開始';

  @override
  String routingSuggestTitle(String country) {
    return '$country網站直接連線？';
  }

  @override
  String routingSuggestBody(String country) {
    return '$country的網站和 IP 將直接開啟，不經過 VPN。您可以在「分流」中變更。';
  }

  @override
  String get yes => '是';

  @override
  String get notNow => '暫時不要';

  @override
  String get navServers => '伺服器';

  @override
  String get navLogs => '記錄';

  @override
  String get realDelay => '真實延遲';

  @override
  String noticePort(String port) {
    return 'Mozilla 的代理不會連線到連接埠 $port。只有 80、443、8080 和 8443 連接埠會經過 VPN。';
  }

  @override
  String get noticeCommand => 'VPN 不支援此類連線。';

  @override
  String noticeTimes(int count, String time) {
    return '$count 次，最近一次 $time';
  }

  @override
  String get dismiss => '知道了';

  @override
  String get modeRecommended => '推薦';

  @override
  String get modeFastest => '最快';

  @override
  String get modeRecommendedHint => '由 Mozilla 為您選擇位置。';

  @override
  String get modeFastestHint => '每次連線時自動選擇延遲最低的位置。';

  @override
  String get testDelay => '測試真實延遲';

  @override
  String get testingDelay => '正在測試…可能需要一分鐘';

  @override
  String get search => '搜尋';

  @override
  String get noAnswer => '無回應';

  @override
  String get noLocationAnswered => '沒有伺服器回應；此網路封鎖了伺服器。請在設定中開啟 WARP，讓應用程式透過它測試。';

  @override
  String get noLocationAnsweredWarp => '沒有伺服器回應，即使透過 WARP 也沒有。請換一個網路試試。';

  @override
  String get noLocationAnsweredPlain => '沒有伺服器回應。請換一個網路試試。';

  @override
  String get noLocationAnsweredWarpLater => '沒有伺服器回應。WARP 仍在尋找線路，請稍後再測試。';

  @override
  String get dataUsage => '流量統計';

  @override
  String get usageToday => '今天';

  @override
  String get usageYesterday => '昨天';

  @override
  String get usageNone => '尚無使用紀錄。';

  @override
  String get usageDown => '下載';

  @override
  String get usageUp => '上傳';

  @override
  String get usageVpn => 'VPN 流量';

  @override
  String get usageDirect => '直連流量';

  @override
  String get usageReset => '重設流量統計';

  @override
  String get usageResetTitle => '重設流量統計';

  @override
  String get usageResetBody => '所有日期的流量統計都將被刪除，且無法復原。';

  @override
  String get usageResetConfirm => '重設';

  @override
  String get usageTotal => '合計';

  @override
  String get usageAll => '全部';

  @override
  String get usageWeek => '最近 7 天';

  @override
  String get usageMonth => '最近 30 天';

  @override
  String usagePage(int page, int pages) {
    return '第 $page 頁，共 $pages 頁';
  }

  @override
  String get usageNewer => '較新的日期';

  @override
  String get usageOlder => '較早的日期';

  @override
  String delayProgress(int done, int total) {
    return '已測試 $done/$total';
  }

  @override
  String get stopDelayTest => '停止';

  @override
  String testedAgo(String ago) {
    return '測試於 $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$total 個中有 $answered 個回應';
  }

  @override
  String get noServers => '尚無伺服器。核心連上 Mozilla 後就會顯示。';

  @override
  String get levelAll => '全部';

  @override
  String get filter => '篩選';

  @override
  String get follow => '自動捲動';

  @override
  String get clear => '清除';

  @override
  String get copyAll => '複製';

  @override
  String get logsCopied => '記錄已複製';

  @override
  String get noLogs => '尚無記錄。';

  @override
  String get sectionAccounts => '自動切換帳號';

  @override
  String get switchThreshold => '切換帳號門檻';

  @override
  String get switchThresholdHint => '流量用到此比例時，自動換下一個帳號。';

  @override
  String get signInMethod => '登入方式';

  @override
  String get signInMethodBrowser => '透過瀏覽器登入';

  @override
  String get signInMethodApi => '直接登入';

  @override
  String get browserSignInBroken => '無法開啟登入頁面。';

  @override
  String get browserSignInBlocked => 'Mozilla 未能完成新增帳號的最後一步（HTTP 406）。';

  @override
  String get browserSignInFallback => '使用電子郵件和密碼登入';

  @override
  String get backupExport => '儲存備份';

  @override
  String get backupImport => '匯入備份';

  @override
  String backupSaved(String name) {
    return '已儲存：$name';
  }

  @override
  String get backupImportTitle => '新增這些帳號？';

  @override
  String get backupAccountExists => '已新增；將使用檔案中的登入資訊';

  @override
  String get backupImportAction => '新增';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已新增 $count 個帳號',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS 伺服器';

  @override
  String get dnsSystem => '系統';

  @override
  String get dnsAuto => '自動（Cloudflare、Google、Quad9）';

  @override
  String get dnsCustom => '自訂';

  @override
  String get dnsCustomHint => '每行一個：https://…/dns-query、tls://… 或 IP 位址。';

  @override
  String get dnsFallback => '失敗時改用系統 DNS';

  @override
  String get testDns => '測試 DNS';

  @override
  String get transport => '通訊協定';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP 版本';

  @override
  String get ipVersionAuto => '自動（先 IPv4，再 IPv6）';

  @override
  String get ipVersionDual => '同時使用兩者（雙堆疊）';

  @override
  String get ipVersionV6First => '先 IPv6，再 IPv4';

  @override
  String get ipVersionV4 => '僅 IPv4';

  @override
  String get ipVersionV6 => '僅 IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint => 'VPN 介面的封包大小，1280 到 9000。留空：自動。';

  @override
  String get tunMtuInvalid => '1280 到 9000 之間的數字，或留空';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => '直接連線';

  @override
  String get directRulesHint => '此清單中的網站和位址不經 VPN，直接透過你自己的網路開啟。';

  @override
  String get restoreRegionRules => '還原該地區的規則';

  @override
  String get blockRules => '封鎖';

  @override
  String get blockRulesHint => '此清單中的網站和位址會被封鎖：例如廣告，或你永遠不想開啟的網站。';

  @override
  String get proxyRules => '一律走代理';

  @override
  String get proxyRulesHint => '此清單中的網站和位址一律走代理，即使直接連線或封鎖清單中也有它們。';

  @override
  String get rulesTitle => '規則';

  @override
  String get ruleSyntaxTitle => '如何撰寫規則';

  @override
  String get resolveDomains => 'IP 規則也套用於網域';

  @override
  String get routingLists => 'Geo 檔案';

  @override
  String routingMissingTags(String rules) {
    return '已略過，因為清單中沒有該標籤：$rules。其他清單來源可能有。';
  }

  @override
  String get listSourceNoIranTitle => '這些清單對伊朗不完整';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source 沒有伊朗網站的清單，所以這些網站經 VPN。對伊朗來說，$better 更好。';
  }

  @override
  String get listSourceNoIranConfirm => '仍然使用';

  @override
  String get listSource => '清單來源';

  @override
  String get listSourceCustom => '手動設定';

  @override
  String listsUpdatedAgo(String ago) {
    return '更新於 $ago';
  }

  @override
  String get updateLists => '更新 Geo 檔案';

  @override
  String get listsUpdated => 'Geo 檔案已更新。';

  @override
  String get testDestination => '測試路由';

  @override
  String get destinationHint => '網域、IP 或網址';

  @override
  String get check => '檢查';

  @override
  String get routeDirect => '直接連線';

  @override
  String get routeProxy => '經過 VPN';

  @override
  String get routeBlock => '已封鎖';

  @override
  String ruleMatched(String rule) {
    return '規則：$rule';
  }

  @override
  String get portRefusedNote => 'Mozilla 的代理不會連線到此連接埠。';

  @override
  String get sectionAdvanced => '進階';

  @override
  String get tlsFragment => 'TLS 分片';

  @override
  String get tlsFragmentAuto => '自動';

  @override
  String get tlsFragmentAutoHint => '如果一般連線失敗，就嘗試其他方法。';

  @override
  String get tlsFragmentOff => '關閉';

  @override
  String get tlsFragmentFirstByte => '首位元組';

  @override
  String get tlsFragmentSni => '伺服器名稱 (SNI)';

  @override
  String get tlsFragmentFirstByteHint => '在首位元組處拆分 TLS 標頭 (0x16)';

  @override
  String get tlsFragmentSniHint => '將伺服器名稱 (SNI) 拆分到多個 TCP 封包';

  @override
  String get tlsFragmentRecord => 'TLS 記錄';

  @override
  String get tlsFragmentRecordHint => '將伺服器名稱 (SNI) 拆分到兩筆 TLS 記錄';

  @override
  String get tlsFragmentOffHint => '一般 TLS 連線';

  @override
  String get sectionBypass => '如果 Mozilla 被封鎖';

  @override
  String get sharedRelay => '共用中繼';

  @override
  String get sharedRelayHint => '如果 Mozilla 封鎖了你所在的地區，則使用應用程式的共用中繼。已啟用的個人中繼優先。';

  @override
  String get personalRelay => '個人中繼';

  @override
  String get apiRelay => '中繼伺服器';

  @override
  String get apiRelayUse => '使用中繼伺服器';

  @override
  String get apiRelayHint =>
      '你自己的 Cloudflare Worker，或你自己主機上的 relay.php。\n僅在 Mozilla 無法直接回應時使用：登入、帳戶和伺服器清單經過它，VPN 流量不經過。';

  @override
  String get upstreamProxy => '上游代理';

  @override
  String get upstreamProxyOn => '上游代理已開啟';

  @override
  String get upstreamProxyAddress => '代理位址';

  @override
  String get upstreamProxyPort => '連接埠';

  @override
  String get upstreamProxyHint =>
      '與 Mozilla 的連線會經過此代理，適用於封鎖或限速 Mozilla 的網路。\n如果代理在本裝置上執行，請將其排除在 VPN 之外。';

  @override
  String get upstreamProxyInvalid => '請輸入代理位址，例如 127.0.0.1。';

  @override
  String get upstreamProxyInvalidPort => '請輸入 1 到 65535 之間的連接埠。';

  @override
  String get upstreamProxyOwn => '這是本應用程式自己的代理。請輸入其他代理。';

  @override
  String get apiRelayInvalid => '必須是 https:// 位址。';

  @override
  String get listenAddress => '允許連線的裝置';

  @override
  String get listenLocal => '127.0.0.1 · 僅本裝置';

  @override
  String get listenAll => '0.0.0.0 · 所有網路（LAN）';

  @override
  String get proxyUsername => '代理使用者名稱';

  @override
  String get proxyPassword => '代理密碼';

  @override
  String get proxyLoginHint => '應用程式需使用這組帳密連線到代理。兩者都留空則不需驗證。';

  @override
  String get loginBothOrNone => '請同時填寫兩項，或都留空。';

  @override
  String get proxyLogin => '代理驗證';

  @override
  String get idleSleep => '閒置多久後休眠';

  @override
  String get sleepNever => '從不';

  @override
  String sleepMinutes(int count) {
    return '$count 分鐘';
  }

  @override
  String get sleepHour => '1 小時';

  @override
  String get showPublicIp => '顯示公用 IP';

  @override
  String get speedInNotification => '在通知中顯示速度';

  @override
  String get showAppModeSwitch => '快速切換 VPN 模式';

  @override
  String get liveTraffic => '即時速度';

  @override
  String get totalTraffic => '總流量';

  @override
  String get verboseLogs => '詳細記錄';

  @override
  String get webDashboard => '網頁控制台';

  @override
  String get webDashboardOpen => '開啟';

  @override
  String get webDashboardHint => '進階設定和更多工具';

  @override
  String numberInvalid(int min, int max) {
    return '請輸入 $min 到 $max 之間的數字';
  }

  @override
  String get notifySwitchedTitle => '已切換帳號';

  @override
  String notifySwitchedBody(String name) {
    return '現在使用 $name。';
  }

  @override
  String get notifySignInTitle => '需要登入';

  @override
  String get notifySignInBody => '有帳號需要在「帳號」頁面重新登入。';

  @override
  String get navAbout => '關於';

  @override
  String get appVersionLabel => '應用程式版本';

  @override
  String get coreVersionLabel => '核心版本';

  @override
  String get checkUpdates => '檢查更新';

  @override
  String get checkingUpdates => '正在檢查…';

  @override
  String get upToDate => '已是最新版本。';

  @override
  String updateAvailable(String version) {
    return '已有新版本 $version。';
  }

  @override
  String updateRequired(String version) {
    return '請更新至 $version 版本。此更新為必要更新。';
  }

  @override
  String get download => '下載';

  @override
  String updateCheckFailed(String error) {
    return '無法檢查更新：$error';
  }

  @override
  String get updateCheckNoNetwork => '無法連線到 GitHub。請檢查網路連線後再試一次。';

  @override
  String get updateNow => '更新';

  @override
  String updateDownloading(String version) {
    return '正在下載版本 $version…';
  }

  @override
  String updateReady(String version) {
    return '版本 $version 已可安裝。';
  }

  @override
  String updateInstalling(String version) {
    return '正在安裝版本 $version，應用程式將關閉並重新開啟。';
  }

  @override
  String updateFailed(String version) {
    return '無法更新至版本 $version。';
  }

  @override
  String updateDone(String version) {
    return '已更新至版本 $version。';
  }

  @override
  String updateRolledBack(String version) {
    return '更新至版本 $version 未能完成，應用程式已恢復為先前的版本。';
  }

  @override
  String updateDenied(String version) {
    return '系統不允許應用程式替換其檔案，因此版本 $version 未安裝。請下載並手動安裝。';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS 不允許應用程式自行更新至版本 $version。請在System Settings › Privacy & Security › App Management中允許 Arman VPN，或下載新版本。';
  }

  @override
  String get repoNotSet => '尚未設定 GitHub 儲存庫。';

  @override
  String get sourceCode => '原始碼';

  @override
  String get tapToConnect => '按一下以連線';

  @override
  String get tapToDisconnect => '按一下以中斷連線';

  @override
  String get startOnBoot => '開機啟動';

  @override
  String get connectOnStartup => '開機自動連線';

  @override
  String get autostartShowsWindow => '顯示應用程式視窗';

  @override
  String get proxyServiceActive => '代理服務執行中';

  @override
  String get navHome => '首頁';

  @override
  String get groupApp => '應用程式';

  @override
  String get groupNetwork => '網路';

  @override
  String get stateOff => '未連線';

  @override
  String get tapToConnectPhone => '輕觸以連線';

  @override
  String get tapToDisconnectPhone => '輕觸以中斷連線';

  @override
  String get tapToConnectTv => '按 OK 鍵連線';

  @override
  String get tapToDisconnectTv => '按 OK 鍵中斷連線';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => '推薦位置';

  @override
  String dataLeftOf(String limit) {
    return '共 $limit';
  }

  @override
  String get homeLocation => '位置';

  @override
  String get connectedTo => '已連線到';

  @override
  String get vpnNotAllowed => 'VPN 需要您的許可。請再次輕觸按鈕並允許。';

  @override
  String get dataUsedTitle => '已用流量';

  @override
  String get monthlyData => '流量';

  @override
  String get bypassApps => '個別應用程式代理';

  @override
  String get appClipboardImport => '從剪貼簿匯入';

  @override
  String get appClipboardExport => '匯出至剪貼簿';

  @override
  String get appClipboardUnavailable => '無法存取剪貼簿。';

  @override
  String get appClipboardNoMatches => '剪貼簿中的套件名稱與任何已安裝的應用程式都不相符。';

  @override
  String get appClipboardMerge => '合併';

  @override
  String get appClipboardReplace => '取代';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '找到 $count 個相符的已安裝應用程式。要加入目前的選取清單，還是取代清單？',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已匯入 $count 個應用程式。',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已複製 $count 個套件名稱。',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => '無法連線。請檢查網路。';

  @override
  String get failUnreachable => '無法連線到 Mozilla 的伺服器。請嘗試其他網路。';

  @override
  String get failUpstreamProxy => '無法透過上游代理連線到 Mozilla。請檢查代理是否正在執行。';

  @override
  String get failInsideVpn => '此網路已經通過 VPN。請將其關閉。';

  @override
  String get failRefused => 'Mozilla 伺服器拒絕了連線。請幾分鐘後再試。';

  @override
  String get failLocationRefused => '這個國家未對您的帳號開放。請選擇其他國家。';

  @override
  String get useRecommendedLocation => '使用推薦位置';

  @override
  String exitMismatch(String exit, String chosen) {
    return '您選擇了$chosen，但您的 IP 位於$exit。';
  }

  @override
  String get failSignIn => '此帳號的登入已過期。請在「帳號」頁面重新登入。';

  @override
  String get failQuota => '本月流量已用完。請新增另一個帳號。';

  @override
  String get failNotEntitled => 'Mozilla 不允許此帳號使用 VPN。請新增另一個帳號。';

  @override
  String get failRegion => 'Mozilla 不在您所在的國家提供服務。';

  @override
  String get failServer => 'Mozilla 服務暫時發生問題。應用程式會自動重試。';

  @override
  String get failNoAccount => '沒有可用的帳號。請開啟「帳號」頁面。';

  @override
  String get failTestSite => '已連線伺服器，但網站打不開。請換個國家試試。';

  @override
  String get failOther => '無法連線。請再試一次。';

  @override
  String get failNoInternet => '無網路連線。請檢查 Wi-Fi 或行動數據。';

  @override
  String get waitingForNetwork => '正在等待網路連線…';

  @override
  String proxyStartFailed(String port) {
    return '代理無法在連接埠 $port 上啟動。請選擇其他連接埠。';
  }

  @override
  String get connectionSettings => '連線設定';

  @override
  String get appModeExclude => '排除所選應用程式';

  @override
  String get appModeInclude => '僅代理所選應用程式';

  @override
  String get appModeExcludeHint => '所選應用程式直接連線，不經過 VPN：例如會拒絕境外 IP 的銀行應用程式。';

  @override
  String get appModeIncludeHint => '只有所選應用程式經過 VPN；其他應用程式直接連線。';

  @override
  String get modeAllApps => '所有應用程式';

  @override
  String get modeAllAppsHint => '所有應用程式都經過 VPN';

  @override
  String get modeSelectedApps => '選取的應用程式';

  @override
  String get modeSelectedAppsHint => '僅選取的應用程式';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個應用程式走 VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個應用程式直連',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => '手機的所有流量都經過 VPN。';

  @override
  String fromRegionList(String region) {
    return '推薦：列於$region清單中';
  }

  @override
  String get modeProxy => '代理';

  @override
  String get connectionMode => '連線模式';

  @override
  String get modeProxyHint => '只有已設定使用代理的應用程式會經過代理。';

  @override
  String get modeSystemProxyHint => 'Windows 和大多數應用程式都會經過代理。';

  @override
  String get modeSystemProxyHintOther => '瀏覽器和大多數應用程式都會經過代理。';

  @override
  String get suggestedApps => '推薦的應用程式';

  @override
  String get showSystemApps => '顯示系統應用程式';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選取 $count 個推薦的應用程式',
      one: '已選取 1 個推薦的應用程式',
      zero: '推薦的應用程式都已選取',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => '自動';

  @override
  String get locationsSection => '位置';

  @override
  String get dnsSummaryOk => '加密 DNS 運作正常';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個網域無法解析',
      one: '1 個網域無法解析',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return '透過 $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '您網路的 DNS 對 $count 個網域回傳了過濾用的位址，本應用程式不會用它解析這些網域。',
      one: '您網路的 DNS 對 1 個網域回傳了過濾用的位址，本應用程式不會用它解析這些網域。',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => '結果：';

  @override
  String get dnsNetworkAnswer => '網路 DNS：';

  @override
  String get dnsFiltered => '已過濾';

  @override
  String get rulesSyntaxTitle => '每行一條規則';

  @override
  String get ruleDomain => '該網站及其子網域';

  @override
  String get ruleFull => '完全符合此網域';

  @override
  String get ruleKeyword => '包含此關鍵字的網域';

  @override
  String get ruleGeosite => 'Geo 檔案中某個標籤的網站';

  @override
  String get ruleGeoip => 'Geo 檔案中某個國家的位址';

  @override
  String get ruleIp => '單一 IP 或網段';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => '僅代理';

  @override
  String get noNetwork => '沒有網路連線。請開啟 Wi-Fi 或行動數據。';

  @override
  String get blockAds => '封鎖廣告';

  @override
  String systemProxyTakenBy(String address) {
    return '另一個程式將系統代理改為 $address，流量不再經過 VPN。';
  }

  @override
  String get systemProxyTakenOff => '另一個程式關閉了系統代理，流量不再經過 VPN。';

  @override
  String get setSystemProxyAgain => '重新設定';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return '$os 的所有流量都會經過 VPN。';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => '正在等待安裝 TUN 服務的許可…';

  @override
  String get tunInstallCancelled => 'TUN 模式需要一次系統管理員權限。未取得權限，模式未變更。';

  @override
  String tunInstallFailed(String error) {
    return '無法安裝 TUN 服務：$error';
  }

  @override
  String get tunStarting => '正在開啟 TUN 模式…';

  @override
  String get tunFailed => 'TUN 模式未能開啟，正在重試…';

  @override
  String get tunLost => 'TUN 模式意外停止，正在重試…';

  @override
  String get tunNotRunning => 'TUN 服務未在執行，正在重試…';

  @override
  String get tunMissing => 'TUN 服務未安裝。';

  @override
  String get tunOutdated => 'TUN 服務比此應用程式舊。請重新安裝以使用 TUN 模式。';

  @override
  String get tunAppOutdated => 'TUN 服務比此應用程式新。請更新應用程式以使用 TUN 模式。';

  @override
  String get tunBusy => '另一個 Arman VPN 副本正在使用 TUN 模式。';

  @override
  String get tunNoDriver => '系統的 TUN 驅動程式無法使用。請重新啟動電腦後再試一次。';

  @override
  String get tunInstall => '安裝';

  @override
  String get tunInstallAgain => '重新安裝';

  @override
  String get trayTunMode => 'TUN 模式（所有應用程式）';

  @override
  String get removeTunService => '移除 TUN 服務';

  @override
  String get removeTunServiceHint => '移除 TUN 模式使用的系統服務。再次選擇 TUN 時會重新安裝。';

  @override
  String get tunServiceRemoved => '已移除 TUN 服務。';

  @override
  String get tunInstallPrompt => 'Arman VPN 想要安裝 TUN 模式的服務。';

  @override
  String get tunRemovePrompt => 'Arman VPN 想要移除 TUN 模式的服務。';

  @override
  String tunRemoveFailed(String error) {
    return '無法移除 TUN 服務：$error';
  }

  @override
  String get sectionTun => 'TUN 設定';

  @override
  String get tunPrograms => '繞過 VPN 的程式';

  @override
  String get tunProgramsHint => '它們直接連線，不經過 Mozilla。僅適用於不用 VPN 也能正常運作的程式。';

  @override
  String get tunProgramsEmpty => '還沒有程式。';

  @override
  String get addProgram => '新增程式';

  @override
  String get programFiles => '程式';

  @override
  String get tunProgramAll => '全部流量直連';

  @override
  String get tunProgramAllHint => '整個程式直接連線。';

  @override
  String get tunProgramUdp => '僅 UDP 直連';

  @override
  String get tunProgramUdpHint => '僅其 UDP 直接連線；其餘流量經過 VPN。';

  @override
  String get udpNoticeSetting => 'UDP 被封鎖時提示';

  @override
  String udpNoticeBody(String program) {
    return '$program 的 UDP 流量無法經過 VPN。';
  }

  @override
  String upstreamLoopBody(String address) {
    return '上游代理 $address 在這台電腦上，但找不到它的程式。請把它加入「繞過 VPN 的程式」（設定，TUN），否則它的連線會循環回到 VPN。';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return '上游代理 $address 在這台電腦上，在 TUN 模式下它的連線會循環回到 VPN。請使用系統代理模式，或其他裝置上的代理。';
  }

  @override
  String get dontShowAgain => '不再顯示';

  @override
  String get addRunningProgram => '從正在執行的程式中選擇';

  @override
  String get addProgramFile => '選擇檔案…';

  @override
  String get addProgramName => '輸入名稱…';

  @override
  String get programNameHint =>
      '程式的檔案名稱，例如 steam.exe；* 代表任意文字（steam* 即 Steam 的所有程式）。';

  @override
  String get runningProgramsEmpty => '沒有其他正在執行的程式。';

  @override
  String get tabLog => '記錄';

  @override
  String get tabConnections => '連線';

  @override
  String get connectionsEmpty => '尚無連線。';

  @override
  String connectionsOpen(int count) {
    return '$count 個開啟';
  }

  @override
  String get connTime => '時間';

  @override
  String get connRoute => '規則';

  @override
  String get connDestination => '目標';

  @override
  String get connInbound => '入站';

  @override
  String get connProtocol => '協定';

  @override
  String get connColumns => '欄';

  @override
  String get connTraffic => '流量';

  @override
  String get connDuration => '時長';

  @override
  String get connRouteVpn => '代理';

  @override
  String get connRouteDirect => '直連';

  @override
  String get connRouteBlocked => '已封鎖';

  @override
  String get connRoutePort => '連接埠被拒';

  @override
  String get connRouteFailed => '失敗';

  @override
  String get testRelay => '測試中繼狀態';

  @override
  String get relayTestTitle => '中繼狀態測試';

  @override
  String get relayTestHint => '僅檢查中繼，不向 Mozilla 傳送請求或帳戶資訊。';

  @override
  String get relayTestPassed => '中繼已就緒';

  @override
  String get relayTestFailed => '無法確認中繼狀態';

  @override
  String get relayTestCopy => '複製報告';

  @override
  String get relayTestInterrupted => '測試在收到完整結果前結束。';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint => '當您的網路封鎖 Mozilla 時，連線將經由 Cloudflare 的 WARP。';

  @override
  String get warpUnavailable => '此版本不包含 WARP。';

  @override
  String get warpServer => 'WARP 伺服器';

  @override
  String get warpSitesSee => '網站看到的';

  @override
  String get warpLog => 'WARP 記錄';

  @override
  String get warpHelped => '已透過 WARP 連線';

  @override
  String get warpNetwork => '您的網路';

  @override
  String get warpTest => '測試 WARP';

  @override
  String get warpTesting => '正在測試…';

  @override
  String get warpTestFailed => '不可用';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'WARP 自身的出口';

  @override
  String get warpLogCopy => '複製記錄';

  @override
  String get warpLogClear => '清除記錄';

  @override
  String get warpPath => '連線路徑';

  @override
  String get warpOnlyWarnTitle => '僅使用 WARP？';

  @override
  String get warpOnlyWarn => '將不使用 Mozilla，所有連線都經過 WARP。確定嗎？';

  @override
  String get warpOnlyConfirm => '開啟';

  @override
  String get warpAdvanced => 'WARP 設定';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => '請輸入網域，例如 chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid => '請輸入 IP 和連接埠，例如 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => '建議名稱';

  @override
  String get warpSniInUse => '正在使用';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => '576 到 1500 之間的數字';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => '僅限 HTTP/3';

  @override
  String get warpServices => '經 WARP 的應用程式';

  @override
  String get warpServicesHint =>
      '你在這裡選取或新增的一切都經 WARP 而不是 Mozilla。WARP 未連線時，經 Mozilla。';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => '其他網站';

  @override
  String get warpRulesHint => '網域或 IP，每行一個';

  @override
  String get warpOtherPorts => 'Mozilla 不支援的連接埠';

  @override
  String get warpOtherPortsHint => '這些連接埠上的 TCP 和 UDP 流量經 WARP。';

  @override
  String get failWarp => 'WARP 正在尋找連線途徑。請稍候。';

  @override
  String get upstreamProxyTest => '測試';

  @override
  String get upstreamProxyWorks => '代理可用';

  @override
  String get upstreamProxyNoAnswer => '透過此代理沒有收到任何回應。請檢查位址、連接埠和登入資訊。';

  @override
  String get warpMode => 'WARP 模式';

  @override
  String get warpModeAuto => '自動';

  @override
  String get warpModeAutoHint => '先直接連線 Mozilla，不行再透過 WARP。';

  @override
  String get warpModeAlways => '始終透過 WARP';

  @override
  String get warpModeAlwaysHint => '與 Mozilla 的連線始終經過 WARP。';

  @override
  String get warpModeOnly => '僅 WARP';

  @override
  String get warpModeOnlyHint => '跳過 Mozilla，所有流量都經過 WARP。';

  @override
  String get warpModeOff => '關閉';

  @override
  String get warpModeOffHint => '不使用 WARP。';

  @override
  String get failWarpGaveUp => 'WARP 無法連線。請重試。';

  @override
  String get resetSettings => '重設設定';

  @override
  String get resetSettingsText => '確定要恢復為預設設定嗎？';

  @override
  String get reset => '重設';

  @override
  String get resetSettingsDone => '設定已重設';
}
