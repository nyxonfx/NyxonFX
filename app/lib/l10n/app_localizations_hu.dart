// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'Áttekintés';

  @override
  String get navAccounts => 'Fiókok';

  @override
  String get navSettings => 'Beállítások';

  @override
  String get stateConnected => 'Csatlakozva';

  @override
  String get stateConnecting => 'Csatlakozás…';

  @override
  String get stateWaiting => 'Várakozás';

  @override
  String get waitingForAccount =>
      'A csatlakozáshoz adjon hozzá egy Firefox Accountot a Fiókok oldalon.';

  @override
  String get waitingForEnabledAccount =>
      'Minden fiók ki van kapcsolva. Kapcsoljon be egyet a Fiókok oldalon.';

  @override
  String get stateError => 'Hiba';

  @override
  String get stateUnknown => 'Ismeretlen';

  @override
  String get restartProxy => 'Proxy újraindítása';

  @override
  String copied(String value) {
    return 'Másolva: $value';
  }

  @override
  String get activeAccount => 'Aktív fiók';

  @override
  String get noActiveAccount => 'Nincs aktív fiók';

  @override
  String get quotaNotRead => 'Az adatkeret még nincs lekérdezve';

  @override
  String get unlimited => 'Korlátlan';

  @override
  String usedOf(String used, String limit) {
    return '$used / $limit felhasználva';
  }

  @override
  String resets(String date) {
    return 'nullázódik: $date';
  }

  @override
  String switchAt(int percent) {
    return 'Fiókváltás $percent%-nál';
  }

  @override
  String get publicIp => 'Nyilvános IP';

  @override
  String get testConnection => 'Kapcsolat tesztelése';

  @override
  String get testing => 'Tesztelés…';

  @override
  String get testFailed => 'Sikertelen';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'épp most';

  @override
  String minutesAgo(int n) {
    return '$n perce';
  }

  @override
  String hoursAgo(int n) {
    return '$n órája';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count napja',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return '$time-kor';
  }

  @override
  String durationDays(int d, int h) {
    return '$d nap $h ó';
  }

  @override
  String durationHours(int h, int m) {
    return '$h ó $m p';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m p $s mp';
  }

  @override
  String durationSeconds(int s) {
    return '$s mp';
  }

  @override
  String accountsGuide(String size) {
    return 'Minden Firefox Account havi $size adatkerettel rendelkezik. Több fiókot is hozzáadhat: ha az egyik elfogy, az alkalmazás magától a következőre vált.';
  }

  @override
  String get accountsGuideUnlimited =>
      'A Firefox-fiókok jelenleg korlátlan adatmennyiséget kapnak.';

  @override
  String accountsOrderNote(int percent) {
    return 'A lista sorrendjében: mindegyik $percent%-ig, az utolsó az adatkerete elfogyásáig.';
  }

  @override
  String get addAccount => 'Fiók hozzáadása';

  @override
  String lowQuotaNotice(String size) {
    return 'Ennek a fióknak az adatkerete hamarosan elfogy. Adjon hozzá egy másik fiókot, és $size adatkerettel több lesz.';
  }

  @override
  String get noAccounts => 'Még nincs fiók';

  @override
  String get noAccountsHint =>
      'A csatlakozáshoz adjon hozzá egy Firefox Accountot.';

  @override
  String get delayTestFailed =>
      'Nem sikerült megmérni a szerverek késleltetését. Ellenőrizze az internetet.';

  @override
  String get delayFromLastTest => 'Az előző mérésből';

  @override
  String get createAccountTitle => 'Nincs Firefox Accountja?';

  @override
  String get createAccountHint =>
      'Hozzon létre egyet ingyen az accounts.firefox.com oldalon, majd térjen vissza, és nyomja meg a Fiók hozzáadása gombot.';

  @override
  String get moveUp => 'Feljebb';

  @override
  String get moveDown => 'Lejjebb';

  @override
  String get statusActive => 'Aktív';

  @override
  String get statusReady => 'Használható';

  @override
  String get statusNeedsSignIn => 'Bejelentkezés szükséges';

  @override
  String get statusRefused => 'Elutasítva';

  @override
  String get statusReserved => 'Tartalék';

  @override
  String get statusUnavailable => 'Nem elérhető';

  @override
  String statusUnavailableUntil(String date) {
    return 'Nem elérhető eddig: $date';
  }

  @override
  String get statusDisabled => 'Letiltva';

  @override
  String get statusEnabled => 'Engedélyezve';

  @override
  String get useNow => 'Váltás erre';

  @override
  String get signInAgain => 'Újbóli bejelentkezés';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'Ez a fiók elérte adatkerete $percent%-át, ezért a következő fiók vette át.';
  }

  @override
  String get reasonQuotaExhausted =>
      'Elfogyott a havi adatkeret; a havi nullázás után újra használatba kerül.';

  @override
  String get reasonSignInRequired =>
      'Jelentkezzen be újra a fiók használatához.';

  @override
  String get reasonSignInConfirm =>
      'A Mozilla a bejelentkezés megerősítését kéri: nyomja meg az „Újbóli bejelentkezés” gombot (csak a kód kell).';

  @override
  String reasonSignInFailed(String detail) {
    return 'Az automatikus bejelentkezés nem sikerült ($detail). Jelentkezzen be újra.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'A legutóbbi automatikus bejelentkezés hamar leállt; a következő próbálkozás $time-kor.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'Az automatikus bejelentkezés nem fejeződött be ($detail); újrapróbálkozás $time-kor.';
  }

  @override
  String get reasonNotEntitled =>
      'A Mozilla elutasította ezt a fiókot. Jelentkezzen be újra; ha ismét elutasítja, a Mozilla nem ad VPN-t ennek a fióknak (gyakran ideiglenes e-mailes fiókoknál), ezért adjon hozzá másik fiókot.';

  @override
  String get more => 'Továbbiak';

  @override
  String get refreshQuota => 'Adatkeret frissítése';

  @override
  String get remove => 'Eltávolítás';

  @override
  String get removeTitle => 'Eltávolítja a fiókot?';

  @override
  String removeBody(String name) {
    return '$name és a mentett bejelentkezési adatai törlődnek erről a számítógépről. Később újra hozzáadhatja.';
  }

  @override
  String get unlimitedQuota => 'Korlátlan adatkeret';

  @override
  String get signInTitle => 'Bejelentkezés';

  @override
  String get signInIntro => 'Jelentkezzen be egy Firefox Accounttal.';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Adja meg a fiók e-mail-címét';

  @override
  String get password => 'Jelszó';

  @override
  String get passwordEmpty => 'Adja meg a jelszót';

  @override
  String get show => 'Megjelenítés';

  @override
  String get hide => 'Elrejtés';

  @override
  String get signIn => 'Bejelentkezés';

  @override
  String get continueLabel => 'Tovább';

  @override
  String get done => 'Kész';

  @override
  String get close => 'Bezárás';

  @override
  String get noBrowserTitle => 'Ezen az eszközön nincs böngésző';

  @override
  String get noBrowserText =>
      'Nyissa meg ezt a címet a telefonján vagy a számítógépén:';

  @override
  String get cancel => 'Mégse';

  @override
  String get tryAgain => 'Újra';

  @override
  String get signingIn => 'Bejelentkezés…';

  @override
  String get accountReady => 'A fiók használatra kész';

  @override
  String get accountReadyHint => 'A fióklista végére került.';

  @override
  String get captchaLabel => 'A képen látható karakterek';

  @override
  String get codeLabel => 'Kód';

  @override
  String get captchaBroken => 'A CAPTCHA-kép nem jeleníthető meg.';

  @override
  String stepEmailCode(String email) {
    return 'A Mozilla kódot küldött a(z) $email címre. Írja be ide.';
  }

  @override
  String get stepTotp => 'Írja be a hitelesítő alkalmazásban látható kódot.';

  @override
  String stepUnblockCode(String email) {
    return 'A Mozilla szokatlannak találta ezt a bejelentkezést, és feloldókódot küldött a(z) $email címre. Írja be ide.';
  }

  @override
  String get stepCaptcha => 'Írja be a képen látható karaktereket.';

  @override
  String stepEmailLink(String email) {
    return 'Nyissa meg a megerősítő linket, amelyet a Mozilla a(z) $email címre küldött. Utána minden magától folytatódik.';
  }

  @override
  String get signInFailed => 'A fiók nem lett hozzáadva.';

  @override
  String get signInCancelled => 'A bejelentkezés megszakítva.';

  @override
  String get signInNoAccount =>
      'Ehhez az e-mail-címhez nem tartozik Firefox Account.';

  @override
  String get signInNoAccountHint =>
      'Ellenőrizze a címet, vagy hozzon létre vele ingyenes Firefox Accountot a Mozilla oldalán, erősítse meg a postafiókjából, majd adja hozzá itt.';

  @override
  String get createAccountButton => 'Firefox Account létrehozása';

  @override
  String get signInWrongPassword => 'Hibás jelszó.';

  @override
  String get signInNoPassword =>
      'Ennek a fióknak nincs jelszava: Google- vagy Apple-bejelentkezéssel jött létre. Állítson be jelszót, majd jelentkezzen be vele itt.';

  @override
  String get setPasswordButton => 'Jelszó beállítása';

  @override
  String get signInTooManyAttempts =>
      'Túl sok próbálkozás. Várjon egy kicsit, majd próbálja újra.';

  @override
  String get signInUnblockRejected =>
      'A feloldókódot nem fogadta el. Használja a Mozilla legutóbbi e-mailjében lévő kódot.';

  @override
  String get signInWrongCode =>
      'Hibás vagy lejárt kód. Használja a Mozilla legutóbbi e-mailjében lévő kódot; egy új kód küldésekor a régi már nem működik.';

  @override
  String get signInWrongTotp =>
      'Hibás kód. Írja be a hitelesítő alkalmazásban most látható kódot.';

  @override
  String get signInTooManyCodes =>
      'Túl sok hibás kód. Kezdje elölről a bejelentkezést.';

  @override
  String get signInTimedOut =>
      'A bejelentkezés túl sokáig tartott. Kezdje újra.';

  @override
  String get signInNetwork =>
      'A Mozilla nem érhető el. Ellenőrizze az internetet, és próbálja újra.';

  @override
  String get signInDns =>
      'A DNS nem válaszolt. Kapcsolja be a rendszer-DNS-t a beállításokban, vagy állítsa vissza a beállításokat.';

  @override
  String get coreConnecting => 'Csatlakozás a magprogramhoz…';

  @override
  String get coreLost =>
      'Megszakadt a kapcsolat a magprogrammal. Újrapróbálás…';

  @override
  String get cantReachCore => 'A magprogram nem érhető el';

  @override
  String get startingCore => 'A magprogram indítása…';

  @override
  String get retry => 'Újra';

  @override
  String errNoCore(String path) {
    return 'A magprogram nem található az alkalmazás mellett ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'A magprogram leállt: $detail';
  }

  @override
  String get errNotAnswering => 'A magprogram nem válaszol.';

  @override
  String get errRefused =>
      'A magprogram elutasította az alkalmazást; lehet, hogy egy másik példányhoz tartozik.';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get settingsNoMatch => 'Nincs találat';

  @override
  String get sectionGeneral => 'Általános';

  @override
  String get language => 'Nyelv';

  @override
  String get languageSystem => 'Rendszer nyelve';

  @override
  String get theme => 'Téma';

  @override
  String get themeSystem => 'Rendszer';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeDark => 'Sötét';

  @override
  String get closeBehavior => 'Az ablak bezárásakor';

  @override
  String get closeAsk => 'Mindig kérdezzen rá';

  @override
  String get closeTray => 'Elrejtés a rendszertálcára';

  @override
  String get closeQuit => 'Kilépés az alkalmazásból';

  @override
  String get sectionConnection => 'Kapcsolat';

  @override
  String get localProxy => 'Helyi proxy';

  @override
  String get systemProxy => 'Rendszerproxy';

  @override
  String get sectionRouting => 'Útválasztás';

  @override
  String get routingDirect => 'Közvetlen kapcsolat a helyi oldalakhoz';

  @override
  String get routingDirectHint =>
      'A kiválasztott ország oldalai és IP-címei a VPN-t megkerülve, közvetlenül nyílnak meg: így gyorsabbak, és nem fogyasztják az adatkeretet.';

  @override
  String get region => 'Ország';

  @override
  String get regionIr => 'Irán';

  @override
  String get regionCn => 'Kína';

  @override
  String get regionRu => 'Oroszország';

  @override
  String get regionAf => 'Afganisztán';

  @override
  String get regionTr => 'Törökország';

  @override
  String get regionId => 'Indonézia';

  @override
  String get regionBr => 'Brazília';

  @override
  String get regionNone => 'Nincs';

  @override
  String get saved => 'Mentve';

  @override
  String get dataFolder => 'Adatmappa';

  @override
  String get openFolder => 'Mappa megnyitása';

  @override
  String get unofficialNote =>
      'Nem hivatalos kliens. Nem áll kapcsolatban a Mozillával.';

  @override
  String get closeTitle => 'Bezárja az ablakot?';

  @override
  String get closeBody =>
      'A rendszertálcára rejtve a VPN csatlakozva marad. Kilépéskor a kapcsolat megszakad.';

  @override
  String get rememberChoice => 'Választás megjegyzése';

  @override
  String get minimizeToTray => 'Rendszertálcára';

  @override
  String get quit => 'Kilépés';

  @override
  String get trayOpen => 'Megnyitás';

  @override
  String get trayQuit => 'Kilépés';

  @override
  String get trayProxyOnly => 'Csak proxyszolgáltatás';

  @override
  String get traySetSystemProxy => 'Rendszerproxy beállítása';

  @override
  String errPortInUse(String port) {
    return 'A(z) $port portot egy másik program használja, ezért az alkalmazás nem éri el a magprogramot.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'A(z) $port portot egy másik program használja, ezért a proxy nem tud elindulni.';
  }

  @override
  String get changePort => 'Port módosítása';

  @override
  String get portDialogTitle => 'Port kiválasztása';

  @override
  String portDialogBody(String port) {
    return 'A(z) $port port foglalt. Alább egy szabad portot javaslunk; megadhat másikat is.';
  }

  @override
  String get portChangeBody =>
      'Az alkalmazások ehhez a porthoz csatlakoznak. Válasszon egyet 1024 és 65535 között.';

  @override
  String get portLabel => 'Port';

  @override
  String get portInvalid => 'Adjon meg egy portot 1024 és 65535 között';

  @override
  String get portBusy => 'Ez a port is foglalt';

  @override
  String get portInUse => 'Ezt a portot egy másik program használja';

  @override
  String get save => 'Mentés';

  @override
  String get proxyPort => 'Proxyport';

  @override
  String get appPort => 'Alkalmazásport';

  @override
  String get welcomeTitle => 'Üdvözöljük';

  @override
  String get welcomeBody =>
      'Válassza ki a nyelvet és az országát. Az országa oldalai közvetlenül, VPN nélkül nyílnak meg: így gyorsabbak, és nem fogyasztják az adatkeretet.';

  @override
  String get start => 'Kezdés';

  @override
  String routingSuggestTitle(String country) {
    return 'Közvetlen kapcsolat: $country?';
  }

  @override
  String routingSuggestBody(String country) {
    return '$country oldalai és IP-címei közvetlenül, VPN nélkül nyílnának meg. Ezt az Útválasztás részben módosíthatja.';
  }

  @override
  String get yes => 'Igen';

  @override
  String get notNow => 'Most nem';

  @override
  String get navServers => 'Szerverek';

  @override
  String get navLogs => 'Naplók';

  @override
  String get realDelay => 'Valós késleltetés';

  @override
  String noticePort(String port) {
    return 'A Mozilla proxyja nem csatlakozik a(z) $port porthoz. Csak a 80-as, 443-as, 8080-as és 8443-as port megy át a VPN-en.';
  }

  @override
  String get noticeCommand => 'Ezt a kapcsolattípust a VPN nem támogatja.';

  @override
  String noticeTimes(int count, String time) {
    return '$count alkalommal, utoljára $time';
  }

  @override
  String get dismiss => 'Elvetés';

  @override
  String get modeRecommended => 'Ajánlott';

  @override
  String get modeFastest => 'Leggyorsabb';

  @override
  String get modeRecommendedHint => 'A Mozilla választja ki a helyszínt.';

  @override
  String get modeFastestHint =>
      'A legkisebb késleltetésű helyszín minden csatlakozáskor.';

  @override
  String get testDelay => 'Valós késleltetés mérése';

  @override
  String get testingDelay => 'Tesztelés… ez egy percig is eltarthat';

  @override
  String get search => 'Keresés';

  @override
  String get noAnswer => 'Nincs válasz';

  @override
  String get noLocationAnswered =>
      'Egy szerver sem válaszolt; a szerverek le vannak tiltva ezen az interneten. Kapcsolja be a WARP-ot a Beállításokban, hogy az alkalmazás azon keresztül teszteljen.';

  @override
  String get noLocationAnsweredWarp =>
      'Egy szerver sem válaszolt, még a WARP-on keresztül sem. Próbáljon ki egy másik internetkapcsolatot.';

  @override
  String get noLocationAnsweredPlain =>
      'Egy szerver sem válaszolt. Próbáljon ki egy másik internetkapcsolatot.';

  @override
  String get noLocationAnsweredWarpLater =>
      'Egy szerver sem válaszolt. A WARP még keresi az utat; próbálja újra egy kicsit később.';

  @override
  String get dataUsage => 'Adathasználat';

  @override
  String get usageToday => 'Ma';

  @override
  String get usageYesterday => 'Tegnap';

  @override
  String get usageNone => 'Még nincs adathasználat.';

  @override
  String get usageDown => 'Letöltés';

  @override
  String get usageUp => 'Feltöltés';

  @override
  String get usageVpn => 'VPN-forgalom';

  @override
  String get usageDirect => 'Közvetlen forgalom';

  @override
  String get usageReset => 'Adathasználat nullázása';

  @override
  String get usageResetTitle => 'Adathasználat nullázása';

  @override
  String get usageResetBody =>
      'Az összes nap használati adatai törlődnek, és ez nem vonható vissza.';

  @override
  String get usageResetConfirm => 'Nullázás';

  @override
  String get usageTotal => 'Összesen';

  @override
  String get usageAll => 'Mind';

  @override
  String get usageWeek => 'Utolsó 7 nap';

  @override
  String get usageMonth => 'Utolsó 30 nap';

  @override
  String usagePage(int page, int pages) {
    return '$page. oldal / $pages';
  }

  @override
  String get usageNewer => 'Újabb napok';

  @override
  String get usageOlder => 'Régebbi napok';

  @override
  String delayProgress(int done, int total) {
    return '$done/$total tesztelve';
  }

  @override
  String get stopDelayTest => 'Leállítás';

  @override
  String testedAgo(String ago) {
    return 'Tesztelve: $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered / $total válaszolt';
  }

  @override
  String get noServers =>
      'Még nincsenek szerverek. Akkor jelennek meg, amikor a magprogram eléri a Mozillát.';

  @override
  String get levelAll => 'Összes';

  @override
  String get filter => 'Szűrő';

  @override
  String get follow => 'Automatikus görgetés';

  @override
  String get clear => 'Törlés';

  @override
  String get copyAll => 'Másolás';

  @override
  String get logsCopied => 'Naplók másolva';

  @override
  String get noLogs => 'Még nincsenek naplósorok.';

  @override
  String get sectionAccounts => 'Automatikus fiókváltás';

  @override
  String get switchThreshold => 'Váltási küszöb';

  @override
  String get switchThresholdHint =>
      'A következő fiók akkor veszi át, amikor az adatkeret ekkora része elfogyott.';

  @override
  String get signInMethod => 'Bejelentkezési mód';

  @override
  String get signInMethodBrowser => 'Bejelentkezés böngészővel';

  @override
  String get signInMethodApi => 'Közvetlen bejelentkezés';

  @override
  String get browserSignInBroken => 'A bejelentkezési oldal nem nyitható meg.';

  @override
  String get browserSignInBlocked =>
      'A Mozilla nem fejezte be a fiók hozzáadásának utolsó lépését (HTTP 406).';

  @override
  String get browserSignInFallback => 'Bejelentkezés e-maillel és jelszóval';

  @override
  String get backupExport => 'Biztonsági mentés készítése';

  @override
  String get backupImport => 'Biztonsági mentés importálása';

  @override
  String backupSaved(String name) {
    return 'Mentve: $name';
  }

  @override
  String get backupImportTitle => 'Hozzáadja ezeket a fiókokat?';

  @override
  String get backupAccountExists =>
      'Már hozzá van adva; a bejelentkezést a fájlból kapja';

  @override
  String get backupImportAction => 'Hozzáadás';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fiók hozzáadva',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS-szerverek';

  @override
  String get dnsSystem => 'Rendszer';

  @override
  String get dnsAuto => 'Automatikus (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'Egyéni';

  @override
  String get dnsCustomHint =>
      'Soronként egy: https://…/dns-query, tls://… vagy egy IP-cím.';

  @override
  String get dnsFallback => 'Rendszer-DNS használata tartalékként';

  @override
  String get testDns => 'DNS tesztelése';

  @override
  String get transport => 'Protokoll';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP-verzió';

  @override
  String get ipVersionAuto => 'Automatikus (előbb IPv4, aztán IPv6)';

  @override
  String get ipVersionDual => 'Mindkettő egyszerre (dual-stack)';

  @override
  String get ipVersionV6First => 'Előbb IPv6, aztán IPv4';

  @override
  String get ipVersionV4 => 'Csak IPv4';

  @override
  String get ipVersionV6 => 'Csak IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'A VPN-interfész csomagmérete, 1280 és 9000 között. Üres: automatikus.';

  @override
  String get tunMtuInvalid => 'Egy szám 1280 és 9000 között, vagy üres';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'Közvetlen';

  @override
  String get directRulesHint =>
      'A lista oldalai és címei VPN nélkül, közvetlenül a saját internetkapcsolatán nyílnak meg.';

  @override
  String get restoreRegionRules => 'Az ország szabályainak visszaállítása';

  @override
  String get blockRules => 'Tiltás';

  @override
  String get blockRulesHint =>
      'A lista oldalai és címei tiltva vannak: például a hirdetések, vagy olyan oldalak, amelyeket sosem akar megnyitni.';

  @override
  String get proxyRules => 'Mindig a proxyn át';

  @override
  String get proxyRulesHint =>
      'A lista oldalai és címei mindig a proxyn mennek, akkor is, ha a Közvetlen vagy a Tiltás lista is tartalmazza őket.';

  @override
  String get rulesTitle => 'Szabályok';

  @override
  String get ruleSyntaxTitle => 'Hogyan írjunk szabályt';

  @override
  String get resolveDomains => 'IP-szabályok alkalmazása domainekre';

  @override
  String get routingLists => 'Geo-fájlok';

  @override
  String routingMissingTags(String rules) {
    return 'Kimaradt, mert a listákban nincs ilyen címke: $rules. Egy másik listaforrásban lehet.';
  }

  @override
  String get listSourceNoIranTitle => 'Ezek a listák Iránhoz hiányosak';

  @override
  String listSourceNoIran(String source, String better) {
    return 'A(z) $source nem tartalmazza Irán oldalainak listáját, így azok a VPN-en mennek. Iránhoz a(z) $better jobb.';
  }

  @override
  String get listSourceNoIranConfirm => 'Mégis használom';

  @override
  String get listSource => 'Listák forrása';

  @override
  String get listSourceCustom => 'Kézzel megadva';

  @override
  String listsUpdatedAgo(String ago) {
    return 'Frissítve: $ago';
  }

  @override
  String get updateLists => 'Geo-fájlok frissítése';

  @override
  String get listsUpdated => 'A geo-fájlok frissültek.';

  @override
  String get testDestination => 'Útvonal tesztelése';

  @override
  String get destinationHint => 'Domain, IP-cím vagy URL';

  @override
  String get check => 'Ellenőrzés';

  @override
  String get routeDirect => 'Közvetlenül megy';

  @override
  String get routeProxy => 'A VPN-en át megy';

  @override
  String get routeBlock => 'Tiltva';

  @override
  String ruleMatched(String rule) {
    return 'Szabály: $rule';
  }

  @override
  String get portRefusedNote =>
      'A Mozilla proxyja nem csatlakozik ehhez a porthoz.';

  @override
  String get sectionAdvanced => 'Speciális';

  @override
  String get tlsFragment => 'TLS-fragmentálás';

  @override
  String get tlsFragmentAuto => 'Automatikus';

  @override
  String get tlsFragmentAutoHint =>
      'Más módszereket próbál ki, ha a szokásos kapcsolat sikertelen.';

  @override
  String get tlsFragmentOff => 'Kikapcsolva';

  @override
  String get tlsFragmentFirstByte => 'Első bájt';

  @override
  String get tlsFragmentSni => 'Kiszolgálónév (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'Az első bájtnál osztja ketté a TLS-fejlécet (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'Több TCP-csomagra osztja a kiszolgálónevet (SNI)';

  @override
  String get tlsFragmentRecord => 'TLS-rekord';

  @override
  String get tlsFragmentRecordHint =>
      'Két TLS-rekordra osztja a kiszolgálónevet (SNI)';

  @override
  String get tlsFragmentOffHint => 'Normál TLS-kapcsolat';

  @override
  String get sectionBypass => 'Ha a Mozilla le van tiltva';

  @override
  String get sharedRelay => 'Megosztott átjátszó';

  @override
  String get sharedRelayHint =>
      'Az alkalmazás megosztott átjátszóinak használata, ha a Mozilla blokkolja a régiót. Az engedélyezett saját átjátszó elsőbbséget élvez.';

  @override
  String get personalRelay => 'Saját átjátszó';

  @override
  String get apiRelay => 'Közvetítő szerver';

  @override
  String get apiRelayUse => 'A továbbítószerver használata';

  @override
  String get apiRelayHint =>
      'Saját Cloudflare Worker, vagy relay.php a saját tárhelyén.\nCsak akkor használatos, ha a Mozilla közvetlenül nem válaszol: a bejelentkezés, a fiókok és a szerverlista megy rajta keresztül, a VPN-forgalom nem.';

  @override
  String get upstreamProxy => 'Felsőbb szintű proxy';

  @override
  String get upstreamProxyOn => 'A felsőbb szintű proxy be van kapcsolva';

  @override
  String get upstreamProxyAddress => 'Proxy címe';

  @override
  String get upstreamProxyPort => 'Port';

  @override
  String get upstreamProxyHint =>
      'A Mozillához vezető kapcsolat ezen a proxyn megy át, azokhoz a hálózatokhoz, amelyek letiltják vagy lassítják a Mozillát.\nHa a proxy ezen az eszközön fut, hagyja ki a VPN-ből.';

  @override
  String get upstreamProxyInvalid =>
      'Adja meg a proxy címét, például 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort =>
      'Adjon meg egy portot 1 és 65535 között.';

  @override
  String get upstreamProxyOwn =>
      'Ez az alkalmazás saját proxyja. Adjon meg egy másikat.';

  @override
  String get apiRelayInvalid => 'https:// címnek kell lennie.';

  @override
  String get listenAddress => 'Proxyhozzáférés';

  @override
  String get listenLocal => '127.0.0.1 · csak ez az eszköz';

  @override
  String get listenAll => '0.0.0.0 · minden hálózat (LAN)';

  @override
  String get proxyUsername => 'Proxy-felhasználónév';

  @override
  String get proxyPassword => 'Proxyjelszó';

  @override
  String get proxyLoginHint =>
      'Az alkalmazásoknak ezekkel kell bejelentkezniük. Hagyja mindkettőt üresen, ha nem kell bejelentkezés.';

  @override
  String get loginBothOrNone =>
      'Töltse ki mindkettőt, vagy hagyja üresen mindkettőt.';

  @override
  String get proxyLogin => 'Proxyhitelesítés';

  @override
  String get idleSleep => 'Alvás tétlenség után';

  @override
  String get sleepNever => 'Soha';

  @override
  String sleepMinutes(int count) {
    return '$count perc';
  }

  @override
  String get sleepHour => '1 óra';

  @override
  String get showPublicIp => 'Nyilvános IP megjelenítése';

  @override
  String get speedInNotification => 'Sebesség megjelenítése az értesítésben';

  @override
  String get showAppModeSwitch => 'Gyors VPN-módváltás';

  @override
  String get liveTraffic => 'Aktuális sebesség';

  @override
  String get totalTraffic => 'Teljes forgalom';

  @override
  String get verboseLogs => 'Részletes naplók';

  @override
  String get webDashboard => 'Webes vezérlőpult';

  @override
  String get webDashboardOpen => 'Megnyitás';

  @override
  String get webDashboardHint => 'Speciális beállítások és további eszközök';

  @override
  String numberInvalid(int min, int max) {
    return 'Adjon meg egy számot $min és $max között';
  }

  @override
  String get notifySwitchedTitle => 'Fiókváltás';

  @override
  String notifySwitchedBody(String name) {
    return 'Aktív fiók: $name.';
  }

  @override
  String get notifySignInTitle => 'Bejelentkezés szükséges';

  @override
  String get notifySignInBody =>
      'Egy fiókba újra be kell jelentkezni a Fiókok oldalon.';

  @override
  String get navAbout => 'Névjegy';

  @override
  String get appVersionLabel => 'Alkalmazás verziója';

  @override
  String get coreVersionLabel => 'Magprogram verziója';

  @override
  String get checkUpdates => 'Frissítések keresése';

  @override
  String get checkingUpdates => 'Keresés…';

  @override
  String get upToDate => 'A legújabb verziót használja.';

  @override
  String updateAvailable(String version) {
    return 'Elérhető a(z) $version verzió.';
  }

  @override
  String updateRequired(String version) {
    return 'Frissíts a(z) $version verzióra. Ez a frissítés szükséges.';
  }

  @override
  String get download => 'Letöltés';

  @override
  String updateCheckFailed(String error) {
    return 'Nem sikerült frissítéseket keresni: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'A GitHub nem érhető el. Ellenőrizze az internetkapcsolatot, és próbálja újra.';

  @override
  String get updateNow => 'Frissítés';

  @override
  String updateDownloading(String version) {
    return 'A(z) $version verzió letöltése…';
  }

  @override
  String updateReady(String version) {
    return 'A(z) $version verzió készen áll a telepítésre.';
  }

  @override
  String updateInstalling(String version) {
    return 'A(z) $version verzió telepítése. Az alkalmazás bezárul, majd újra megnyílik.';
  }

  @override
  String updateFailed(String version) {
    return 'Nem sikerült frissíteni a(z) $version verzióra.';
  }

  @override
  String updateDone(String version) {
    return 'Frissítve a(z) $version verzióra.';
  }

  @override
  String updateRolledBack(String version) {
    return 'A(z) $version verzióra frissítés nem fejeződött be, ezért az alkalmazás visszaállt az előző verzióra.';
  }

  @override
  String updateDenied(String version) {
    return 'A rendszer nem engedte, hogy az alkalmazás lecserélje a fájljait, így a(z) $version verzió nem települt. Töltse le, és telepítse kézzel.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'A macOS nem engedte, hogy az alkalmazás frissítse magát a(z) $version verzióra. Engedélyezze az Arman VPN-t itt: System Settings › Privacy & Security › App Management, vagy töltse le az új verziót.';
  }

  @override
  String get repoNotSet => 'A GitHub-tároló még nincs beállítva.';

  @override
  String get sourceCode => 'Forráskód';

  @override
  String get tapToConnect => 'Kattintson a csatlakozáshoz';

  @override
  String get tapToDisconnect => 'Kattintson a kapcsolat bontásához';

  @override
  String get startOnBoot => 'Indítás rendszerindításkor';

  @override
  String get connectOnStartup => 'Csatlakozás rendszerindításkor';

  @override
  String get autostartShowsWindow => 'Az alkalmazás ablakának megjelenítése';

  @override
  String get proxyServiceActive => 'A proxyszolgáltatás aktív';

  @override
  String get navHome => 'Kezdőlap';

  @override
  String get groupApp => 'Alkalmazás';

  @override
  String get groupNetwork => 'Hálózat';

  @override
  String get stateOff => 'Nincs csatlakozva';

  @override
  String get tapToConnectPhone => 'Koppintson a csatlakozáshoz';

  @override
  String get tapToDisconnectPhone => 'Koppintson a kapcsolat bontásához';

  @override
  String get tapToConnectTv => 'Nyomja meg az OK gombot a csatlakozáshoz';

  @override
  String get tapToDisconnectTv =>
      'Nyomja meg az OK gombot a kapcsolat bontásához';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'Ajánlott helyszín';

  @override
  String dataLeftOf(String limit) {
    return '/ $limit';
  }

  @override
  String get homeLocation => 'Helyszín';

  @override
  String get connectedTo => 'Csatlakozva ide:';

  @override
  String get vpnNotAllowed =>
      'A VPN-hez az Ön engedélye szükséges. Koppintson újra a gombra, és engedélyezze.';

  @override
  String get dataUsedTitle => 'Felhasznált adat';

  @override
  String get monthlyData => 'Adat';

  @override
  String get bypassApps => 'Alkalmazásonkénti proxy';

  @override
  String get appClipboardImport => 'Importálás a vágólapról';

  @override
  String get appClipboardExport => 'Exportálás a vágólapra';

  @override
  String get appClipboardUnavailable => 'Nem sikerült elérni a vágólapot.';

  @override
  String get appClipboardNoMatches =>
      'Egyetlen telepített alkalmazás sem egyezik a vágólapon lévő csomagnevekkel.';

  @override
  String get appClipboardMerge => 'Egyesítés';

  @override
  String get appClipboardReplace => 'Csere';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count telepített alkalmazás egyezik. Hozzáadja őket a jelenlegi kijelöléshez, vagy lecseréli a kijelölést?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalmazás importálva.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomagnév másolva.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying =>
      'Nem sikerült csatlakozni. Ellenőrizze az internetet.';

  @override
  String get failUnreachable =>
      'Nem sikerült elérni a Mozilla szervereit. Próbáljon másik internetkapcsolatot.';

  @override
  String get failUpstreamProxy =>
      'Nem sikerült elérni a Mozillát a felsőbb szintű proxyn keresztül. Ellenőrizze, hogy fut-e.';

  @override
  String get failInsideVpn =>
      'Ez az internet már egy VPN-en keresztül megy. Kapcsolja ki.';

  @override
  String get failRefused =>
      'A Mozilla szervere elutasította a kapcsolatot. Próbálja újra néhány perc múlva.';

  @override
  String get failLocationRefused =>
      'Ez az ország nem érhető el a fiókja számára. Válasszon másik országot.';

  @override
  String get useRecommendedLocation => 'Az ajánlott helyszín használata';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'Ezt választotta: $chosen, de az IP-címe ezt mutatja: $exit.';
  }

  @override
  String get failSignIn =>
      'A fiók bejelentkezése lejárt. Jelentkezzen be újra a Fiókok oldalon.';

  @override
  String get failQuota =>
      'Az e havi adatkeret elfogyott. Adjon hozzá egy másik fiókot.';

  @override
  String get failNotEntitled =>
      'A Mozilla nem engedi, hogy ez a fiók használja a VPN-t. Adjon hozzá egy másik fiókot.';

  @override
  String get failRegion =>
      'A Mozilla nem nyújtja szolgáltatását az Ön országában.';

  @override
  String get failServer =>
      'A Mozilla szolgáltatásában átmeneti hiba van. Az alkalmazás magától újrapróbálja.';

  @override
  String get failNoAccount =>
      'Egyik fiók sem áll készen. Nyissa meg a Fiókok oldalt.';

  @override
  String get failTestSite =>
      'Csatlakozott a szerverhez, de az oldalak nem nyílnak meg. Próbáljon másik országot.';

  @override
  String get failOther => 'Nem sikerült csatlakozni. Próbálja újra.';

  @override
  String get failNoInternet =>
      'Nincs internet. Ellenőrizze a Wi-Fit vagy a mobiladatot.';

  @override
  String get waitingForNetwork => 'Várakozás az internetkapcsolatra…';

  @override
  String proxyStartFailed(String port) {
    return 'A proxy nem tudott elindulni a(z) $port porton. Válasszon másik portot.';
  }

  @override
  String get connectionSettings => 'Kapcsolati beállítások';

  @override
  String get appModeExclude => 'Kijelöltek VPN nélkül';

  @override
  String get appModeInclude => 'Csak a kijelöltek VPN-nel';

  @override
  String get appModeExcludeHint =>
      'A kijelölt alkalmazások közvetlenül csatlakoznak, nem a VPN-en át: például a külföldi címeket elutasító banki alkalmazások.';

  @override
  String get appModeIncludeHint =>
      'Csak a kijelölt alkalmazások mennek a VPN-en át; a többiek közvetlenül csatlakoznak.';

  @override
  String get modeAllApps => 'Minden alkalmazás';

  @override
  String get modeAllAppsHint => 'Minden alkalmazás a VPN-en megy';

  @override
  String get modeSelectedApps => 'Kiválasztott alkalmazások';

  @override
  String get modeSelectedAppsHint => 'Csak a kiválasztott alkalmazások';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalmazás a VPN-en át',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalmazás közvetlenül',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => 'A telefon teljes forgalma a VPN-en megy.';

  @override
  String fromRegionList(String region) {
    return 'Javasolt: szerepel a(z) $region listán';
  }

  @override
  String get modeProxy => 'Proxy';

  @override
  String get connectionMode => 'Kapcsolati mód';

  @override
  String get modeProxyHint =>
      'Csak a proxy használatára beállított alkalmazások mennek rajta át.';

  @override
  String get modeSystemProxyHint =>
      'A Windows és a legtöbb alkalmazás a proxyn át megy.';

  @override
  String get modeSystemProxyHintOther =>
      'A böngészők és a legtöbb alkalmazás a proxyn át megy.';

  @override
  String get suggestedApps => 'Javasolt alkalmazások';

  @override
  String get showSystemApps => 'Rendszeralkalmazások megjelenítése';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count javasolt alkalmazás kijelölve',
      one: '1 javasolt alkalmazás kijelölve',
      zero: 'A javasolt alkalmazások már ki vannak jelölve',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'Automatikus';

  @override
  String get locationsSection => 'Helyszínek';

  @override
  String get dnsSummaryOk => 'A titkosított DNS működik';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nevet nem sikerült feloldani',
      one: '1 nevet nem sikerült feloldani',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'ezen át: $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'A hálózat DNS-e $count névre szűrő címet adott vissza. Ezeknél az alkalmazás nem használja ezt a DNS-t.',
      one: 'A hálózat DNS-e 1 névre szűrő címet adott vissza. Ennél az alkalmazás nem használja ezt a DNS-t.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'Válasz:';

  @override
  String get dnsNetworkAnswer => 'Hálózati DNS:';

  @override
  String get dnsFiltered => 'szűrt';

  @override
  String get rulesSyntaxTitle => 'Soronként egy szabály';

  @override
  String get ruleDomain => 'Az oldal és aldomainjei';

  @override
  String get ruleFull => 'Pontosan ez a név';

  @override
  String get ruleKeyword => 'A szót tartalmazó nevek';

  @override
  String get ruleGeosite => 'Egy címke oldalai a geo-fájlokban';

  @override
  String get ruleGeoip => 'Egy ország címei a geo-fájlokban';

  @override
  String get ruleIp => 'Egy cím vagy hálózat';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'Csak proxy';

  @override
  String get noNetwork =>
      'Nincs internetkapcsolat. Kapcsolja be a Wi-Fit vagy a mobiladatot.';

  @override
  String get blockAds => 'Hirdetések tiltása';

  @override
  String systemProxyTakenBy(String address) {
    return 'Egy másik program a rendszerproxyt erre állította: $address, így a forgalom nem a VPN-en megy.';
  }

  @override
  String get systemProxyTakenOff =>
      'Egy másik program kikapcsolta a rendszerproxyt, így a forgalom nem a VPN-en megy.';

  @override
  String get setSystemProxyAgain => 'Beállítás újra';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'A $os teljes forgalma a VPN-en át megy.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting =>
      'Várakozás az engedélyre a TUN-szolgáltatás telepítéséhez…';

  @override
  String get tunInstallCancelled =>
      'A TUN módhoz egyszer rendszergazdai engedély kell. Az engedély nem érkezett meg, ezért a mód nem változott.';

  @override
  String tunInstallFailed(String error) {
    return 'A TUN-szolgáltatás telepítése nem sikerült: $error';
  }

  @override
  String get tunStarting => 'A TUN mód indul…';

  @override
  String get tunFailed => 'A TUN mód nem indult el. Újrapróbálkozás…';

  @override
  String get tunLost => 'A TUN mód váratlanul leállt. Újrapróbálkozás…';

  @override
  String get tunNotRunning => 'A TUN-szolgáltatás nem fut. Újrapróbálkozás…';

  @override
  String get tunMissing => 'A TUN-szolgáltatás nincs telepítve.';

  @override
  String get tunOutdated =>
      'A TUN-szolgáltatás régebbi, mint ez az alkalmazás. A TUN mód használatához telepítse újra.';

  @override
  String get tunAppOutdated =>
      'A TUN-szolgáltatás újabb, mint ez az alkalmazás. A TUN mód használatához frissítse az alkalmazást.';

  @override
  String get tunBusy =>
      'Az Arman VPN egy másik példánya használja a TUN módot.';

  @override
  String get tunNoDriver =>
      'A rendszer TUN-illesztőprogramja nem érhető el. Indítsa újra a számítógépet, és próbálja újra.';

  @override
  String get tunInstall => 'Telepítés';

  @override
  String get tunInstallAgain => 'Újratelepítés';

  @override
  String get trayTunMode => 'TUN mód (minden alkalmazás)';

  @override
  String get removeTunService => 'A TUN-szolgáltatás eltávolítása';

  @override
  String get removeTunServiceHint =>
      'Eltávolítja a rendszerszolgáltatást, amelyet a TUN mód használ. A TUN újbóli választása újra telepíti.';

  @override
  String get tunServiceRemoved => 'A TUN-szolgáltatás eltávolítva.';

  @override
  String get tunInstallPrompt =>
      'Az Arman VPN telepíteni szeretné a TUN mód szolgáltatását.';

  @override
  String get tunRemovePrompt =>
      'Az Arman VPN el szeretné távolítani a TUN mód szolgáltatását.';

  @override
  String tunRemoveFailed(String error) {
    return 'A TUN-szolgáltatás eltávolítása nem sikerült: $error';
  }

  @override
  String get sectionTun => 'TUN-beállítások';

  @override
  String get tunPrograms => 'VPN-t megkerülő programok';

  @override
  String get tunProgramsHint =>
      'Közvetlenül csatlakoznak, nem a Mozillán át. Csak VPN nélkül is működő programokhoz.';

  @override
  String get tunProgramsEmpty => 'Még nincs program.';

  @override
  String get addProgram => 'Program hozzáadása';

  @override
  String get programFiles => 'Programok';

  @override
  String get tunProgramAll => 'Teljes forgalom közvetlenül';

  @override
  String get tunProgramAllHint => 'A teljes program közvetlenül csatlakozik.';

  @override
  String get tunProgramUdp => 'Csak UDP közvetlenül';

  @override
  String get tunProgramUdpHint =>
      'Csak az UDP-je csatlakozik közvetlenül; a többi a VPN-en át megy.';

  @override
  String get udpNoticeSetting => 'Értesítés letiltott UDP-ről';

  @override
  String udpNoticeBody(String program) {
    return 'A(z) $program UDP-forgalma nem megy át a VPN-en.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'A(z) $address felsőbb szintű proxy ezen a számítógépen fut, de a programja nem található. Add hozzá a „VPN-t megkerülő programok” listához (Beállítások, TUN), különben a kapcsolatai visszakerülnek a VPN-be.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'A(z) $address felsőbb szintű proxy ezen a számítógépen fut, és TUN módban a kapcsolatai visszakerülnek a VPN-be. Használd a rendszerproxy módot, vagy egy másik eszközön futó proxyt.';
  }

  @override
  String get dontShowAgain => 'Ne mutassa többé';

  @override
  String get addRunningProgram => 'A futó programok közül';

  @override
  String get addProgramFile => 'Fájl kiválasztása…';

  @override
  String get addProgramName => 'Név beírása…';

  @override
  String get programNameHint =>
      'Egy program fájlneve, például steam.exe; a * bármilyen szöveget jelent (a steam* az összes Steam-program).';

  @override
  String get runningProgramsEmpty => 'Más program nem fut.';

  @override
  String get tabLog => 'Napló';

  @override
  String get tabConnections => 'Kapcsolatok';

  @override
  String get connectionsEmpty => 'Még nincs kapcsolat.';

  @override
  String connectionsOpen(int count) {
    return '$count nyitott';
  }

  @override
  String get connTime => 'Idő';

  @override
  String get connRoute => 'Szabály';

  @override
  String get connDestination => 'Cél';

  @override
  String get connInbound => 'Bejövő';

  @override
  String get connProtocol => 'Protokoll';

  @override
  String get connColumns => 'Oszlopok';

  @override
  String get connTraffic => 'Forgalom';

  @override
  String get connDuration => 'Időtartam';

  @override
  String get connRouteVpn => 'Proxy';

  @override
  String get connRouteDirect => 'Közvetlen';

  @override
  String get connRouteBlocked => 'Letiltva';

  @override
  String get connRoutePort => 'Port elutasítva';

  @override
  String get connRouteFailed => 'Sikertelen';

  @override
  String get testRelay => 'Átjátszó ellenőrzése';

  @override
  String get relayTestTitle => 'Átjátszó állapotvizsgálata';

  @override
  String get relayTestHint =>
      'Csak az átjátszót ellenőrzi. Nem küld Mozilla-kérést vagy fiókadatokat.';

  @override
  String get relayTestPassed => 'Az átjátszó kész';

  @override
  String get relayTestFailed => 'Az átjátszó állapota nem igazolható';

  @override
  String get relayTestCopy => 'Jelentés másolása';

  @override
  String get relayTestInterrupted =>
      'A teszt a teljes eredmény beérkezése előtt véget ért.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'Ha a hálózata blokkolja a Mozillát, a kapcsolat a Cloudflare WARP-ján keresztül megy.';

  @override
  String get warpUnavailable => 'Ez a verzió nem tartalmazza a WARP-ot.';

  @override
  String get warpServer => 'WARP-szerver';

  @override
  String get warpSitesSee => 'Amit az oldalak látnak';

  @override
  String get warpLog => 'WARP-napló';

  @override
  String get warpHelped => 'WARP-on keresztül csatlakozva';

  @override
  String get warpNetwork => 'Az Ön hálózata';

  @override
  String get warpTest => 'WARP tesztelése';

  @override
  String get warpTesting => 'Tesztelés…';

  @override
  String get warpTestFailed => 'Nem működött';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'A WARP saját kijárata';

  @override
  String get warpLogCopy => 'Napló másolása';

  @override
  String get warpLogClear => 'Napló törlése';

  @override
  String get warpPath => 'A kapcsolat útja';

  @override
  String get warpOnlyWarnTitle => 'Csak WARP legyen?';

  @override
  String get warpOnlyWarn =>
      'A Mozilla nem lesz használatban, és minden kapcsolat WARP-on át megy. Biztos?';

  @override
  String get warpOnlyConfirm => 'Bekapcsolás';

  @override
  String get warpAdvanced => 'WARP-beállítások';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'Adjon meg egy domaint, például chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      'Adjon meg IP-t és portot, például 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'Javasolt nevek';

  @override
  String get warpSniInUse => 'most használt';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'Szám 576 és 1500 között';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'Csak HTTP/3-mal';

  @override
  String get warpServices => 'WARP-on át menő alkalmazások';

  @override
  String get warpServicesHint =>
      'Amit itt kiválaszt vagy hozzáad, az a Mozilla helyett a WARP-on megy. Ha a WARP nem kapcsolódik, a Mozillán megy.';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'Más oldalak';

  @override
  String get warpRulesHint => 'Domainek vagy IP-k, soronként egy';

  @override
  String get warpOtherPorts => 'Portok, amelyeket a Mozilla nem támogat';

  @override
  String get warpOtherPortsHint =>
      'Ezeken a portokon a TCP- és UDP-forgalom a WARP-on megy.';

  @override
  String get failWarp => 'A WARP utat keres a csatlakozáshoz. Kérjük, várjon.';

  @override
  String get upstreamProxyTest => 'Teszt';

  @override
  String get upstreamProxyWorks => 'A proxy működik';

  @override
  String get upstreamProxyNoAnswer =>
      'Ezen a proxyn át nem jött válasz. Ellenőrizze a címet, a portot és a belépési adatokat.';

  @override
  String get warpMode => 'WARP mód';

  @override
  String get warpModeAuto => 'Automatikus';

  @override
  String get warpModeAutoHint =>
      'Először közvetlenül a Mozillához csatlakozik, ha az nem sikerül, WARP-on át.';

  @override
  String get warpModeAlways => 'Mindig WARP-on át';

  @override
  String get warpModeAlwaysHint =>
      'A Mozillához vezető kapcsolat mindig WARP-on át megy.';

  @override
  String get warpModeOnly => 'Csak WARP';

  @override
  String get warpModeOnlyHint =>
      'A Mozilla kimarad, és minden WARP-on át megy.';

  @override
  String get warpModeOff => 'Ki';

  @override
  String get warpModeOffHint => 'A WARP nincs használatban.';

  @override
  String get failWarpGaveUp => 'A WARP nem tudott csatlakozni. Próbálja újra.';

  @override
  String get resetSettings => 'Beállítások visszaállítása';

  @override
  String get resetSettingsText =>
      'Biztosan vissza szeretne térni az alapértelmezett beállításokhoz?';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get resetSettingsDone => 'A beállítások visszaálltak';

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
