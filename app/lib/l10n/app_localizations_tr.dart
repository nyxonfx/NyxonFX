// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Genel bakış';

  @override
  String get navAccounts => 'Hesaplar';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get stateConnected => 'Bağlı';

  @override
  String get stateConnecting => 'Bağlanıyor…';

  @override
  String get stateWaiting => 'Beklemede';

  @override
  String get waitingForAccount =>
      'Bağlanmak için Hesaplar sayfasından bir Firefox Account ekleyin.';

  @override
  String get waitingForEnabledAccount =>
      'Tüm hesaplar kapalı. Hesaplar sayfasından birini açın.';

  @override
  String get stateError => 'Hata';

  @override
  String get stateUnknown => 'Bilinmiyor';

  @override
  String get restartProxy => 'Proxy\'yi yeniden başlat';

  @override
  String copied(String value) {
    return '$value kopyalandı';
  }

  @override
  String get activeAccount => 'Etkin hesap';

  @override
  String get noActiveAccount => 'Etkin hesap yok';

  @override
  String get quotaNotRead => 'Kota bilgisi henüz alınmadı';

  @override
  String get unlimited => 'Sınırsız';

  @override
  String usedOf(String used, String limit) {
    return '$used / $limit kullanıldı';
  }

  @override
  String resets(String date) {
    return '$date tarihinde sıfırlanır';
  }

  @override
  String switchAt(int percent) {
    return 'Kota %$percent dolunca hesap değişir';
  }

  @override
  String get publicIp => 'Genel IP';

  @override
  String get testConnection => 'Bağlantıyı test et';

  @override
  String get testing => 'Test ediliyor…';

  @override
  String get testFailed => 'Başarısız';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'az önce';

  @override
  String minutesAgo(int n) {
    return '$n dk önce';
  }

  @override
  String hoursAgo(int n) {
    return '$n sa önce';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'saat $time';
  }

  @override
  String durationDays(int d, int h) {
    return '${d}g ${h}sa';
  }

  @override
  String durationHours(int h, int m) {
    return '${h}sa ${m}dk';
  }

  @override
  String durationMinutes(int m, int s) {
    return '${m}dk ${s}sn';
  }

  @override
  String durationSeconds(int s) {
    return '${s}sn';
  }

  @override
  String accountsGuide(String size) {
    return 'Her Firefox Account\'un ayda $size kotası var. Birden fazla hesap ekleyebilirsiniz: biri bitince uygulama kendiliğinden sıradakine geçer.';
  }

  @override
  String get accountsGuideUnlimited =>
      'Firefox hesaplarında şu anda sınırsız veri var.';

  @override
  String accountsOrderNote(int percent) {
    return 'Bu listedeki sırayla: her biri %$percent oranına kadar, sonuncusu verisi bitene kadar.';
  }

  @override
  String get addAccount => 'Hesap ekle';

  @override
  String lowQuotaNotice(String size) {
    return 'Bu hesabın kotası bitmek üzere. Bir hesap daha ekleyerek $size daha kazanın.';
  }

  @override
  String get noAccounts => 'Henüz hesap yok';

  @override
  String get noAccountsHint => 'Bağlanmak için bir Firefox Account ekleyin.';

  @override
  String get delayTestFailed =>
      'Sunucuların gecikmesi ölçülemedi. İnternetinizi kontrol edin.';

  @override
  String get delayFromLastTest => 'Önceki testten';

  @override
  String get createAccountTitle => 'Firefox Account\'unuz yok mu?';

  @override
  String get createAccountHint =>
      'accounts.firefox.com adresinden ücretsiz bir hesap oluşturun, ardından buraya dönüp Hesap ekle\'ye basın.';

  @override
  String get moveUp => 'Yukarı taşı';

  @override
  String get moveDown => 'Aşağı taşı';

  @override
  String get statusActive => 'Kullanımda';

  @override
  String get statusReady => 'Hazır';

  @override
  String get statusNeedsSignIn => 'Oturum açılmalı';

  @override
  String get statusRefused => 'Reddedildi';

  @override
  String get statusReserved => 'Yedekte';

  @override
  String get statusUnavailable => 'Kullanılamıyor';

  @override
  String statusUnavailableUntil(String date) {
    return '$date tarihine kadar kullanılamaz';
  }

  @override
  String get statusDisabled => 'Devre dışı';

  @override
  String get statusEnabled => 'Etkin';

  @override
  String get useNow => 'Şimdi kullan';

  @override
  String get signInAgain => 'Yeniden oturum aç';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Bu hesap verisinin %$percent kadarını kullandı; sıradaki hesap devreye girdi.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Bu ayın kotası bitti; aylık sıfırlamadan sonra yeniden kullanılır.';

  @override
  String get reasonSignInRequired =>
      'Bu hesabı kullanmak için yeniden giriş yapın.';

  @override
  String get reasonSignInConfirm =>
      'Mozilla girişin onaylanmasını istiyor: «Yeniden oturum aç» düğmesine basın (yalnızca kod gerekir).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Otomatik giriş başarısız oldu ($detail). Yeniden giriş yapın.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'Son otomatik giriş kısa süre sonra çalışmayı bıraktı; sonraki deneme $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Otomatik giriş tamamlanamadı ($detail); $time saatinde yeniden denenecek.';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla bu hesabı kabul etmedi. Hesaba yeniden giriş yapın; yine reddedilirse Mozilla bu hesaba VPN vermiyor demektir (genellikle geçici e-postalı hesaplar), başka bir hesap ekleyin.';

  @override
  String get more => 'Daha fazla';

  @override
  String get refreshQuota => 'Kotayı yenile';

  @override
  String get remove => 'Kaldır';

  @override
  String get removeTitle => 'Hesap kaldırılsın mı?';

  @override
  String removeBody(String name) {
    return '$name ve kayıtlı oturumu bu bilgisayardan kaldırılacak. Daha sonra yeniden ekleyebilirsiniz.';
  }

  @override
  String get unlimitedQuota => 'Sınırsız kota';

  @override
  String get signInTitle => 'Oturum aç';

  @override
  String get signInIntro => 'Bir Firefox Account ile oturum açın.';

  @override
  String get email => 'E-posta';

  @override
  String get emailInvalid => 'Hesabın e-posta adresini girin';

  @override
  String get password => 'Parola';

  @override
  String get passwordEmpty => 'Parolayı girin';

  @override
  String get show => 'Göster';

  @override
  String get hide => 'Gizle';

  @override
  String get signIn => 'Oturum aç';

  @override
  String get continueLabel => 'Devam';

  @override
  String get done => 'Tamam';

  @override
  String get close => 'Kapat';

  @override
  String get noBrowserTitle => 'Bu cihazda tarayıcı yok';

  @override
  String get noBrowserText =>
      'Bu adresi telefonunuzda veya bilgisayarınızda açın:';

  @override
  String get cancel => 'İptal';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get signingIn => 'Oturum açılıyor…';

  @override
  String get accountReady => 'Hesap hazır';

  @override
  String get accountReadyHint => 'Hesap sırasının sonuna eklendi.';

  @override
  String get captchaLabel => 'Resimdeki karakterler';

  @override
  String get codeLabel => 'Kod';

  @override
  String get captchaBroken => 'CAPTCHA resmi gösterilemedi.';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla, $email adresine bir kod gönderdi. Kodu buraya girin.';
  }

  @override
  String get stepTotp => 'Kimlik doğrulama uygulamanızdaki kodu girin.';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla bu oturum açma girişimini olağan dışı buldu ve $email adresine bir engel kaldırma kodu gönderdi. Kodu buraya girin.';
  }

  @override
  String get stepCaptcha => 'Resimdeki karakterleri yazın.';

  @override
  String stepEmailLink(String email) {
    return 'Mozilla\'nın $email adresine gönderdiği onay bağlantısını açın. İşlem kendiliğinden devam eder.';
  }

  @override
  String get signInFailed => 'Hesap eklenmedi.';

  @override
  String get signInCancelled => 'Oturum açma iptal edildi.';

  @override
  String get signInNoAccount => 'Bu e-postayla bir Firefox Account yok.';

  @override
  String get signInNoAccountHint =>
      'E-postayı kontrol edin ya da bu e-postayla Mozilla\'nın sitesinde ücretsiz bir Firefox Account oluşturun, gelen kutunuzdan onaylayın ve buraya ekleyin.';

  @override
  String get createAccountButton => 'Firefox Account oluştur';

  @override
  String get signInWrongPassword => 'Parola yanlış.';

  @override
  String get signInNoPassword =>
      'Bu hesabın parolası yok: Google veya Apple ile oturum açılarak oluşturulmuş. Bir parola belirleyin, ardından onunla burada oturum açın.';

  @override
  String get setPasswordButton => 'Parola belirle';

  @override
  String get signInTooManyAttempts =>
      'Çok fazla deneme yapıldı. Biraz bekleyip yeniden deneyin.';

  @override
  String get signInUnblockRejected =>
      'Engel kaldırma kodu kabul edilmedi. Mozilla\'nın son e-postasındaki kodu kullanın.';

  @override
  String get signInWrongCode =>
      'Kod yanlış veya süresi dolmuş. Mozilla\'nın son e-postasındaki kodu kullanın; yeni kod gönderilince eskisi çalışmaz.';

  @override
  String get signInWrongTotp =>
      'Kod yanlış. Kimlik doğrulama uygulamasının şu an gösterdiği kodu girin.';

  @override
  String get signInTooManyCodes =>
      'Çok fazla yanlış kod girildi. Oturum açmaya baştan başlayın.';

  @override
  String get signInTimedOut => 'Oturum açma çok uzun sürdü. Yeniden başlayın.';

  @override
  String get signInNetwork =>
      'Mozilla\'ya ulaşılamadı. İnternetinizi kontrol edip yeniden deneyin.';

  @override
  String get signInDns =>
      'DNS yanıt vermedi. Ayarlarda sistem DNS\'ini açın veya ayarları sıfırlayın.';

  @override
  String get coreConnecting => 'Çekirdeğe bağlanılıyor…';

  @override
  String get coreLost => 'Çekirdekle bağlantı koptu. Yeniden deneniyor…';

  @override
  String get cantReachCore => 'Çekirdeğe ulaşılamıyor';

  @override
  String get startingCore => 'Çekirdek başlatılıyor…';

  @override
  String get retry => 'Yeniden dene';

  @override
  String errNoCore(String path) {
    return 'Çekirdek programı uygulamanın yanında bulunamadı ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'Çekirdek durdu: $detail';
  }

  @override
  String get errNotAnswering => 'Çekirdek yanıt vermiyor.';

  @override
  String get errRefused =>
      'Çekirdek uygulamayı reddetti; başka bir kopyaya ait olabilir.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsNoMatch => 'Sonuç yok';

  @override
  String get sectionGeneral => 'Genel';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Sistem varsayılanı';

  @override
  String get theme => 'Tema';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get closeBehavior => 'Pencere kapatılırken';

  @override
  String get closeAsk => 'Her seferinde sor';

  @override
  String get closeTray => 'Sistem tepsisine küçült';

  @override
  String get closeQuit => 'Uygulamadan çık';

  @override
  String get sectionConnection => 'Bağlantı';

  @override
  String get localProxy => 'Yerel proxy';

  @override
  String get systemProxy => 'Sistem proxy\'si';

  @override
  String get sectionRouting => 'Yönlendirme';

  @override
  String get routingDirect => 'Yerel siteler için doğrudan bağlantı';

  @override
  String get routingDirectHint =>
      'Seçilen ülkenin siteleri ve IP\'leri VPN kullanmadan açılır: daha hızlı yüklenir ve kotanızı harcamaz.';

  @override
  String get region => 'Ülke';

  @override
  String get regionIr => 'İran';

  @override
  String get regionCn => 'Çin';

  @override
  String get regionRu => 'Rusya';

  @override
  String get regionAf => 'Afganistan';

  @override
  String get regionTr => 'Türkiye';

  @override
  String get regionId => 'Endonezya';

  @override
  String get regionBr => 'Brezilya';

  @override
  String get regionNone => 'Hiçbiri';

  @override
  String get saved => 'Kaydedildi';

  @override
  String get dataFolder => 'Veri klasörü';

  @override
  String get openFolder => 'Klasörü aç';

  @override
  String get unofficialNote =>
      'Resmî olmayan istemci. Mozilla ile bir ilişkisi yoktur.';

  @override
  String get closeTitle => 'Pencere kapatılsın mı?';

  @override
  String get closeBody =>
      'Tepsiye küçültülünce VPN bağlı kalır. Çıkarsanız bağlantı kesilir.';

  @override
  String get rememberChoice => 'Seçimimi hatırla';

  @override
  String get minimizeToTray => 'Tepsiye küçült';

  @override
  String get quit => 'Çık';

  @override
  String get trayOpen => 'Aç';

  @override
  String get trayQuit => 'Çık';

  @override
  String get trayProxyOnly => 'Yalnızca proxy hizmeti';

  @override
  String get traySetSystemProxy => 'Sistem proxy\'sini ayarla';

  @override
  String errPortInUse(String port) {
    return '$port portu başka bir program tarafından kullanılıyor, bu yüzden uygulama çekirdeğine ulaşamıyor.';
  }

  @override
  String proxyPortInUse(String port) {
    return '$port portu başka bir program tarafından kullanılıyor, bu yüzden proxy başlatılamıyor.';
  }

  @override
  String get changePort => 'Portu değiştir';

  @override
  String get portDialogTitle => 'Port seçin';

  @override
  String portDialogBody(String port) {
    return '$port portu kullanımda. Aşağıda boş bir port önerildi; isterseniz başka bir port yazabilirsiniz.';
  }

  @override
  String get portChangeBody =>
      'Uygulamalar bu porta bağlanır. 1024 ile 65535 arasında bir port seçin.';

  @override
  String get portLabel => 'Port';

  @override
  String get portInvalid => '1024 ile 65535 arasında bir port girin';

  @override
  String get portBusy => 'Bu port da kullanımda';

  @override
  String get portInUse => 'Bu portu başka bir program kullanıyor';

  @override
  String get save => 'Kaydet';

  @override
  String get proxyPort => 'Proxy portu';

  @override
  String get appPort => 'Uygulama portu';

  @override
  String get welcomeTitle => 'Hoş geldiniz';

  @override
  String get welcomeBody =>
      'Dilinizi ve ülkenizi seçin. Ülkenizin siteleri VPN olmadan doğrudan açılır; böylece daha hızlı yüklenir ve kotanızı harcamaz.';

  @override
  String get start => 'Başla';

  @override
  String routingSuggestTitle(String country) {
    return '$country siteleri doğrudan açılsın mı?';
  }

  @override
  String routingSuggestBody(String country) {
    return '$country siteleri ve IP\'leri VPN olmadan doğrudan açılır. Bunu Yönlendirme bölümünden değiştirebilirsiniz.';
  }

  @override
  String get yes => 'Evet';

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get navServers => 'Sunucular';

  @override
  String get navLogs => 'Günlükler';

  @override
  String get realDelay => 'Gerçek gecikme';

  @override
  String noticePort(String port) {
    return 'Mozilla\'nın proxy\'si $port portuna bağlanmaz. Yalnızca 80, 443, 8080 ve 8443 portları VPN üzerinden geçer.';
  }

  @override
  String get noticeCommand => 'Bu bağlantı türü VPN\'de desteklenmiyor.';

  @override
  String noticeTimes(int count, String time) {
    return '$count kez, son: $time';
  }

  @override
  String get dismiss => 'Kapat';

  @override
  String get modeRecommended => 'Önerilen';

  @override
  String get modeFastest => 'En hızlı';

  @override
  String get modeRecommendedHint => 'Konumu Mozilla sizin için seçer.';

  @override
  String get modeFastestHint => 'Her bağlantıda en düşük gecikmeli konum.';

  @override
  String get testDelay => 'Gerçek gecikmeyi test et';

  @override
  String get testingDelay => 'Test ediliyor… bu bir dakika sürebilir';

  @override
  String get search => 'Ara';

  @override
  String get noAnswer => 'Yanıt yok';

  @override
  String get noLocationAnswered =>
      'Hiçbir sunucu yanıt vermedi; sunucular bu internette engelli. Uygulamanın onun üzerinden test etmesi için Ayarlar\'da WARP\'ı açın.';

  @override
  String get noLocationAnsweredWarp =>
      'Hiçbir sunucu yanıt vermedi, WARP üzerinden bile. Başka bir internet deneyin.';

  @override
  String get noLocationAnsweredPlain =>
      'Hiçbir sunucu yanıt vermedi. Başka bir internet deneyin.';

  @override
  String get noLocationAnsweredWarpLater =>
      'Hiçbir sunucu yanıt vermedi. WARP hâlâ bir yol arıyor; biraz sonra yeniden test edin.';

  @override
  String get dataUsage => 'Veri kullanımı';

  @override
  String get usageToday => 'Bugün';

  @override
  String get usageYesterday => 'Dün';

  @override
  String get usageNone => 'Henüz kullanım yok.';

  @override
  String get usageDown => 'İndirme';

  @override
  String get usageUp => 'Yükleme';

  @override
  String get usageVpn => 'VPN trafiği';

  @override
  String get usageDirect => 'Doğrudan trafik';

  @override
  String get usageReset => 'Veri kullanımını sıfırla';

  @override
  String get usageResetTitle => 'Veri kullanımını sıfırla';

  @override
  String get usageResetBody =>
      'Tüm günlerin kullanım istatistikleri silinecek ve bu geri alınamaz.';

  @override
  String get usageResetConfirm => 'Sıfırla';

  @override
  String get usageTotal => 'Toplam';

  @override
  String get usageAll => 'Tümü';

  @override
  String get usageWeek => 'Son 7 gün';

  @override
  String get usageMonth => 'Son 30 gün';

  @override
  String usagePage(int page, int pages) {
    return 'Sayfa $page / $pages';
  }

  @override
  String get usageNewer => 'Daha yeni günler';

  @override
  String get usageOlder => 'Daha eski günler';

  @override
  String delayProgress(int done, int total) {
    return '$total konumdan $done tanesi test edildi';
  }

  @override
  String get stopDelayTest => 'Durdur';

  @override
  String testedAgo(String ago) {
    return '$ago test edildi';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$total konumdan $answered tanesi yanıt verdi';
  }

  @override
  String get noServers =>
      'Henüz sunucu yok. Çekirdek Mozilla\'ya ulaşınca burada görünür.';

  @override
  String get levelAll => 'Tümü';

  @override
  String get filter => 'Filtre';

  @override
  String get follow => 'Otomatik kaydır';

  @override
  String get clear => 'Temizle';

  @override
  String get copyAll => 'Kopyala';

  @override
  String get logsCopied => 'Günlükler kopyalandı';

  @override
  String get noLogs => 'Henüz günlük satırı yok.';

  @override
  String get sectionAccounts => 'Otomatik hesap değiştirme';

  @override
  String get switchThreshold => 'Hesap değiştirme eşiği';

  @override
  String get switchThresholdHint =>
      'Kotanın bu kadarı dolunca sıradaki hesaba geçilir.';

  @override
  String get signInMethod => 'Giriş yöntemi';

  @override
  String get signInMethodBrowser => 'Tarayıcıyla giriş';

  @override
  String get signInMethodApi => 'Doğrudan giriş';

  @override
  String get browserSignInBroken => 'Giriş sayfası açılamadı.';

  @override
  String get browserSignInBlocked =>
      'Mozilla, hesabı eklemenin son adımını tamamlamadı (HTTP 406).';

  @override
  String get browserSignInFallback => 'E-posta ve parola ile giriş';

  @override
  String get backupExport => 'Yedeği kaydet';

  @override
  String get backupImport => 'Yedeği içe aktar';

  @override
  String backupSaved(String name) {
    return 'Kaydedildi: $name';
  }

  @override
  String get backupImportTitle => 'Bu hesaplar eklensin mi?';

  @override
  String get backupAccountExists => 'Zaten ekli; oturumu dosyadan alınacak';

  @override
  String get backupImportAction => 'Ekle';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hesap eklendi',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS sunucuları';

  @override
  String get dnsSystem => 'Sistem';

  @override
  String get dnsAuto => 'Otomatik (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Özel';

  @override
  String get dnsCustomHint =>
      'Her satıra bir tane: https://…/dns-query, tls://… veya bir IP adresi.';

  @override
  String get dnsFallback => 'Gerekirse sistem DNS\'ine geri dön';

  @override
  String get testDns => 'DNS\'i test et';

  @override
  String get transport => 'Protokol';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP sürümü';

  @override
  String get ipVersionAuto => 'Otomatik (önce IPv4, sonra IPv6)';

  @override
  String get ipVersionDual => 'İkisi birden (dual-stack)';

  @override
  String get ipVersionV6First => 'Önce IPv6, sonra IPv4';

  @override
  String get ipVersionV4 => 'Yalnızca IPv4';

  @override
  String get ipVersionV6 => 'Yalnızca IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'VPN arayüzünün paket boyutu, 1280 ile 9000 arası. Boş: otomatik.';

  @override
  String get tunMtuInvalid => '1280 ile 9000 arası bir sayı ya da boş';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Doğrudan';

  @override
  String get directRulesHint =>
      'Bu listedeki siteler ve adresler VPN olmadan, doğrudan kendi internetinizle açılır.';

  @override
  String get restoreRegionRules => 'Ülke kurallarını geri yükle';

  @override
  String get blockRules => 'Engelle';

  @override
  String get blockRulesHint =>
      'Bu listedeki siteler ve adresler engellenir: örneğin reklamlar ya da hiç açılmasını istemediğiniz siteler.';

  @override
  String get proxyRules => 'Her zaman proxy üzerinden';

  @override
  String get proxyRulesHint =>
      'Bu listedeki siteler ve adresler, Doğrudan veya Engelle listesinde de olsalar her zaman proxy üzerinden gider.';

  @override
  String get rulesTitle => 'Kurallar';

  @override
  String get ruleSyntaxTitle => 'Kural nasıl yazılır';

  @override
  String get resolveDomains => 'IP kurallarını alan adlarına da uygula';

  @override
  String get routingLists => 'Geo dosyaları';

  @override
  String routingMissingTags(String rules) {
    return 'Listelerde böyle bir etiket olmadığı için atlandı: $rules. Başka bir liste kaynağında olabilir.';
  }

  @override
  String get listSourceNoIranTitle => 'Bu listeler İran için eksik';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source İran sitelerinin listesini içermiyor, bu yüzden bu siteler VPN üzerinden gider. İran için $better daha iyi.';
  }

  @override
  String get listSourceNoIranConfirm => 'Yine de kullan';

  @override
  String get listSource => 'Liste kaynağı';

  @override
  String get listSourceCustom => 'Elle ayarlandı';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Güncellendi: $ago';
  }

  @override
  String get updateLists => 'Geo dosyalarını güncelle';

  @override
  String get listsUpdated => 'Geo dosyaları güncellendi.';

  @override
  String get testDestination => 'Bir sitenin rotasını test et';

  @override
  String get destinationHint => 'Alan adı, IP adresi veya URL';

  @override
  String get check => 'Kontrol et';

  @override
  String get routeDirect => 'Doğrudan gider';

  @override
  String get routeProxy => 'VPN üzerinden gider';

  @override
  String get routeBlock => 'Engellendi';

  @override
  String ruleMatched(String rule) {
    return 'Kural: $rule';
  }

  @override
  String get portRefusedNote => 'Mozilla\'nın proxy\'si bu porta bağlanmaz.';

  @override
  String get sectionAdvanced => 'Gelişmiş';

  @override
  String get tlsFragment => 'TLS parçalama';

  @override
  String get tlsFragmentAuto => 'Otomatik';

  @override
  String get tlsFragmentAutoHint =>
      'Normal bağlantı kurulamazsa diğer yöntemleri dener.';

  @override
  String get tlsFragmentOff => 'Kapalı';

  @override
  String get tlsFragmentFirstByte => 'İlk bayt';

  @override
  String get tlsFragmentSni => 'Sunucu adı (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'TLS başlığını ilk baytta böler (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Sunucu adını (SNI) birkaç TCP paketine böler';

  @override
  String get tlsFragmentRecord => 'TLS kaydı';

  @override
  String get tlsFragmentRecordHint =>
      'Sunucu adını (SNI) iki TLS kaydına böler';

  @override
  String get tlsFragmentOffHint => 'Normal TLS bağlantısı';

  @override
  String get sectionBypass => 'Mozilla engelliyse';

  @override
  String get sharedRelay => 'Paylaşılan aktarıcı';

  @override
  String get sharedRelayHint =>
      'Mozilla bölgenizi engellerse uygulamanın paylaşılan aktarıcılarını kullanın. Etkin kişisel aktarıcı önceliklidir.';

  @override
  String get personalRelay => 'Kişisel aktarıcı';

  @override
  String get apiRelay => 'Aktarma sunucusu';

  @override
  String get apiRelayUse => 'Aktarma sunucusunu kullan';

  @override
  String get apiRelayHint =>
      'Kendi Cloudflare Worker\'ınız veya kendi barındırmanızdaki relay.php.\nYalnızca Mozilla doğrudan yanıt vermediğinde kullanılır: ondan giriş, hesaplar ve sunucu listesi geçer, VPN trafiği geçmez.';

  @override
  String get upstreamProxy => 'Üst proxy';

  @override
  String get upstreamProxyOn => 'Üst proxy açık';

  @override
  String get upstreamProxyAddress => 'Proxy adresi';

  @override
  String get upstreamProxyPort => 'Port';

  @override
  String get upstreamProxyHint =>
      'Mozilla bağlantısı bu proxy üzerinden geçer; Mozilla\'yı engelleyen veya yavaşlatan ağlar için.\nProxy bu cihazda çalışıyorsa onu VPN dışında bırakın.';

  @override
  String get upstreamProxyInvalid => 'Proxy adresini girin, örneğin 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => '1 ile 65535 arasında bir port girin.';

  @override
  String get upstreamProxyOwn =>
      'Bu, uygulamanın kendi proxy\'si. Başka bir tane girin.';

  @override
  String get apiRelayInvalid => 'https:// adresi olmalıdır.';

  @override
  String get listenAddress => 'Proxy erişimi';

  @override
  String get listenLocal => '127.0.0.1 · yalnızca bu cihaz';

  @override
  String get listenAll => '0.0.0.0 · tüm ağlar (LAN)';

  @override
  String get proxyUsername => 'Proxy kullanıcı adı';

  @override
  String get proxyPassword => 'Proxy parolası';

  @override
  String get proxyLoginHint =>
      'Uygulamalar bu bilgilerle bağlanmalıdır. Parolasız kullanım için ikisini de boş bırakın.';

  @override
  String get loginBothOrNone =>
      'İkisini de doldurun ya da ikisini de boş bırakın.';

  @override
  String get proxyLogin => 'Proxy kullanıcı adı ve parolası';

  @override
  String get idleSleep => 'Boşta kalınca uykuya geç';

  @override
  String get sleepNever => 'Asla';

  @override
  String sleepMinutes(int count) {
    return '$count dakika';
  }

  @override
  String get sleepHour => '1 saat';

  @override
  String get showPublicIp => 'Genel IP\'yi göster';

  @override
  String get speedInNotification => 'Bildirimde hızı göster';

  @override
  String get showAppModeSwitch => 'Hızlı VPN modu değiştirme';

  @override
  String get liveTraffic => 'Anlık hız';

  @override
  String get totalTraffic => 'Toplam trafik';

  @override
  String get verboseLogs => 'Ayrıntılı günlükler';

  @override
  String get webDashboard => 'Web paneli';

  @override
  String get webDashboardOpen => 'Aç';

  @override
  String get webDashboardHint => 'Gelişmiş ayarlar ve daha fazla araç';

  @override
  String numberInvalid(int min, int max) {
    return '$min ile $max arasında bir sayı girin';
  }

  @override
  String get notifySwitchedTitle => 'Hesap değiştirildi';

  @override
  String notifySwitchedBody(String name) {
    return 'Şu an $name kullanılıyor.';
  }

  @override
  String get notifySignInTitle => 'Oturum açmanız gerekiyor';

  @override
  String get notifySignInBody =>
      'Hesaplar sayfasından bir hesapta yeniden oturum açın.';

  @override
  String get navAbout => 'Hakkında';

  @override
  String get appVersionLabel => 'Uygulama sürümü';

  @override
  String get coreVersionLabel => 'Çekirdek sürümü';

  @override
  String get checkUpdates => 'Güncellemeleri kontrol et';

  @override
  String get checkingUpdates => 'Kontrol ediliyor…';

  @override
  String get upToDate => 'En son sürümü kullanıyorsunuz.';

  @override
  String updateAvailable(String version) {
    return '$version sürümü mevcut.';
  }

  @override
  String updateRequired(String version) {
    return 'Lütfen $version sürümüne güncelleyin. Bu güncelleme gereklidir.';
  }

  @override
  String get download => 'İndir';

  @override
  String updateCheckFailed(String error) {
    return 'Güncellemeler kontrol edilemedi: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'GitHub\'a ulaşılamadı. İnternet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get updateNow => 'Güncelle';

  @override
  String updateDownloading(String version) {
    return '$version sürümü indiriliyor…';
  }

  @override
  String updateReady(String version) {
    return '$version sürümü kurulmaya hazır.';
  }

  @override
  String updateInstalling(String version) {
    return '$version sürümü kuruluyor. Uygulama kapanıp yeniden açılacak.';
  }

  @override
  String updateFailed(String version) {
    return '$version sürümüne güncellenemedi.';
  }

  @override
  String updateDone(String version) {
    return '$version sürümüne güncellendi.';
  }

  @override
  String updateRolledBack(String version) {
    return '$version sürümüne güncelleme tamamlanmadı, bu yüzden uygulama önceki sürüme döndü.';
  }

  @override
  String updateDenied(String version) {
    return 'Sistem uygulamanın dosyalarını değiştirmesine izin vermedi, bu yüzden $version sürümü kurulmadı. İndirip elle kurun.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS uygulamanın kendini $version sürümüne güncellemesine izin vermedi. System Settings › Privacy & Security › App Management bölümünde Arman VPN\'e izin verin veya yeni sürümü indirin.';
  }

  @override
  String get repoNotSet => 'GitHub deposu henüz ayarlanmadı.';

  @override
  String get sourceCode => 'Kaynak kodu';

  @override
  String get tapToConnect => 'Bağlanmak için tıklayın';

  @override
  String get tapToDisconnect => 'Bağlantıyı kesmek için tıklayın';

  @override
  String get startOnBoot => 'Açılışta başlat';

  @override
  String get connectOnStartup => 'Açılışta bağlan';

  @override
  String get autostartShowsWindow => 'Uygulama penceresini göster';

  @override
  String get proxyServiceActive => 'Proxy hizmeti etkin';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get groupApp => 'Uygulama';

  @override
  String get groupNetwork => 'Ağ';

  @override
  String get stateOff => 'Bağlı değil';

  @override
  String get tapToConnectPhone => 'Bağlanmak için dokunun';

  @override
  String get tapToDisconnectPhone => 'Bağlantıyı kesmek için dokunun';

  @override
  String get tapToConnectTv => 'Bağlanmak için OK tuşuna basın';

  @override
  String get tapToDisconnectTv => 'Bağlantıyı kesmek için OK tuşuna basın';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Önerilen konum';

  @override
  String dataLeftOf(String limit) {
    return '/ $limit';
  }

  @override
  String get homeLocation => 'Konum';

  @override
  String get connectedTo => 'Bağlı konum';

  @override
  String get vpnNotAllowed =>
      'VPN için izniniz gerekiyor. Düğmeye tekrar dokunun ve izin verin.';

  @override
  String get dataUsedTitle => 'Kullanılan veri';

  @override
  String get monthlyData => 'Veri';

  @override
  String get bypassApps => 'Uygulama bazlı proxy';

  @override
  String get appClipboardImport => 'Panodan içe aktar';

  @override
  String get appClipboardExport => 'Panoya aktar';

  @override
  String get appClipboardUnavailable => 'Panoya erişilemedi.';

  @override
  String get appClipboardNoMatches =>
      'Panodaki paket adlarıyla eşleşen yüklü uygulama yok.';

  @override
  String get appClipboardMerge => 'Birleştir';

  @override
  String get appClipboardReplace => 'Değiştir';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count yüklü uygulama eşleşti. Eşleşmeler mevcut seçime eklensin mi, yoksa seçimin yerini mi alsın?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uygulama içe aktarıldı.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paket adı kopyalandı.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'Bağlanılamadı. İnternetinizi kontrol edin.';

  @override
  String get failUnreachable =>
      'Mozilla sunucularına ulaşılamadı. Başka bir internet bağlantısı deneyin.';

  @override
  String get failUpstreamProxy =>
      'Üst proxy üzerinden Mozilla\'ya ulaşılamadı. Proxy\'nin çalıştığını kontrol edin.';

  @override
  String get failInsideVpn =>
      'Bu internet zaten bir VPN üzerinden geçiyor. Onu kapatın.';

  @override
  String get failRefused =>
      'Mozilla sunucusu bağlantıyı reddetti. Birkaç dakika sonra tekrar deneyin.';

  @override
  String get failLocationRefused =>
      'Bu ülke hesabınıza açık değil. Başka bir ülke seçin.';

  @override
  String get useRecommendedLocation => 'Önerilen konumu kullan';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Seçtiğiniz ülke: $chosen; IP adresinizin ülkesi: $exit.';
  }

  @override
  String get failSignIn =>
      'Bu hesabın oturumu sona erdi. Hesaplar sayfasından yeniden giriş yapın.';

  @override
  String get failQuota => 'Bu ayın verisi bitti. Başka bir hesap ekleyin.';

  @override
  String get failNotEntitled =>
      'Mozilla bu hesabın VPN kullanmasına izin vermiyor. Başka bir hesap ekleyin.';

  @override
  String get failRegion => 'Mozilla ülkenizde hizmet vermiyor.';

  @override
  String get failServer =>
      'Mozilla hizmetinde geçici bir sorun var. Uygulama kendisi tekrar deneyecek.';

  @override
  String get failNoAccount => 'Hazır hesap yok. Hesaplar sayfasını açın.';

  @override
  String get failTestSite =>
      'Sunucuya bağlandı ama siteler açılmıyor. Başka bir ülke deneyin.';

  @override
  String get failOther => 'Bağlanılamadı. Tekrar deneyin.';

  @override
  String get failNoInternet =>
      'İnternet yok. Wi-Fi\'yi veya mobil veriyi kontrol edin.';

  @override
  String get waitingForNetwork => 'İnternet bağlantısı bekleniyor…';

  @override
  String proxyStartFailed(String port) {
    return 'Proxy $port portunda başlatılamadı. Başka bir port seçin.';
  }

  @override
  String get connectionSettings => 'Bağlantı ayarları';

  @override
  String get appModeExclude => 'Seçili uygulamaları hariç tut';

  @override
  String get appModeInclude => 'Yalnızca seçili uygulamalar';

  @override
  String get appModeExcludeHint =>
      'Seçili uygulamalar VPN yerine doğrudan bağlanır: örneğin yabancı adresleri reddeden bankacılık uygulamaları.';

  @override
  String get appModeIncludeHint =>
      'Yalnızca seçili uygulamalar VPN üzerinden gider; diğerleri doğrudan bağlanır.';

  @override
  String get modeAllApps => 'Tüm uygulamalar';

  @override
  String get modeAllAppsHint => 'Tüm uygulamalar VPN üzerinden geçer';

  @override
  String get modeSelectedApps => 'Seçili uygulamalar';

  @override
  String get modeSelectedAppsHint => 'Yalnızca seçili uygulamalar';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'VPN üzerinden $count uygulama',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uygulama doğrudan',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn =>
      'Telefonun tüm trafiği VPN üzerinden geçer.';

  @override
  String fromRegionList(String region) {
    return 'Önerilen: $region listesinde';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Bağlantı modu';

  @override
  String get modeProxyHint =>
      'Yalnızca proxy ayarı yapılmış uygulamalar proxy\'den geçer.';

  @override
  String get modeSystemProxyHint =>
      'Windows ve çoğu uygulama proxy üzerinden geçer.';

  @override
  String get modeSystemProxyHintOther =>
      'Tarayıcılar ve çoğu uygulama proxy üzerinden geçer.';

  @override
  String get suggestedApps => 'Önerilen uygulamalar';

  @override
  String get showSystemApps => 'Sistem uygulamalarını göster';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count önerilen uygulama seçildi',
      one: '1 önerilen uygulama seçildi',
      zero: 'Önerilen uygulamalar zaten seçili',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Otomatik';

  @override
  String get locationsSection => 'Konumlar';

  @override
  String get dnsSummaryOk => 'Şifreli DNS çalışıyor';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alan adı çözümlenemedi',
      one: '1 alan adı çözümlenemedi',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return '$server üzerinden';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ağınızın DNS\'i $count alan adı için filtreleme adresi döndürdü. Bu uygulama bu yanıtları kullanmaz.',
      one: 'Ağınızın DNS\'i 1 alan adı için filtreleme adresi döndürdü. Bu uygulama o yanıtı kullanmaz.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Yanıt:';

  @override
  String get dnsNetworkAnswer => 'Ağ DNS\'i:';

  @override
  String get dnsFiltered => 'filtrelendi';

  @override
  String get rulesSyntaxTitle => 'Her satıra bir kural';

  @override
  String get ruleDomain => 'Site ve alt alan adları';

  @override
  String get ruleFull => 'Yalnızca bu alan adı';

  @override
  String get ruleKeyword => 'Bu kelimeyi içeren alan adları';

  @override
  String get ruleGeosite => 'Geo dosyalarında bir etiketteki siteler';

  @override
  String get ruleGeoip => 'Geo dosyalarında bir ülkenin IP adresleri';

  @override
  String get ruleIp => 'Bir IP adresi veya ağ';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Yalnızca proxy';

  @override
  String get noNetwork =>
      'İnternet bağlantısı yok. Wi-Fi\'yi veya mobil veriyi açın.';

  @override
  String get blockAds => 'Reklamları engelle';

  @override
  String systemProxyTakenBy(String address) {
    return 'Başka bir program sistem proxy\'sini $address olarak değiştirdi, bu yüzden trafik VPN\'den geçmiyor.';
  }

  @override
  String get systemProxyTakenOff =>
      'Başka bir program sistem proxy\'sini kapattı, bu yüzden trafik VPN\'den geçmiyor.';

  @override
  String get setSystemProxyAgain => 'Yeniden ayarla';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'Tüm $os trafiği VPN üzerinden geçer.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'TUN hizmetini yüklemek için izin bekleniyor…';

  @override
  String get tunInstallCancelled =>
      'TUN modu bir kez yönetici izni gerektirir. İzin verilmedi, bu yüzden mod değişmedi.';

  @override
  String tunInstallFailed(String error) {
    return 'TUN hizmeti yüklenemedi: $error';
  }

  @override
  String get tunStarting => 'TUN modu açılıyor…';

  @override
  String get tunFailed => 'TUN modu açılamadı. Yeniden deneniyor…';

  @override
  String get tunLost =>
      'TUN modu beklenmedik şekilde kapandı. Yeniden deneniyor…';

  @override
  String get tunNotRunning => 'TUN hizmeti çalışmıyor. Yeniden deneniyor…';

  @override
  String get tunMissing => 'TUN hizmeti yüklü değil.';

  @override
  String get tunOutdated =>
      'TUN hizmeti bu uygulamadan eski. TUN modunu kullanmak için yeniden yükleyin.';

  @override
  String get tunAppOutdated =>
      'TUN hizmeti bu uygulamadan yeni. TUN modunu kullanmak için uygulamayı güncelleyin.';

  @override
  String get tunBusy =>
      'Arman VPN\'in başka bir kopyası TUN modunu kullanıyor.';

  @override
  String get tunNoDriver =>
      'Sistemin TUN sürücüsü kullanılamıyor. Bilgisayarı yeniden başlatıp tekrar deneyin.';

  @override
  String get tunInstall => 'Yükle';

  @override
  String get tunInstallAgain => 'Yeniden yükle';

  @override
  String get trayTunMode => 'TUN modu (tüm uygulamalar)';

  @override
  String get removeTunService => 'TUN hizmetini kaldır';

  @override
  String get removeTunServiceHint =>
      'TUN modunun kullandığı sistem hizmetini kaldırır. TUN yeniden seçildiğinde yeniden yüklenir.';

  @override
  String get tunServiceRemoved => 'TUN hizmeti kaldırıldı.';

  @override
  String get tunInstallPrompt =>
      'Arman VPN, TUN modu için hizmeti yüklemek istiyor.';

  @override
  String get tunRemovePrompt =>
      'Arman VPN, TUN modunun hizmetini kaldırmak istiyor.';

  @override
  String tunRemoveFailed(String error) {
    return 'TUN hizmeti kaldırılamadı: $error';
  }

  @override
  String get sectionTun => 'TUN ayarları';

  @override
  String get tunPrograms => 'VPN\'i atlayan programlar';

  @override
  String get tunProgramsHint =>
      'Mozilla üzerinden değil, doğrudan bağlanırlar. Yalnızca VPN olmadan çalışan programlar için.';

  @override
  String get tunProgramsEmpty => 'Henüz program yok.';

  @override
  String get addProgram => 'Program ekle';

  @override
  String get programFiles => 'Programlar';

  @override
  String get tunProgramAll => 'Tüm trafik doğrudan';

  @override
  String get tunProgramAllHint => 'Programın tamamı doğrudan bağlanır.';

  @override
  String get tunProgramUdp => 'Yalnızca UDP doğrudan';

  @override
  String get tunProgramUdpHint =>
      'Yalnızca UDP\'si doğrudan bağlanır; geri kalanı VPN\'den geçer.';

  @override
  String get udpNoticeSetting => 'Engellenen UDP bildirimi';

  @override
  String udpNoticeBody(String program) {
    return '$program programının UDP trafiği VPN\'den geçmez.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'Üst proxy $address bu bilgisayarda, ancak programı bulunamadı. Onu “VPN\'i atlayan programlar” listesine ekleyin (Ayarlar, TUN), yoksa bağlantıları döngüyle VPN\'e geri döner.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'Üst proxy $address bu bilgisayarda ve TUN modunda bağlantıları döngüyle VPN\'e geri döner. Sistem proxy modunu ya da başka bir cihazdaki proxy\'yi kullanın.';
  }

  @override
  String get dontShowAgain => 'Bir daha gösterme';

  @override
  String get addRunningProgram => 'Çalışan programlardan';

  @override
  String get addProgramFile => 'Dosya seç…';

  @override
  String get addProgramName => 'Ad yaz…';

  @override
  String get programNameHint =>
      'Programın dosya adı, ör. steam.exe; * herhangi bir metin demektir (steam*, Steam\'in tüm programlarıdır).';

  @override
  String get runningProgramsEmpty => 'Çalışan başka program yok.';

  @override
  String get tabLog => 'Günlük';

  @override
  String get tabConnections => 'Bağlantılar';

  @override
  String get connectionsEmpty => 'Henüz bağlantı yok.';

  @override
  String connectionsOpen(int count) {
    return '$count açık';
  }

  @override
  String get connTime => 'Zaman';

  @override
  String get connRoute => 'Kural';

  @override
  String get connDestination => 'Hedef';

  @override
  String get connInbound => 'Giriş';

  @override
  String get connProtocol => 'Protokol';

  @override
  String get connColumns => 'Sütunlar';

  @override
  String get connTraffic => 'Trafik';

  @override
  String get connDuration => 'Süre';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Doğrudan';

  @override
  String get connRouteBlocked => 'Engellendi';

  @override
  String get connRoutePort => 'Port reddedildi';

  @override
  String get connRouteFailed => 'Başarısız';

  @override
  String get testRelay => 'Röle sağlığını test et';

  @override
  String get relayTestTitle => 'Röle sağlık testi';

  @override
  String get relayTestHint =>
      'Yalnızca röle kontrol edilir. Mozilla isteği veya hesap bilgisi gönderilmez.';

  @override
  String get relayTestPassed => 'Röle hazır';

  @override
  String get relayTestFailed => 'Rölenin sağlığı doğrulanamadı';

  @override
  String get relayTestCopy => 'Raporu kopyala';

  @override
  String get relayTestInterrupted => 'Test, tam sonuç alınmadan sona erdi.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Ağınız Mozilla\'yı engellediğinde bağlantı Cloudflare\'in WARP\'ı üzerinden geçer.';

  @override
  String get warpUnavailable => 'WARP bu sürümde yok.';

  @override
  String get warpServer => 'WARP sunucusu';

  @override
  String get warpSitesSee => 'Sitelerin gördüğü';

  @override
  String get warpLog => 'WARP günlüğü';

  @override
  String get warpHelped => 'WARP ile bağlandı';

  @override
  String get warpNetwork => 'Ağınız';

  @override
  String get warpTest => 'WARP\'ı test et';

  @override
  String get warpTesting => 'Test ediliyor…';

  @override
  String get warpTestFailed => 'Çalışmadı';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'WARP\'ın kendi çıkışı';

  @override
  String get warpLogCopy => 'Günlüğü kopyala';

  @override
  String get warpLogClear => 'Günlüğü temizle';

  @override
  String get warpPath => 'Bağlantı yolu';

  @override
  String get warpOnlyWarnTitle => 'Yalnızca WARP kullanılsın mı?';

  @override
  String get warpOnlyWarn =>
      'Mozilla kullanılmayacak ve tüm bağlantılar WARP üzerinden gidecek. Emin misiniz?';

  @override
  String get warpOnlyConfirm => 'Aç';

  @override
  String get warpAdvanced => 'WARP ayarları';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'chatgpt.com gibi bir alan adı girin';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      '162.159.198.1:443 gibi bir IP ve port girin';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Önerilen adlar';

  @override
  String get warpSniInUse => 'şu an kullanılıyor';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => '576 ile 1500 arasında bir sayı';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'Yalnızca HTTP/3 ile';

  @override
  String get warpServices => 'WARP üzerinden giden uygulamalar';

  @override
  String get warpServicesHint =>
      'Burada seçtiğiniz veya eklediğiniz her şey Mozilla yerine WARP üzerinden gider. WARP bağlı değilse Mozilla üzerinden gider.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Diğer siteler';

  @override
  String get warpRulesHint => 'Alan adları veya IP\'ler, her satıra bir tane';

  @override
  String get warpOtherPorts => 'Mozilla\'nın desteklemediği portlar';

  @override
  String get warpOtherPortsHint =>
      'Bu portlardaki TCP ve UDP trafiği WARP üzerinden gider.';

  @override
  String get failWarp => 'WARP bağlanmak için bir yol arıyor. Lütfen bekleyin.';

  @override
  String get upstreamProxyTest => 'Test et';

  @override
  String get upstreamProxyWorks => 'Proxy çalışıyor';

  @override
  String get upstreamProxyNoAnswer =>
      'Bu proxy üzerinden yanıt gelmedi. Adresi, portu ve giriş bilgilerini kontrol edin.';

  @override
  String get warpMode => 'WARP modu';

  @override
  String get warpModeAuto => 'Otomatik';

  @override
  String get warpModeAutoHint =>
      'Önce Mozilla\'ya doğrudan bağlanır, olmazsa WARP üzerinden.';

  @override
  String get warpModeAlways => 'Her zaman WARP üzerinden';

  @override
  String get warpModeAlwaysHint =>
      'Mozilla\'ya bağlantı her zaman WARP üzerinden geçer.';

  @override
  String get warpModeOnly => 'Yalnızca WARP';

  @override
  String get warpModeOnlyHint =>
      'Mozilla atlanır ve her şey WARP üzerinden gider.';

  @override
  String get warpModeOff => 'Kapalı';

  @override
  String get warpModeOffHint => 'WARP kullanılmaz.';

  @override
  String get failWarpGaveUp => 'WARP bağlanamadı. Tekrar deneyin.';

  @override
  String get resetSettings => 'Ayarları sıfırla';

  @override
  String get resetSettingsText =>
      'Varsayılan ayarlara dönmek istediğinizden emin misiniz?';

  @override
  String get reset => 'Sıfırla';

  @override
  String get resetSettingsDone => 'Ayarlar sıfırlandı';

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
