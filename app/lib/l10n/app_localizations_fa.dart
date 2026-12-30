// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'نمای کلی';

  @override
  String get navAccounts => 'حساب‌ها';

  @override
  String get navSettings => 'تنظیمات';

  @override
  String get stateConnected => 'متصل';

  @override
  String get stateConnecting => 'در حال اتصال…';

  @override
  String get stateWaiting => 'در انتظار';

  @override
  String get waitingForAccount =>
      'برای اتصال، در بخش حساب‌ها یک Firefox Account اضافه کنید.';

  @override
  String get waitingForEnabledAccount =>
      'همه حساب‌ها خاموش هستند. یکی را در صفحه حساب‌ها روشن کنید.';

  @override
  String get stateError => 'خطا';

  @override
  String get stateUnknown => 'نامشخص';

  @override
  String get restartProxy => 'راه‌اندازی دوباره پروکسی';

  @override
  String copied(String value) {
    return '$value کپی شد';
  }

  @override
  String get activeAccount => 'حساب فعال';

  @override
  String get noActiveAccount => 'حساب فعالی نیست';

  @override
  String get quotaNotRead => 'حجم هنوز خوانده نشده';

  @override
  String get unlimited => 'نامحدود';

  @override
  String usedOf(String used, String limit) {
    return '$used از $limit مصرف شده';
  }

  @override
  String resets(String date) {
    return 'ریست در $date';
  }

  @override
  String switchAt(int percent) {
    return 'تعویض حساب در $percent٪';
  }

  @override
  String get publicIp => 'IP عمومی';

  @override
  String get testConnection => 'تست اتصال';

  @override
  String get testing => 'در حال تست…';

  @override
  String get testFailed => 'ناموفق';

  @override
  String milliseconds(int value) {
    return '$value میلی‌ثانیه';
  }

  @override
  String get justNow => 'همین الان';

  @override
  String minutesAgo(int n) {
    return '$n دقیقه پیش';
  }

  @override
  String hoursAgo(int n) {
    return '$n ساعت پیش';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیش',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'ساعت $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d روز و $h ساعت';
  }

  @override
  String durationHours(int h, int m) {
    return '$h ساعت و $m دقیقه';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m دقیقه و $s ثانیه';
  }

  @override
  String durationSeconds(int s) {
    return '$s ثانیه';
  }

  @override
  String accountsGuide(String size) {
    return 'هر حساب Firefox ماهی $size حجم دارد. می‌توانید چند حساب اضافه کنید؛ وقتی حجم یکی تمام شود، برنامه خودش به حساب بعدی می‌رود.';
  }

  @override
  String get accountsGuideUnlimited =>
      'حجم ماهانه حساب‌های Firefox در حال حاضر نامحدود است.';

  @override
  String accountsOrderNote(int percent) {
    return 'به ترتیب همین فهرست؛ هر حساب تا $percent٪ و آخرین حساب تا تمام شدن حجم.';
  }

  @override
  String get addAccount => 'افزودن حساب';

  @override
  String lowQuotaNotice(String size) {
    return 'حجم این حساب رو به اتمام است. با افزودن یک حساب دیگر، $size حجم بیشتر خواهید داشت.';
  }

  @override
  String get noAccounts => 'هنوز حسابی نیست';

  @override
  String get noAccountsHint => 'برای اتصال یک Firefox Account اضافه کنید.';

  @override
  String get delayTestFailed =>
      'تاخیر سرورها اندازه‌گیری نشد. اینترنت را بررسی کنید.';

  @override
  String get delayFromLastTest => 'از تست قبلی';

  @override
  String get createAccountTitle => 'حساب Firefox ندارید؟';

  @override
  String get createAccountHint =>
      'در accounts.firefox.com یک حساب رایگان بسازید، بعد برگردید و «افزودن حساب» را بزنید.';

  @override
  String get moveUp => 'بالا بردن';

  @override
  String get moveDown => 'پایین بردن';

  @override
  String get statusActive => 'فعال';

  @override
  String get statusReady => 'آماده';

  @override
  String get statusNeedsSignIn => 'نیاز به ورود';

  @override
  String get statusRefused => 'رد شده';

  @override
  String get statusReserved => 'رزرو';

  @override
  String get statusUnavailable => 'در دسترس نیست';

  @override
  String statusUnavailableUntil(String date) {
    return 'تا $date در دسترس نیست';
  }

  @override
  String get statusDisabled => 'غیرفعال';

  @override
  String get statusEnabled => 'فعال';

  @override
  String get useNow => 'انتخاب';

  @override
  String get signInAgain => 'ورود دوباره';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'حجم این حساب به $percent٪ رسید و حساب بعدی فعال شد.';
  }

  @override
  String get reasonQuotaExhausted =>
      'حجم این ماه تمام شده؛ بعد از ریست ماهانه دوباره استفاده می‌شود.';

  @override
  String get reasonSignInRequired =>
      'برای استفاده از این حساب، دوباره وارد شوید.';

  @override
  String get reasonSignInConfirm =>
      'موزیلا می‌خواهد ورود تایید شود: «ورود دوباره» را بزنید (فقط کد لازم است).';

  @override
  String reasonSignInFailed(String detail) {
    return 'ورود خودکار ناموفق بود ($detail). دوباره وارد شوید.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'ورود خودکار قبلی کمی بعد از کار افتاد؛ تلاش بعدی ساعت $time است.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'ورود خودکار کامل نشد ($detail)؛ ساعت $time دوباره تلاش می‌شود.';
  }

  @override
  String get reasonNotEntitled =>
      'موزیلا این حساب را قبول نکرد. یک بار دوباره وارد آن شوید؛ اگر باز قبول نشد، موزیلا به این حساب VPN نمی‌دهد (معمولا حساب‌هایی با ایمیل موقت) و باید حساب دیگری اضافه کنید.';

  @override
  String get more => 'بیشتر';

  @override
  String get refreshQuota => 'به‌روزرسانی حجم';

  @override
  String get remove => 'حذف';

  @override
  String get removeTitle => 'حساب حذف شود؟';

  @override
  String removeBody(String name) {
    return '$name و اطلاعات ورود ذخیره‌شده آن از این کامپیوتر حذف می‌شود. بعدا می‌توانید دوباره اضافه‌اش کنید.';
  }

  @override
  String get unlimitedQuota => 'حجم نامحدود';

  @override
  String get signInTitle => 'ورود';

  @override
  String get signInIntro => 'با Firefox Account وارد شوید.';

  @override
  String get email => 'ایمیل';

  @override
  String get emailInvalid => 'ایمیل حساب را وارد کنید';

  @override
  String get password => 'رمز عبور';

  @override
  String get passwordEmpty => 'رمز عبور را وارد کنید';

  @override
  String get show => 'نمایش';

  @override
  String get hide => 'پنهان';

  @override
  String get signIn => 'ورود';

  @override
  String get continueLabel => 'ادامه';

  @override
  String get done => 'تمام';

  @override
  String get close => 'بستن';

  @override
  String get noBrowserTitle => 'این دستگاه مرورگر ندارد';

  @override
  String get noBrowserText => 'این آدرس را روی گوشی یا کامپیوتر باز کنید:';

  @override
  String get cancel => 'انصراف';

  @override
  String get tryAgain => 'تلاش دوباره';

  @override
  String get signingIn => 'در حال ورود…';

  @override
  String get accountReady => 'حساب آماده است';

  @override
  String get accountReadyHint => 'به انتهای فهرست حساب‌ها اضافه شد.';

  @override
  String get captchaLabel => 'حروف داخل تصویر';

  @override
  String get codeLabel => 'کد';

  @override
  String get captchaBroken => 'تصویر CAPTCHA نمایش داده نشد.';

  @override
  String stepEmailCode(String email) {
    return 'موزیلا یک کد به $email فرستاد. آن را اینجا وارد کنید.';
  }

  @override
  String get stepTotp => 'کد برنامه احراز هویت (Authenticator) را وارد کنید.';

  @override
  String stepUnblockCode(String email) {
    return 'موزیلا این ورود را غیرعادی می‌داند و یک کد رفع مسدودی به $email فرستاد. آن را اینجا وارد کنید.';
  }

  @override
  String get stepCaptcha => 'حروف داخل تصویر را وارد کنید.';

  @override
  String stepEmailLink(String email) {
    return 'لینک تاییدی را که موزیلا به $email فرستاد باز کنید. ادامه کار خودکار است.';
  }

  @override
  String get signInFailed => 'حساب اضافه نشد.';

  @override
  String get signInCancelled => 'ورود لغو شد.';

  @override
  String get signInNoAccount => 'هیچ Firefox Account با این ایمیل وجود ندارد.';

  @override
  String get signInNoAccountHint =>
      'ایمیل را بررسی کنید، یا با همین ایمیل یک Firefox Account رایگان در سایت موزیلا بسازید، آن را از صندوق ایمیلتان تایید کنید و بعد اینجا اضافه‌اش کنید.';

  @override
  String get createAccountButton => 'ساخت Firefox Account';

  @override
  String get signInWrongPassword => 'رمز عبور اشتباه است.';

  @override
  String get signInNoPassword =>
      'این حساب رمز ندارد؛ با گوگل یا اپل ساخته شده است. یک رمز بگذارید و بعد با همان رمز اینجا وارد شوید.';

  @override
  String get setPasswordButton => 'ساختن رمز';

  @override
  String get signInTooManyAttempts =>
      'تلاش‌ها بیش از حد بود. کمی صبر کنید و دوباره امتحان کنید.';

  @override
  String get signInUnblockRejected =>
      'کد رفع مسدودی پذیرفته نشد. کد آخرین ایمیل موزیلا را وارد کنید.';

  @override
  String get signInWrongCode =>
      'کد اشتباه است یا منقضی شده. کد آخرین ایمیل موزیلا را وارد کنید؛ با ارسال کد جدید، کد قبلی دیگر کار نمی‌کند.';

  @override
  String get signInWrongTotp =>
      'کد اشتباه است. کدی را که الان برنامه احراز هویت نشان می‌دهد وارد کنید.';

  @override
  String get signInTooManyCodes =>
      'کدهای اشتباه زیادی وارد شد. ورود را از اول شروع کنید.';

  @override
  String get signInTimedOut => 'ورود بیش از حد طول کشید. دوباره شروع کنید.';

  @override
  String get signInNetwork =>
      'به موزیلا وصل نشد. اینترنت را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get signInDns =>
      'DNS جواب نداد. در تنظیمات، DNS سیستم را روشن کنید یا تنظیمات را به حالت پیش‌فرض برگردانید.';

  @override
  String get coreConnecting => 'در حال اتصال به هسته…';

  @override
  String get coreLost => 'ارتباط با هسته قطع شد. در حال تلاش دوباره…';

  @override
  String get cantReachCore => 'دسترسی به هسته ممکن نیست';

  @override
  String get startingCore => 'در حال اجرای هسته…';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String errNoCore(String path) {
    return 'برنامه هسته کنار اپ پیدا نشد ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'هسته متوقف شد: $detail';
  }

  @override
  String get errNotAnswering => 'هسته پاسخ نمی‌دهد.';

  @override
  String get errRefused => 'هسته اپ را نپذیرفت؛ شاید متعلق به نسخه دیگری باشد.';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsNoMatch => 'چیزی پیدا نشد';

  @override
  String get sectionGeneral => 'عمومی';

  @override
  String get language => 'زبان';

  @override
  String get languageSystem => 'پیش‌فرض سیستم';

  @override
  String get theme => 'تم';

  @override
  String get themeSystem => 'سیستم';

  @override
  String get themeLight => 'روشن';

  @override
  String get themeDark => 'تیره';

  @override
  String get closeBehavior => 'هنگام بستن پنجره';

  @override
  String get closeAsk => 'هر بار بپرس';

  @override
  String get closeTray => 'پنهان شدن کنار ساعت';

  @override
  String get closeQuit => 'خروج از برنامه';

  @override
  String get sectionConnection => 'اتصال';

  @override
  String get localProxy => 'پروکسی محلی';

  @override
  String get systemProxy => 'پروکسی سیستم';

  @override
  String get sectionRouting => 'مسیریابی';

  @override
  String get routingDirect => 'اتصال مستقیم برای سایت‌های داخلی';

  @override
  String get routingDirectHint =>
      'سایت‌ها و IP های کشور انتخاب‌شده از VPN عبور نمی‌کنند: سریع‌تر باز می‌شوند و از حجم کم نمی‌کنند.';

  @override
  String get region => 'کشور';

  @override
  String get regionIr => 'ایران';

  @override
  String get regionCn => 'چین';

  @override
  String get regionRu => 'روسیه';

  @override
  String get regionAf => 'افغانستان';

  @override
  String get regionTr => 'ترکیه';

  @override
  String get regionId => 'اندونزی';

  @override
  String get regionBr => 'برزیل';

  @override
  String get regionNone => 'هیچ‌کدام';

  @override
  String get saved => 'ذخیره شد';

  @override
  String get dataFolder => 'پوشه داده';

  @override
  String get openFolder => 'باز کردن پوشه';

  @override
  String get unofficialNote => 'کلاینت غیررسمی. وابسته به Mozilla نیست.';

  @override
  String get closeTitle => 'پنجره بسته شود؟';

  @override
  String get closeBody =>
      'وقتی برنامه کنار ساعت پنهان باشد، VPN وصل می‌ماند. با خروج، قطع می‌شود.';

  @override
  String get rememberChoice => 'انتخابم را به خاطر بسپار';

  @override
  String get minimizeToTray => 'پنهان شدن کنار ساعت';

  @override
  String get quit => 'خروج';

  @override
  String get trayOpen => 'باز کردن';

  @override
  String get trayQuit => 'خروج';

  @override
  String get trayProxyOnly => 'فقط سرویس پروکسی';

  @override
  String get traySetSystemProxy => 'تنظیم پروکسی سیستم';

  @override
  String errPortInUse(String port) {
    return 'پورت $port در اختیار برنامه دیگری است و اپ نمی‌تواند به هسته‌اش وصل شود.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'پورت $port در اختیار برنامه دیگری است و پروکسی اجرا نمی‌شود.';
  }

  @override
  String get changePort => 'تغییر پورت';

  @override
  String get portDialogTitle => 'انتخاب پورت';

  @override
  String portDialogBody(String port) {
    return 'پورت $port اشغال است. یک پورت آزاد در زیر پیشنهاد شده؛ می‌توانید پورت دیگری هم وارد کنید.';
  }

  @override
  String get portChangeBody =>
      'برنامه‌ها به این پورت وصل می‌شوند. یک پورت بین 1024 تا 65535 انتخاب کنید.';

  @override
  String get portLabel => 'پورت';

  @override
  String get portInvalid => 'یک پورت بین 1024 تا 65535 وارد کنید';

  @override
  String get portBusy => 'این پورت هم اشغال است';

  @override
  String get portInUse => 'برنامه دیگری از این پورت استفاده می‌کند';

  @override
  String get save => 'ذخیره';

  @override
  String get proxyPort => 'پورت پروکسی';

  @override
  String get appPort => 'پورت اپ';

  @override
  String get welcomeTitle => 'خوش آمدید';

  @override
  String get welcomeBody =>
      'زبان و کشورتان را انتخاب کنید. سایت‌های کشورتان مستقیم و بدون VPN باز می‌شوند؛ سریع‌تر است و از حجم کم نمی‌کند.';

  @override
  String get start => 'شروع';

  @override
  String routingSuggestTitle(String country) {
    return 'مسیریابی مستقیم برای $country؟';
  }

  @override
  String routingSuggestBody(String country) {
    return 'سایت‌ها و IP های $country مستقیم و بدون VPN باز می‌شوند. بعدا در بخش مسیریابی قابل تغییر است.';
  }

  @override
  String get yes => 'بله';

  @override
  String get notNow => 'فعلا نه';

  @override
  String get navServers => 'سرورها';

  @override
  String get navLogs => 'لاگ‌ها';

  @override
  String get realDelay => 'تاخیر واقعی';

  @override
  String noticePort(String port) {
    return 'پروکسی موزیلا به پورت $port وصل نمی‌شود. فقط پورت‌های 80، 443، 8080 و 8443 از VPN عبور می‌کنند.';
  }

  @override
  String get noticeCommand => 'این نوع اتصال در VPN پشتیبانی نمی‌شود.';

  @override
  String noticeTimes(int count, String time) {
    return '$count بار، آخرین بار $time';
  }

  @override
  String get dismiss => 'بستن';

  @override
  String get modeRecommended => 'پیشنهادی';

  @override
  String get modeFastest => 'سریع‌ترین';

  @override
  String get modeRecommendedHint => 'موزیلا لوکیشن را برایتان انتخاب می‌کند.';

  @override
  String get modeFastestHint => 'لوکیشنی با کمترین تاخیر در هر اتصال.';

  @override
  String get testDelay => 'تست تاخیر واقعی';

  @override
  String get testingDelay => 'در حال تست… ممکن است یک دقیقه طول بکشد';

  @override
  String get search => 'جستجو';

  @override
  String get noAnswer => 'بی‌پاسخ';

  @override
  String get noLocationAnswered =>
      'هیچ سروری جواب نداد؛ سرورها روی این اینترنت فیلتر هستند. WARP را در تنظیمات روشن کنید تا برنامه از طریق آن تست کند.';

  @override
  String get noLocationAnsweredWarp =>
      'هیچ سروری جواب نداد، حتی از طریق WARP. اینترنت دیگری را امتحان کنید.';

  @override
  String get noLocationAnsweredPlain =>
      'هیچ سروری جواب نداد. اینترنت دیگری را امتحان کنید.';

  @override
  String get noLocationAnsweredWarpLater =>
      'هیچ سروری جواب نداد. WARP هنوز در حال پیدا کردن راه است؛ کمی بعد دوباره تست کنید.';

  @override
  String get dataUsage => 'مصرف داده';

  @override
  String get usageToday => 'امروز';

  @override
  String get usageYesterday => 'دیروز';

  @override
  String get usageNone => 'هنوز مصرفی ثبت نشده است.';

  @override
  String get usageDown => 'دانلود';

  @override
  String get usageUp => 'آپلود';

  @override
  String get usageVpn => 'ترافیک VPN';

  @override
  String get usageDirect => 'ترافیک مستقیم';

  @override
  String get usageReset => 'ریست مصرف داده';

  @override
  String get usageResetTitle => 'ریست مصرف داده';

  @override
  String get usageResetBody =>
      'آمار مصرف همه روزها پاک می‌شود و قابل برگشت نیست.';

  @override
  String get usageResetConfirm => 'ریست';

  @override
  String get usageTotal => 'مجموع';

  @override
  String get usageAll => 'همه';

  @override
  String get usageWeek => '۷ روز اخیر';

  @override
  String get usageMonth => '۳۰ روز اخیر';

  @override
  String usagePage(int page, int pages) {
    return 'صفحه $page از $pages';
  }

  @override
  String get usageNewer => 'روزهای جدیدتر';

  @override
  String get usageOlder => 'روزهای قدیمی‌تر';

  @override
  String delayProgress(int done, int total) {
    return '$done از $total تست شد';
  }

  @override
  String get stopDelayTest => 'توقف';

  @override
  String testedAgo(String ago) {
    return 'تست‌شده $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$answered از $total پاسخ دادند';
  }

  @override
  String get noServers =>
      'هنوز سروری نیست. وقتی هسته به موزیلا وصل شود، سرورها نمایش داده می‌شوند.';

  @override
  String get levelAll => 'همه';

  @override
  String get filter => 'فیلتر';

  @override
  String get follow => 'اسکرول خودکار';

  @override
  String get clear => 'پاک کردن';

  @override
  String get copyAll => 'کپی';

  @override
  String get logsCopied => 'لاگ‌ها کپی شد';

  @override
  String get noLogs => 'هنوز لاگی نیست.';

  @override
  String get sectionAccounts => 'تعویض خودکار حساب';

  @override
  String get switchThreshold => 'تعویض حساب در';

  @override
  String get switchThresholdHint =>
      'وقتی این مقدار از حجم مصرف شود، حساب بعدی جایگزین می‌شود.';

  @override
  String get signInMethod => 'روش ورود';

  @override
  String get signInMethodBrowser => 'ورود با مرورگر';

  @override
  String get signInMethodApi => 'ورود مستقیم';

  @override
  String get browserSignInBroken => 'صفحه ورود باز نشد.';

  @override
  String get browserSignInBlocked =>
      'موزیلا درخواست نهایی افزودن حساب را نپذیرفت (خطای ۴۰۶).';

  @override
  String get browserSignInFallback => 'ورود با ایمیل و رمز عبور';

  @override
  String get backupExport => 'گرفتن بک‌آپ';

  @override
  String get backupImport => 'ایمپورت بک‌آپ';

  @override
  String backupSaved(String name) {
    return 'بک‌آپ ذخیره شد: $name';
  }

  @override
  String get backupImportTitle => 'این حساب‌ها اضافه شوند؟';

  @override
  String get backupAccountExists => 'از قبل هست؛ ورودش از بک‌آپ گرفته می‌شود';

  @override
  String get backupImportAction => 'افزودن';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حساب اضافه شد',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'سرورهای DNS';

  @override
  String get dnsSystem => 'سیستم';

  @override
  String get dnsAuto => 'خودکار (Cloudflare، Google، Quad9)';

  @override
  String get dnsCustom => 'سفارشی';

  @override
  String get dnsCustomHint =>
      'هر خط یکی: https://…/dns-query، tls://… یا یک نشانی IP.';

  @override
  String get dnsFallback => 'استفاده از DNS سیستم اگر این‌ها پاسخ ندهند';

  @override
  String get testDns => 'تست DNS';

  @override
  String get transport => 'پروتکل';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'نسخه IP';

  @override
  String get ipVersionAuto => 'خودکار (اول IPv4، بعد IPv6)';

  @override
  String get ipVersionDual => 'هر دو هم‌زمان (Dual-Stack)';

  @override
  String get ipVersionV6First => 'اول IPv6، بعد IPv4';

  @override
  String get ipVersionV4 => 'فقط IPv4';

  @override
  String get ipVersionV6 => 'فقط IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'اندازه بسته‌های رابط VPN، از ۱۲۸۰ تا ۹۰۰۰. خالی: خودکار.';

  @override
  String get tunMtuInvalid => 'عددی از ۱۲۸۰ تا ۹۰۰۰، یا خالی';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'مستقیم';

  @override
  String get directRulesHint =>
      'سایت‌ها و آدرس‌های این فهرست بدون VPN و مستقیم با اینترنت خودتان باز می‌شوند.';

  @override
  String get restoreRegionRules => 'بازگرداندن قوانین کشور';

  @override
  String get blockRules => 'مسدود';

  @override
  String get blockRulesHint =>
      'سایت‌ها و آدرس‌های این فهرست مسدود می‌شوند؛ مثلا تبلیغات یا سایت‌هایی که نمی‌خواهید هیچ‌وقت باز شوند.';

  @override
  String get proxyRules => 'همیشه از پروکسی';

  @override
  String get proxyRulesHint =>
      'سایت‌ها و آدرس‌های این فهرست همیشه از پروکسی می‌روند، حتی اگر در فهرست مستقیم یا مسدود هم باشند.';

  @override
  String get rulesTitle => 'قوانین';

  @override
  String get ruleSyntaxTitle => 'راهنمای نوشتن قانون';

  @override
  String get resolveDomains => 'اعمال قوانین IP روی دامنه‌ها';

  @override
  String get routingLists => 'فایل‌های Geo';

  @override
  String routingMissingTags(String rules) {
    return 'این قانون‌ها کنار گذاشته شدند، چون لیست‌ها چنین تگی ندارند: $rules. شاید منبع لیست دیگری آن را داشته باشد.';
  }

  @override
  String get listSourceNoIranTitle => 'این لیست برای ایران کامل نیست';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source لیست سایت‌های ایرانی را ندارد و این سایت‌ها از VPN رد می‌شوند. برای ایران، $better بهتر است.';
  }

  @override
  String get listSourceNoIranConfirm => 'استفاده کن';

  @override
  String get listSource => 'منبع فهرست‌ها';

  @override
  String get listSourceCustom => 'تنظیم دستی';

  @override
  String listsUpdatedAgo(String ago) {
    return 'به‌روزرسانی: $ago';
  }

  @override
  String get updateLists => 'به‌روزرسانی فایل‌های Geo';

  @override
  String get listsUpdated => 'فایل‌های Geo به‌روز شدند.';

  @override
  String get testDestination => 'بررسی مسیر یک سایت';

  @override
  String get destinationHint => 'یک نام، نشانی یا URL';

  @override
  String get check => 'بررسی';

  @override
  String get routeDirect => 'مستقیم وصل می‌شود';

  @override
  String get routeProxy => 'از VPN عبور می‌کند';

  @override
  String get routeBlock => 'مسدود';

  @override
  String ruleMatched(String rule) {
    return 'قانون: $rule';
  }

  @override
  String get portRefusedNote => 'پروکسی موزیلا به این پورت وصل نمی‌شود.';

  @override
  String get sectionAdvanced => 'پیشرفته';

  @override
  String get tlsFragment => 'فرگمنت TLS';

  @override
  String get tlsFragmentAuto => 'خودکار';

  @override
  String get tlsFragmentAutoHint => 'اگر اتصال عادی نشد، بقیه را امتحان می‌کند';

  @override
  String get tlsFragmentOff => 'غیرفعال';

  @override
  String get tlsFragmentFirstByte => 'بایت اول';

  @override
  String get tlsFragmentSni => 'نام سرور (SNI)';

  @override
  String get tlsFragmentFirstByteHint => 'جدا کردن هدر TLS از بایت اول';

  @override
  String get tlsFragmentSniHint => 'نام سرور در چند بسته TCP';

  @override
  String get tlsFragmentRecord => 'دو تکه کردن TLS';

  @override
  String get tlsFragmentRecordHint => 'نام سرور در دو تکه TLS';

  @override
  String get tlsFragmentOffHint => 'اتصال عادی TLS';

  @override
  String get sectionBypass => 'اگر موزیلا مسدود است';

  @override
  String get sharedRelay => 'رله اشتراکی';

  @override
  String get sharedRelayHint =>
      'اگر موزیلا دسترسی از منطقه شما را محدود کرده، از رله‌های اشتراکی برنامه استفاده می‌شود. رله شخصیِ فعال در اولویت است.';

  @override
  String get personalRelay => 'رله شخصی';

  @override
  String get apiRelay => 'سرور رله';

  @override
  String get apiRelayUse => 'استفاده از سرور رله';

  @override
  String get apiRelayHint =>
      'Cloudflare Worker خودتان، یا فایل relay.php روی هاست خودتان.\nفقط وقتی موزیلا مستقیم جواب ندهد استفاده می‌شود: لاگین، حساب‌ها و لیست سرورها از آن عبور می‌کنند، نه ترافیک VPN.';

  @override
  String get upstreamProxy => 'پروکسی بالادستی';

  @override
  String get upstreamProxyOn => 'پروکسی بالادستی روشن است';

  @override
  String get upstreamProxyAddress => 'آدرس پروکسی';

  @override
  String get upstreamProxyPort => 'پورت';

  @override
  String get upstreamProxyHint =>
      'اتصال به موزیلا از این پروکسی عبور می‌کند؛ برای شبکه‌هایی که موزیلا را مسدود یا کند می‌کنند.\nاگر پروکسی روی همین دستگاه است، آن را از VPN خارج کنید.';

  @override
  String get upstreamProxyInvalid =>
      'آدرس پروکسی را وارد کنید؛ مثلا 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'پورتی بین 1 تا 65535 وارد کنید.';

  @override
  String get upstreamProxyOwn =>
      'این پروکسی خود همین برنامه است. پروکسی دیگری وارد کنید.';

  @override
  String get apiRelayInvalid => 'باید یک آدرس https:// باشد.';

  @override
  String get listenAddress => 'دسترسی به پروکسی';

  @override
  String get listenLocal => '127.0.0.1 · فقط همین دستگاه';

  @override
  String get listenAll => '0.0.0.0 · همه شبکه‌ها (LAN)';

  @override
  String get proxyUsername => 'نام کاربری پروکسی';

  @override
  String get proxyPassword => 'رمز عبور پروکسی';

  @override
  String get proxyLoginHint =>
      'برنامه‌ها برای استفاده از پروکسی باید این‌ها را وارد کنند. برای استفاده بدون رمز، هر دو را خالی بگذارید.';

  @override
  String get loginBothOrNone => 'هر دو را پر کنید، یا هر دو را خالی بگذارید.';

  @override
  String get proxyLogin => 'نام کاربری و رمز پروکسی';

  @override
  String get idleSleep => 'توقف موقت هنگام عدم استفاده';

  @override
  String get sleepNever => 'هرگز';

  @override
  String sleepMinutes(int count) {
    return '$count دقیقه';
  }

  @override
  String get sleepHour => '۱ ساعت';

  @override
  String get showPublicIp => 'نمایش IP عمومی';

  @override
  String get speedInNotification => 'نمایش سرعت در اعلان';

  @override
  String get showAppModeSwitch => 'تغییر سریع حالت VPN';

  @override
  String get liveTraffic => 'سرعت لحظه‌ای';

  @override
  String get totalTraffic => 'ترافیک کل';

  @override
  String get verboseLogs => 'لاگ کامل';

  @override
  String get webDashboard => 'داشبورد وب';

  @override
  String get webDashboardOpen => 'باز کردن';

  @override
  String get webDashboardHint => 'تنظیمات پیشرفته و ابزارهای بیشتر';

  @override
  String numberInvalid(int min, int max) {
    return 'عددی از $min تا $max وارد کنید';
  }

  @override
  String get notifySwitchedTitle => 'حساب عوض شد';

  @override
  String notifySwitchedBody(String name) {
    return 'الان از $name استفاده می‌شود.';
  }

  @override
  String get notifySignInTitle => 'نیاز به ورود';

  @override
  String get notifySignInBody =>
      'یکی از حساب‌ها باید در صفحه حساب‌ها دوباره وارد شود.';

  @override
  String get navAbout => 'درباره';

  @override
  String get appVersionLabel => 'نسخه برنامه';

  @override
  String get coreVersionLabel => 'نسخه هسته';

  @override
  String get checkUpdates => 'بررسی به‌روزرسانی';

  @override
  String get checkingUpdates => 'در حال بررسی…';

  @override
  String get upToDate => 'آخرین نسخه را دارید.';

  @override
  String updateAvailable(String version) {
    return 'نسخه $version منتشر شده است.';
  }

  @override
  String updateRequired(String version) {
    return 'لطفا به نسخه $version به‌روزرسانی کنید. این به‌روزرسانی ضروری است.';
  }

  @override
  String get download => 'دانلود';

  @override
  String updateCheckFailed(String error) {
    return 'بررسی به‌روزرسانی ممکن نشد: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'اتصال به GitHub برقرار نشد. اتصال اینترنت را بررسی کنید و دوباره امتحان کنید.';

  @override
  String get updateNow => 'به‌روزرسانی';

  @override
  String updateDownloading(String version) {
    return 'در حال دانلود نسخه $version…';
  }

  @override
  String updateReady(String version) {
    return 'نسخه $version آماده نصب است.';
  }

  @override
  String updateInstalling(String version) {
    return 'در حال نصب نسخه $version؛ برنامه بسته و دوباره باز می‌شود.';
  }

  @override
  String updateFailed(String version) {
    return 'به‌روزرسانی به نسخه $version انجام نشد.';
  }

  @override
  String updateDone(String version) {
    return 'برنامه به نسخه $version به‌روز شد.';
  }

  @override
  String updateRolledBack(String version) {
    return 'به‌روزرسانی به نسخه $version کامل نشد و برنامه به نسخه قبلی برگشت.';
  }

  @override
  String updateDenied(String version) {
    return 'سیستم اجازه نداد برنامه فایل‌هایش را عوض کند و نسخه $version نصب نشد. آن را دانلود کنید و دستی نصب کنید.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS اجازه نداد برنامه خودش را به نسخه $version به‌روز کند. در System Settings › Privacy & Security › App Management به Arman VPN اجازه دهید، یا نسخه جدید را دانلود کنید.';
  }

  @override
  String get repoNotSet => 'آدرس مخزن گیت‌هاب هنوز تنظیم نشده است.';

  @override
  String get sourceCode => 'کد منبع';

  @override
  String get tapToConnect => 'برای اتصال کلیک کنید';

  @override
  String get tapToDisconnect => 'برای قطع اتصال کلیک کنید';

  @override
  String get startOnBoot => 'اجرا با روشن شدن سیستم';

  @override
  String get connectOnStartup => 'اتصال خودکار هنگام روشن شدن';

  @override
  String get autostartShowsWindow => 'نمایش پنجره برنامه';

  @override
  String get proxyServiceActive => 'سرویس پروکسی فعال';

  @override
  String get navHome => 'خانه';

  @override
  String get groupApp => 'برنامه';

  @override
  String get groupNetwork => 'شبکه';

  @override
  String get stateOff => 'قطع';

  @override
  String get tapToConnectPhone => 'برای اتصال ضربه بزنید';

  @override
  String get tapToDisconnectPhone => 'برای قطع اتصال ضربه بزنید';

  @override
  String get tapToConnectTv => 'برای اتصال OK را بزنید';

  @override
  String get tapToDisconnectTv => 'برای قطع اتصال OK را بزنید';

  @override
  String lanAddress(String address) {
    return 'شبکه محلی $address';
  }

  @override
  String get recommendedLocation => 'لوکیشن پیشنهادی';

  @override
  String dataLeftOf(String limit) {
    return 'از $limit';
  }

  @override
  String get homeLocation => 'لوکیشن';

  @override
  String get connectedTo => 'متصل به';

  @override
  String get vpnNotAllowed =>
      'VPN به اجازه شما نیاز دارد. دوباره دکمه را بزنید و اجازه دهید.';

  @override
  String get dataUsedTitle => 'حجم مصرف‌شده';

  @override
  String get monthlyData => 'حجم';

  @override
  String get bypassApps => 'انتخاب برنامه‌ها';

  @override
  String get appClipboardImport => 'وارد کردن از کلیپ‌بورد';

  @override
  String get appClipboardExport => 'کپی در کلیپ‌بورد';

  @override
  String get appClipboardUnavailable => 'دسترسی به کلیپ‌بورد ممکن نبود.';

  @override
  String get appClipboardNoMatches =>
      'نام‌های بسته در کلیپ‌بورد با هیچ برنامه نصب‌شده‌ای مطابقت ندارند.';

  @override
  String get appClipboardMerge => 'ادغام';

  @override
  String get appClipboardReplace => 'جایگزینی';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برنامه نصب‌شده پیدا شد.',
    );
    return '$_temp0 به فهرست فعلی اضافه شوند یا جای آن را بگیرند؟';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برنامه وارد شد.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نام بسته کپی شد.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'اتصال برقرار نشد. اینترنت را بررسی کنید.';

  @override
  String get failUnreachable =>
      'اتصال به سرورهای موزیلا برقرار نشد. اینترنت دیگری را امتحان کنید.';

  @override
  String get failUpstreamProxy =>
      'اتصال به موزیلا از طریق پروکسی بالادستی برقرار نشد. روشن بودن پروکسی را بررسی کنید.';

  @override
  String get failInsideVpn =>
      'این اینترنت از قبل از یک VPN عبور می‌کند. آن را خاموش کنید.';

  @override
  String get failRefused =>
      'سرور موزیلا اتصال را رد کرد. چند دقیقه دیگر دوباره امتحان کنید.';

  @override
  String get failLocationRefused =>
      'این کشور برای حساب شما باز نیست. کشور دیگری انتخاب کنید.';

  @override
  String get useRecommendedLocation => 'استفاده از لوکیشن پیشنهادی';

  @override
  String exitMismatch(String exit, String chosen) {
    return '$chosen را انتخاب کردید، اما IP شما مال $exit است.';
  }

  @override
  String get failSignIn =>
      'ورود این حساب منقضی شده. از صفحه حساب‌ها دوباره وارد شوید.';

  @override
  String get failQuota => 'حجم این ماه تمام شده. حساب دیگری اضافه کنید.';

  @override
  String get failNotEntitled =>
      'این حساب از طرف موزیلا اجازه VPN ندارد. حساب دیگری اضافه کنید.';

  @override
  String get failRegion => 'سرویس موزیلا در کشور شما ارائه نمی‌شود.';

  @override
  String get failServer =>
      'سرویس موزیلا موقتا مشکل دارد. برنامه خودش دوباره تلاش می‌کند.';

  @override
  String get failNoAccount => 'هیچ حسابی آماده نیست. صفحه حساب‌ها را باز کنید.';

  @override
  String get failTestSite =>
      'به سرور وصل شد، اما سایت‌ها باز نمی‌شوند. کشور دیگری را امتحان کنید.';

  @override
  String get failOther => 'اتصال برقرار نشد. دوباره امتحان کنید.';

  @override
  String get failNoInternet =>
      'اینترنت وصل نیست. Wi-Fi یا اینترنت موبایل را بررسی کنید.';

  @override
  String get waitingForNetwork => 'منتظر اتصال اینترنت…';

  @override
  String proxyStartFailed(String port) {
    return 'پروکسی روی پورت $port اجرا نشد. پورت دیگری انتخاب کنید.';
  }

  @override
  String get connectionSettings => 'تنظیمات اتصال';

  @override
  String get appModeExclude => 'اتصال مستقیم برنامه‌های انتخاب‌شده';

  @override
  String get appModeInclude => 'فقط برنامه‌های انتخاب‌شده از VPN';

  @override
  String get appModeExcludeHint =>
      'برنامه‌های انتخاب‌شده مستقیم وصل می‌شوند، نه از VPN؛ مثلا اپ‌های بانکی که آدرس خارجی را نمی‌پذیرند.';

  @override
  String get appModeIncludeHint =>
      'فقط برنامه‌های انتخاب‌شده از VPN عبور می‌کنند؛ بقیه مستقیم وصل می‌شوند.';

  @override
  String get modeAllApps => 'تمام برنامه‌ها';

  @override
  String get modeAllAppsHint => 'عبور تمام برنامه‌ها از VPN';

  @override
  String get modeSelectedApps => 'برنامه‌های انتخابی';

  @override
  String get modeSelectedAppsHint => 'فقط برنامه‌های انتخاب‌شده';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برنامه از VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برنامه مستقیم',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => 'کل ترافیک گوشی از VPN عبور می‌کند.';

  @override
  String fromRegionList(String region) {
    return 'پیشنهادی: در فهرست $region';
  }

  @override
  String get modeProxy => 'پروکسی';

  @override
  String get connectionMode => 'حالت اتصال';

  @override
  String get modeProxyHint =>
      'فقط برنامه‌هایی که برای پروکسی تنظیم شده‌اند از آن استفاده می‌کنند.';

  @override
  String get modeSystemProxyHint =>
      'ویندوز و بیشتر برنامه‌ها از پروکسی عبور می‌کنند.';

  @override
  String get modeSystemProxyHintOther =>
      'مرورگرها و بیشتر برنامه‌ها از پروکسی عبور می‌کنند.';

  @override
  String get suggestedApps => 'برنامه‌های پیشنهادی';

  @override
  String get showSystemApps => 'نمایش برنامه‌های سیستمی';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برنامه پیشنهادی انتخاب شد',
      zero: 'برنامه‌های پیشنهادی از قبل انتخاب شده‌اند',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'خودکار';

  @override
  String get locationsSection => 'لوکیشن‌ها';

  @override
  String get dnsSummaryOk => 'DNS رمزنگاری‌شده کار می‌کند';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نام پیدا نشد',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'از طریق $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'DNS شبکه شما برای $count نام آدرس فیلترینگ داد. این برنامه برای آن‌ها از آن استفاده نمی‌کند.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'پاسخ:';

  @override
  String get dnsNetworkAnswer => 'DNS شبکه:';

  @override
  String get dnsFiltered => 'فیلتر شده';

  @override
  String get rulesSyntaxTitle => 'هر خط یک قانون';

  @override
  String get ruleDomain => 'سایت و زیردامنه‌هایش';

  @override
  String get ruleFull => 'دقیقا همین نام';

  @override
  String get ruleKeyword => 'نام‌هایی که این کلمه را دارند';

  @override
  String get ruleGeosite => 'سایت‌های یک برچسب در فایل‌های Geo';

  @override
  String get ruleGeoip => 'آدرس‌های یک کشور در فایل‌های Geo';

  @override
  String get ruleIp => 'یک آدرس یا یک شبکه';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'فقط پروکسی';

  @override
  String get noNetwork =>
      'اتصال اینترنت برقرار نیست. اینترنت موبایل یا Wi-Fi را روشن کنید.';

  @override
  String get blockAds => 'مسدود کردن تبلیغات';

  @override
  String systemProxyTakenBy(String address) {
    return 'برنامه دیگری پروکسی سیستم را روی $address گذاشته و ترافیک از VPN نمی‌رود.';
  }

  @override
  String get systemProxyTakenOff =>
      'برنامه دیگری پروکسی سیستم را خاموش کرده و ترافیک از VPN نمی‌رود.';

  @override
  String get setSystemProxyAgain => 'دوباره تنظیم کن';

  @override
  String get modeTun => 'حالت TUN';

  @override
  String modeTunHint(String os) {
    return 'کل ترافیک $os از VPN عبور می‌کند.';
  }

  @override
  String get osWindows => 'ویندوز';

  @override
  String get osLinux => 'لینوکس';

  @override
  String get osMacos => 'مک';

  @override
  String get tunInstallWaiting => 'در انتظار اجازه برای نصب سرویس TUN…';

  @override
  String get tunInstallCancelled =>
      'حالت TUN یک بار اجازه Administrator لازم دارد. این اجازه داده نشد و حالت عوض نشد.';

  @override
  String tunInstallFailed(String error) {
    return 'نصب سرویس TUN ممکن نشد: $error';
  }

  @override
  String get tunStarting => 'در حال روشن کردن حالت TUN…';

  @override
  String get tunFailed => 'حالت TUN روشن نشد؛ دوباره تلاش می‌شود…';

  @override
  String get tunLost => 'حالت TUN ناگهان خاموش شد؛ دوباره تلاش می‌شود…';

  @override
  String get tunNotRunning => 'سرویس TUN اجرا نمی‌شود؛ دوباره تلاش می‌شود…';

  @override
  String get tunMissing => 'سرویس TUN نصب نیست.';

  @override
  String get tunOutdated =>
      'سرویس TUN از این برنامه قدیمی‌تر است. برای استفاده از حالت TUN دوباره نصبش کنید.';

  @override
  String get tunAppOutdated =>
      'سرویس TUN از این برنامه جدیدتر است. برای استفاده از حالت TUN برنامه را به‌روز کنید.';

  @override
  String get tunBusy => 'حالت TUN را نسخه دیگری از Arman VPN استفاده می‌کند.';

  @override
  String get tunNoDriver =>
      'درایور TUN سیستم در دسترس نیست. سیستم را ری‌استارت کنید و دوباره امتحان کنید.';

  @override
  String get tunInstall => 'نصب';

  @override
  String get tunInstallAgain => 'نصب دوباره';

  @override
  String get trayTunMode => 'حالت TUN (همه برنامه‌ها)';

  @override
  String get removeTunService => 'حذف سرویس TUN';

  @override
  String get removeTunServiceHint =>
      'سرویس سیستمی که حالت TUN از آن استفاده می‌کند حذف می‌شود. با انتخاب دوباره حالت TUN، دوباره نصب می‌شود.';

  @override
  String get tunServiceRemoved => 'سرویس TUN حذف شد.';

  @override
  String get tunInstallPrompt => 'برای حالت TUN، سرویس Arman VPN باید نصب شود.';

  @override
  String get tunRemovePrompt =>
      'برای حذف حالت TUN، سرویس Arman VPN باید حذف شود.';

  @override
  String tunRemoveFailed(String error) {
    return 'حذف سرویس TUN ممکن نشد: $error';
  }

  @override
  String get sectionTun => 'تنظیمات TUN';

  @override
  String get tunPrograms => 'برنامه‌های بدون VPN';

  @override
  String get tunProgramsHint =>
      'مستقیم وصل می‌شوند، نه از موزیلا؛ فقط برای برنامه‌هایی که بدون VPN کار می‌کنند.';

  @override
  String get tunProgramsEmpty => 'هنوز برنامه‌ای اضافه نشده است.';

  @override
  String get addProgram => 'افزودن برنامه';

  @override
  String get programFiles => 'برنامه‌ها';

  @override
  String get tunProgramAll => 'کل ترافیک مستقیم';

  @override
  String get tunProgramAllHint => 'کل برنامه مستقیم وصل می‌شود.';

  @override
  String get tunProgramUdp => 'فقط UDP مستقیم';

  @override
  String get tunProgramUdpHint =>
      'فقط ترافیک UDP آن مستقیم وصل می‌شود؛ بقیه از VPN عبور می‌کند.';

  @override
  String get udpNoticeSetting => 'اعلان مسدود شدن UDP';

  @override
  String udpNoticeBody(String program) {
    return 'ترافیک UDP برنامه $program از VPN عبور نمی‌کند.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'پروکسی بالادستی $address روی همین کامپیوتر است، ولی برنامه‌اش پیدا نشد. آن را به «برنامه‌های بدون VPN» (تنظیمات، TUN) اضافه کنید، وگرنه اتصال‌هایش دوباره به VPN برمی‌گردند.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'پروکسی بالادستی $address روی همین کامپیوتر است و در حالت TUN اتصال‌هایش دوباره به VPN برمی‌گردند. از حالت پروکسی سیستم یا پروکسی روی دستگاه دیگری استفاده کنید.';
  }

  @override
  String get dontShowAgain => 'دیگر نشان نده';

  @override
  String get addRunningProgram => 'از برنامه‌های در حال اجرا';

  @override
  String get addProgramFile => 'انتخاب فایل…';

  @override
  String get addProgramName => 'نوشتن نام…';

  @override
  String get programNameHint =>
      'نام فایل برنامه، مثل steam.exe؛ علامت * یعنی هر متنی (steam* یعنی همه برنامه‌های Steam).';

  @override
  String get runningProgramsEmpty => 'برنامه دیگری در حال اجرا نیست.';

  @override
  String get tabLog => 'لاگ';

  @override
  String get tabConnections => 'اتصال‌ها';

  @override
  String get connectionsEmpty => 'هنوز اتصالی نیست.';

  @override
  String connectionsOpen(int count) {
    return 'باز: $count';
  }

  @override
  String get connTime => 'زمان';

  @override
  String get connRoute => 'قانون';

  @override
  String get connDestination => 'مقصد';

  @override
  String get connInbound => 'ورودی';

  @override
  String get connProtocol => 'پروتکل';

  @override
  String get connColumns => 'ستون‌ها';

  @override
  String get connTraffic => 'حجم';

  @override
  String get connDuration => 'مدت';

  @override
  String get connRouteVpn => 'پروکسی';

  @override
  String get connRouteDirect => 'مستقیم';

  @override
  String get connRouteBlocked => 'مسدود';

  @override
  String get connRoutePort => 'پورت غیرمجاز';

  @override
  String get connRouteFailed => 'ناموفق';

  @override
  String get testRelay => 'تست سلامت رله';

  @override
  String get relayTestTitle => 'تست سلامت رله';

  @override
  String get relayTestHint =>
      'فقط خود رله بررسی می‌شود؛ درخواستی به موزیلا یا اطلاعات حساب ارسال نمی‌شود.';

  @override
  String get relayTestPassed => 'رله آماده است';

  @override
  String get relayTestFailed => 'سلامت رله تایید نشد';

  @override
  String get relayTestCopy => 'کپی گزارش';

  @override
  String get relayTestInterrupted => 'تست پیش از دریافت نتیجه کامل متوقف شد.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'وقتی موزیلا در اینترنت شما مسدود شده باشد، اتصال از طریق WARP کلودفلر برقرار می‌شود.';

  @override
  String get warpUnavailable => 'WARP در این نسخه نیست.';

  @override
  String get warpServer => 'سرور WARP';

  @override
  String get warpSitesSee => 'کشوری که سایت‌ها می‌بینند';

  @override
  String get warpLog => 'لاگ WARP';

  @override
  String get warpHelped => 'با کمک WARP وصل شد';

  @override
  String get warpNetwork => 'اینترنت شما';

  @override
  String get warpTest => 'تست WARP';

  @override
  String get warpTesting => 'در حال تست…';

  @override
  String get warpTestFailed => 'کار نکرد';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'خروجی خود WARP';

  @override
  String get warpLogCopy => 'کپی لاگ';

  @override
  String get warpLogClear => 'پاک کردن لاگ';

  @override
  String get warpPath => 'مسیر اتصال';

  @override
  String get warpOnlyWarnTitle => 'فقط WARP روشن شود؟';

  @override
  String get warpOnlyWarn =>
      'از موزیلا استفاده نمی‌شود و همه کانکشن‌ها از WARP می‌روند. مطمئن هستید؟';

  @override
  String get warpOnlyConfirm => 'روشن شود';

  @override
  String get warpAdvanced => 'تنظیمات WARP';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'یک دامنه مثل chatgpt.com وارد کنید';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid =>
      'یک IP و پورت مثل 162.159.198.1:443 وارد کنید';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'نام‌های پیشنهادی';

  @override
  String get warpSniInUse => 'در حال استفاده';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'عددی از 576 تا 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'فقط با HTTP/3';

  @override
  String get warpServices => 'برنامه‌هایی که از WARP می‌روند';

  @override
  String get warpServicesHint =>
      'هر چه اینجا انتخاب یا اضافه کنید، به جای موزیلا از WARP می‌رود. اگر WARP وصل نباشد، از موزیلا می‌رود.';

  @override
  String get serviceTelegram => 'تلگرام';

  @override
  String get serviceInstagram => 'اینستاگرام';

  @override
  String get serviceWhatsapp => 'واتساپ';

  @override
  String get serviceYoutube => 'یوتیوب';

  @override
  String get warpRules => 'سایت‌های دیگر';

  @override
  String get warpRulesHint => 'دامنه یا IP، هر خط یکی';

  @override
  String get warpOtherPorts => 'پورت‌هایی که موزیلا پشتیبانی نمی‌کند';

  @override
  String get warpOtherPortsHint =>
      'ترافیک TCP و UDP روی این پورت‌ها از WARP عبور می‌کند.';

  @override
  String get failWarp => 'WARP در حال پیدا کردن راه اتصال است. لطفا صبر کنید.';

  @override
  String get upstreamProxyTest => 'تست';

  @override
  String get upstreamProxyWorks => 'پروکسی کار می‌کند';

  @override
  String get upstreamProxyNoAnswer =>
      'از این پروکسی جوابی نیامد. آدرس، پورت و نام کاربری و رمز را بررسی کنید.';

  @override
  String get warpMode => 'حالت WARP';

  @override
  String get warpModeAuto => 'خودکار';

  @override
  String get warpModeAutoHint =>
      'اول مستقیم به موزیلا وصل می‌شود؛ اگر نشد، از WARP.';

  @override
  String get warpModeAlways => 'همیشه از WARP';

  @override
  String get warpModeAlwaysHint => 'اتصال به موزیلا همیشه از WARP می‌گذرد.';

  @override
  String get warpModeOnly => 'فقط WARP';

  @override
  String get warpModeOnlyHint => 'موزیلا کنار می‌رود و همه چیز از WARP می‌رود.';

  @override
  String get warpModeOff => 'خاموش';

  @override
  String get warpModeOffHint => 'از WARP استفاده نمی‌شود.';

  @override
  String get failWarpGaveUp => 'WARP وصل نشد. دوباره امتحان کنید.';

  @override
  String get resetSettings => 'تنظیم مجدد به حالت پیش‌فرض';

  @override
  String get resetSettingsText =>
      'آیا مطمئن هستید که می‌خواهید به تنظیمات پیش‌فرض برگردید؟';

  @override
  String get reset => 'تنظیم مجدد';

  @override
  String get resetSettingsDone => 'تنظیمات به حالت پیش‌فرض برگشت';

  @override
  String get nyxConnect => 'اتصال';

  @override
  String get nyxDisconnect => 'قطع اتصال';

  @override
  String get nyx3dDepth => 'جلوه‌های عمق سه‌بعدی';

  @override
  String get nyxAcceptContinue => 'می‌پذیرم و ادامه';

  @override
  String get nyxAcceptNeeded => 'برای ادامه، قوانین را بپذیرید.';

  @override
  String get nyxAcceptTerms => 'قوانین را می‌پذیرم';

  @override
  String get nyxAccountsBackup => 'حساب‌های فایرفاکس و پشتیبان';

  @override
  String get nyxAddConfig => 'افزودن کانفیگ';

  @override
  String get nyxAddConfigHint =>
      'لینک اشتراک یا یک یا چند لینک کانفیگ (vless، vmess، trojan، ss، hysteria2، tuic) را، هر کدام در یک خط، وارد کنید.';

  @override
  String get nyxAddConfigTitle => 'افزودن کانفیگ‌ها';

  @override
  String get nyxAdvanced => 'همه تنظیمات شبکه';

  @override
  String get nyxAdvancedHint =>
      'WARP، رله، فرگمنت TLS، پراکسی بالادستی و بیشتر';

  @override
  String nyxAllConfigs(int count) {
    return 'همه $count کانفیگ';
  }

  @override
  String get nyxAllow => 'اجازه';

  @override
  String get nyxAllowed => 'مجاز';

  @override
  String get nyxAnimatedBackground => 'پس‌زمینه متحرک';

  @override
  String get nyxAutoConnect => 'اتصال خودکار هنگام اجرا';

  @override
  String get nyxAutoSwitch => 'جابه‌جایی خودکار پیش از پر شدن';

  @override
  String get nyxBeforeYouStart => 'پیش از شروع';

  @override
  String get nyxBlurStrength => 'شدت تاری';

  @override
  String nyxCacheCleared(String size) {
    return 'حافظه موقت پاک شد ($size)';
  }

  @override
  String get nyxClassicDashboard => 'داشبورد کلاسیک';

  @override
  String get nyxClearCache => 'پاک کردن حافظه موقت';

  @override
  String get nyxConfigs => 'کانفیگ‌ها';

  @override
  String nyxConfigsAdded(int count) {
    return '$count کانفیگ اضافه شد';
  }

  @override
  String nyxConfigsCount(int count) {
    return 'کانفیگ‌ها ($count)';
  }

  @override
  String get nyxConfigsEmpty =>
      'هنوز کانفیگی ندارید. لینک اشتراک اضافه کنید یا لینک کانفیگ را بچسبانید.';

  @override
  String get nyxConnecting => 'در حال اتصال…';

  @override
  String get nyxCore => 'هسته';

  @override
  String get nyxCoreValue => 'فایرفاکس · sing-box به‌زودی';

  @override
  String get nyxCreateFirefoxAccount => 'ساخت حساب فایرفاکس';

  @override
  String get nyxCredits =>
      'بر پایه Arman VPN (armanlife/arman-vpn-client). نرم‌افزار آزاد تحت مجوز GNU GPL-3.0؛ کد منبع باز می‌ماند.';

  @override
  String get nyxCustomColor => 'رنگ دلخواه';

  @override
  String get nyxCustomDns => 'DNS دلخواه';

  @override
  String get nyxData => 'داده‌ها';

  @override
  String get nyxDelete => 'حذف';

  @override
  String get nyxEdgeConfirm => 'NyxonFX را به پنل Edge اضافه کردم';

  @override
  String get nyxEdgeNeeded =>
      'برای ادامه، NyxonFX را به پنل Edge اضافه و تایید کنید.';

  @override
  String get nyxEdgeNotOpened =>
      'تنظیمات باز نشد. خودتان به تنظیمات › صفحه‌نمایش › پنل‌های Edge بروید.';

  @override
  String get nyxEdgeOpen => 'باز کردن تنظیمات پنل Edge';

  @override
  String get nyxEdgeOpenedDisplay =>
      'تنظیمات صفحه‌نمایش باز شد: پنل‌های Edge را بزنید.';

  @override
  String get nyxEdgeOpenedSettings =>
      'تنظیمات باز شد: به صفحه‌نمایش › پنل‌های Edge بروید.';

  @override
  String get nyxEdgePanel => 'پنل Edge';

  @override
  String get nyxEdgePanelShortcut => 'میان‌بر پنل Edge';

  @override
  String get nyxEdgeStep1 =>
      'پنل‌های Edge را روشن کنید و «ویرایش» پنل برنامه‌ها را باز کنید.';

  @override
  String get nyxEdgeStep2 =>
      'NyxonFX را در فهرست پیدا کنید و به داخل پنل بکشید.';

  @override
  String get nyxEdgeStep3 => 'به اینجا برگردید و پایین تایید کنید.';

  @override
  String get nyxEdgeTitle => 'افزودن NyxonFX به پنل Edge سامسونگ';

  @override
  String get nyxEmail => 'ایمیل';

  @override
  String get nyxEngineMissingText =>
      'اتصال با کانفیگ‌های عمومی در برنامه‌ی اندروید کار می‌کند. در این دستگاه کانفیگ‌ها ذخیره و پینگ می‌شوند؛ برای اتصال از «فایرفاکس ۵۰ گیگ» استفاده کنید.';

  @override
  String get nyxEngineMissingTitle => 'فقط در اندروید';

  @override
  String get nyxEngineNote =>
      'کانفیگ‌های عمومی را افراد ناشناس اداره می‌کنند؛ برای کارهای خصوصی از آن‌ها استفاده نکنید. در اندروید، پینگ یک تست واقعی از داخل کانفیگ (sing-box) است.';

  @override
  String get nyxExportConfigs => 'خروجی کانفیگ‌ها (کپی)';

  @override
  String nyxExported(int count) {
    return '$count لینک کانفیگ کپی شد';
  }

  @override
  String get nyxFaq => 'پرسش‌های متداول';

  @override
  String get nyxFaq50A =>
      'هر حساب رایگان فایرفاکس (موزیلا) سهمیه داده ماهانه دارد. با یک یا چند حساب وارد شوید؛ NyxonFX از یکی استفاده می‌کند و پیش از تمام شدن، به بعدی می‌رود.';

  @override
  String get nyxFaq50Q => 'طرح ۵۰ گیگابایتی چطور کار می‌کند؟';

  @override
  String get nyxFaqConfigsA =>
      'به «کانفیگ‌ها» بروید، «افزودن کانفیگ» را بزنید و لینک اشتراک یا لینک کانفیگ را بچسبانید. پینگ بگیرید و یکی را انتخاب کنید.';

  @override
  String get nyxFaqConfigsQ => 'چطور کانفیگ اضافه کنم؟';

  @override
  String get nyxFaqProblemsA =>
      'مکان یا کانفیگ دیگری امتحان کنید، WARP را در «همه تنظیمات شبکه» روشن کنید و لاگ‌ها (تنظیمات › لاگ‌ها) را در تلگرام برای ما بفرستید.';

  @override
  String get nyxFaqProblemsQ => 'مشکلات اتصال';

  @override
  String get nyxFirefox50 => 'Foxy Fast';

  @override
  String nyxFreePlan(String limit) {
    return 'طرح رایگان $limit';
  }

  @override
  String get nyxGlass => 'شیشه';

  @override
  String get nyxGlassOpacity => 'کدری شیشه';

  @override
  String get nyxIconFollowsTheme => 'آیکون برنامه از تم پیروی می‌کند.';

  @override
  String nyxIconNearest(String preset) {
    return 'آیکون برنامه از نزدیک‌ترین تم استفاده می‌کند: $preset.';
  }

  @override
  String get nyxImport => 'وارد کردن';

  @override
  String get nyxImportConfigs => 'وارد کردن کانفیگ‌ها';

  @override
  String get nyxKillSwitch => 'کیل‌سوییچ (VPN همیشه روشن)';

  @override
  String get nyxKillSwitchHint =>
      'در تنظیمات VPN اندروید، «VPN همیشه روشن» و «مسدود کردن اتصال‌های بدون VPN» را برای NyxonFX روشن کنید.';

  @override
  String nyxLeft(String size) {
    return '$size باقی‌مانده';
  }

  @override
  String nyxMs(int ms) {
    return '$ms میلی‌ثانیه';
  }

  @override
  String get nyxNoConfigYet => 'کانفیگی انتخاب نشده';

  @override
  String get nyxNoFirefoxAccount =>
      'هنوز حساب فایرفاکس ندارید. پایین یکی بسازید یا وارد شوید.';

  @override
  String get nyxNotConnected => 'متصل نیست';

  @override
  String get nyxNothingImported => 'کانفیگ تازه‌ای پیدا نشد';

  @override
  String get nyxNotifications => 'اعلان‌ها';

  @override
  String get nyxOpensInAppBrowser =>
      'صفحه موزیلا در مرورگر داخل برنامه باز می‌شود';

  @override
  String get nyxPaste => 'چسباندن';

  @override
  String get nyxPermBackground => 'اجرا در پس‌زمینه';

  @override
  String get nyxPermNotifications => 'اعلان‌ها';

  @override
  String get nyxPermVpn => 'اتصال VPN';

  @override
  String get nyxPermissions => 'مجوزها';

  @override
  String get nyxPingFailed => 'ناموفق';

  @override
  String get nyxPresetCyberCyan => 'فیروزه‌ای سایبری';

  @override
  String get nyxPresetHotMagenta => 'سرخابی داغ';

  @override
  String get nyxPresetIceBlue => 'آبی یخی';

  @override
  String get nyxPresetNeonViolet => 'بنفش نئونی';

  @override
  String get nyxPresetSolarGold => 'طلایی خورشیدی';

  @override
  String get nyxPresetToxicGreen => 'سبز فسفری';

  @override
  String get nyxPublicConfigs => 'کانفیگ‌های عمومی';

  @override
  String get nyxQuickTile => 'کاشی تنظیمات سریع';

  @override
  String get nyxQuickTileHint => 'روشن و خاموش کردن NyxonFX از نوار اعلان';

  @override
  String nyxRenewsInDays(int days) {
    return 'تمدید در $days روز';
  }

  @override
  String get nyxRequired => 'الزامی';

  @override
  String get nyxResponseTime => 'زمان پاسخ: حداکثر ۲۴ ساعت';

  @override
  String get nyxRule1 => 'بدون استفاده غیرقانونی';

  @override
  String get nyxRule2 => 'NyxonFX داده‌های شما را ثبت نمی‌کند';

  @override
  String get nyxRule3 => 'استفاده منصفانه از ترافیک رایگان';

  @override
  String get nyxRule4 => 'برنامه غیررسمی، بدون وابستگی به Mozilla';

  @override
  String get nyxSeeAll => 'دیدن همه';

  @override
  String get nyxSignIn => 'ورود';

  @override
  String get nyxSignUpHint =>
      'یک ایمیل تازه وارد کنید تا حساب رایگان فایرفاکس بسازید و مراحل موزیلا را دنبال کنید. پس از ورود، NyxonFX آن را فعال می‌کند.';

  @override
  String get nyxSourceCode => 'کد منبع';

  @override
  String get nyxSpeedInNotification => 'سرعت در اعلان';

  @override
  String get nyxSplitTunnel => 'پراکسی برای هر برنامه (تونل تقسیمی)';

  @override
  String nyxSubscriptionFailed(String error) {
    return 'به‌روزرسانی ناموفق بود: $error';
  }

  @override
  String nyxSubscriptionUpdated(int count) {
    return 'اشتراک به‌روز شد: $count مورد تازه';
  }

  @override
  String get nyxSubscriptions => 'اشتراک‌ها';

  @override
  String get nyxSupport => 'پشتیبانی';

  @override
  String get nyxTelegram => 'تلگرام';

  @override
  String get nyxTermsTitle => 'شرایط و قوانین';

  @override
  String get nyxTestAllPings => 'پینگ همه';

  @override
  String get nyxThemes => 'تم‌ها و رنگ‌ها';

  @override
  String get nyxTileHint =>
      'نوار اعلان را پایین بکشید، مداد را بزنید و کاشی NyxonFX را به داخل بکشید.';

  @override
  String get nyxUnofficial =>
      'کلاینت غیررسمی. هیچ وابستگی یا تاییدی از سوی Mozilla ندارد.';

  @override
  String get nyxUpdateSubscription => 'به‌روزرسانی اشتراک';

  @override
  String nyxUpdatedAgo(String ago) {
    return 'به‌روزشده $ago';
  }

  @override
  String nyxUsedOf(String limit) {
    return 'مصرف‌شده از $limit';
  }

  @override
  String get nyxCreatedBy => 'ساخت و طراحی: رامین';

  @override
  String nyxVersionLine(String version) {
    return 'NyxonFX نسخه $version';
  }

  @override
  String get nyxFreeSources => 'منابع VPN رایگان';

  @override
  String get nyxStageWorks => 'فعال';

  @override
  String get nyxStageImport => 'واردکردن فعال · تونل به‌زودی';

  @override
  String get nyxStageSoon => 'به‌زودی';

  @override
  String get nyxProvFirefox => '۵۰ گیگ رایگان با حساب فایرفاکس';

  @override
  String get nyxProvPublic => 'اشتراک‌ها و لینک‌های vless/vmess/trojan';

  @override
  String get nyxProvProton => 'طرح رایگان: ثبت‌نام و سپس واردکردن کانفیگ';

  @override
  String get nyxProvWireGuard => 'واردکردن فایل ‎.conf یا چسباندن آن';

  @override
  String get nyxProtonSteps =>
      '۱. در مرورگر داخل برنامه یک حساب رایگان Proton VPN بسازید.\n۲. در صفحه دانلودهای Proton یک پیکربندی WireGuard برای یک سرور رایگان بسازید و دانلود کنید.\n۳. فایل را اینجا وارد کنید و از خانه Proton وصل شوید.';

  @override
  String get nyxProtonSignUp => 'ساخت حساب رایگان';

  @override
  String get nyxProtonDownloads => 'باز کردن دانلودهای Proton';

  @override
  String get nyxImportProfile => 'واردکردن WireGuard';

  @override
  String get nyxImportProfileHint =>
      'یک فایل ‎.conf وایرگارد انتخاب کنید یا متن آن را بچسبانید.';

  @override
  String get nyxChooseFile => 'انتخاب فایل';

  @override
  String get nyxProfileInvalid => 'این یک پروفایل WireGuard نیست';

  @override
  String nyxProfileAdded(String name) {
    return '$name اضافه شد';
  }

  @override
  String get nyxProfiles => 'پروفایل‌های WireGuard';

  @override
  String get nyxTunnelSoon => 'تونل به‌زودی';

  @override
  String get nyxVipTitle => 'باز کردن کانفیگ VIP';

  @override
  String get nyxVipText =>
      'سریع‌ترین کانفیگ VIP است. با ستاره دادن به NyxonFX در گیت‌هاب از ما حمایت کنید و سپس نام کاربری گیت‌هاب خود را وارد کنید تا باز شود.';

  @override
  String get nyxVipStar => 'ستاره به NyxonFX در گیت‌هاب';

  @override
  String get nyxVipUsername => 'نام کاربری گیت‌هاب';

  @override
  String get nyxVipVerify => 'بررسی';

  @override
  String get nyxVipChecking => 'در حال بررسی…';

  @override
  String get nyxVipUnlocked => 'سپاس! VIP باز شد.';

  @override
  String get nyxVipNotStarred =>
      'هنوز ستاره‌ای از این کاربر نیست. به پروژه ستاره بدهید و دوباره امتحان کنید.';

  @override
  String get nyxVipRateLimited =>
      'گیت‌هاب الان مشغول است. چند دقیقه دیگر دوباره امتحان کنید.';

  @override
  String get nyxVipOffline =>
      'به گیت‌هاب دسترسی نشد. اتصال را بررسی و دوباره امتحان کنید.';

  @override
  String get nyxVipInvalidName => 'یک نام کاربری معتبر گیت‌هاب وارد کنید';

  @override
  String get nyxOff => 'خاموش';

  @override
  String nyxEveryMinutes(int minutes) {
    return 'هر $minutes دقیقه';
  }

  @override
  String get nyxCleanIp => 'اسکنر IP تمیز';

  @override
  String get nyxCleanIpHint =>
      'آدرس‌های کلادفلر را برای سریع‌ترین اتصال روی پورت ۴۴۳ از شبکه شما اسکن می‌کند. یکی را به‌عنوان آدرس سرور کانفیگی که پشت کلادفلر است استفاده کنید (SNI/Host آن حفظ می‌شود).';

  @override
  String get nyxStartScan => 'شروع اسکن';

  @override
  String get nyxStop => 'توقف';

  @override
  String get nyxCopy => 'کپی';

  @override
  String get nyxCopied => 'کپی شد';

  @override
  String get nyxApplyToConfig => 'استفاده در کانفیگ انتخاب‌شده';

  @override
  String nyxIpApplied(String name) {
    return 'آدرس سرور $name تغییر کرد';
  }

  @override
  String get nyxIpNotApplied =>
      'اول یک کانفیگ VLESS، VMess، Trojan، Hysteria2 یا TUIC انتخاب کنید';

  @override
  String get nyxPingTest => 'تست پینگ';

  @override
  String get nyxTestUrl => 'آدرس تست';

  @override
  String get nyxTestUrlHint =>
      'برای تست تاخیر واقعی وقتی کانفیگ‌های عمومی متصل شوند؛ پینگ فعلی اتصال TCP به سرور است.';

  @override
  String get nyxTimeoutMs => 'مهلت (میلی‌ثانیه)';

  @override
  String get nyxAutoUpdate => 'به‌روزرسانی خودکار اشتراک‌ها';

  @override
  String get nyxAutoUpdateHint =>
      'تا وقتی NyxonFX باز است یا VPN آن روشن است اجرا می‌شود؛ اندروید ممکن است با بستن برنامه آن را متوقف کند.';

  @override
  String get nyxAntiDpi => 'ضد DPI (فرگمنت TLS)';

  @override
  String get nyxIpv6 => 'IPv6';

  @override
  String get nyxIpv6Hint => 'نسخه IP، در تنظیمات اتصال';

  @override
  String get nyxReconnect => 'اتصال دوباره با تغییر شبکه';

  @override
  String get nyxAutomatic => 'خودکار';

  @override
  String get nyxBattery => 'معافیت از بهینه‌سازی باتری';

  @override
  String get nyxTools => 'ابزارها';

  @override
  String get nyxConnectionType => 'نوع اتصال';

  @override
  String get nyxTypeVpn => 'VPN (کل دستگاه)';

  @override
  String get nyxTypeVpnHint =>
      'همه برنامه‌ها از NyxonFX عبور می‌کنند، به جز برنامه‌های مستثنا';

  @override
  String get nyxTypePerApp => 'برای هر برنامه';

  @override
  String get nyxTypePerAppHint =>
      'فقط برنامه‌هایی که انتخاب می‌کنید از VPN استفاده می‌کنند';

  @override
  String get nyxTypeProxy => 'فقط پراکسی';

  @override
  String get nyxTypeProxyHint =>
      'بدون VPN: برنامه‌هایی که روی پراکسی محلی تنظیم شده‌اند از آن استفاده می‌کنند';

  @override
  String get nyxBypassIran => 'عبور مستقیم ایران';

  @override
  String get nyxBypassIranHint =>
      'سایت‌ها و برنامه‌های ایرانی مستقیم وصل می‌شوند تا هنگام اتصال هم کار کنند';

  @override
  String nyxIranOn(int count) {
    return 'عبور مستقیم ایران روشن شد · $count برنامه به فهرست مستثنا اضافه شد';
  }

  @override
  String get nyxBackup => 'پشتیبان از تنظیمات و کانفیگ‌های NyxonFX';

  @override
  String get nyxBackupCopied =>
      'پشتیبان به‌صورت متن کپی شد. آن را جای امنی نگه دارید.';

  @override
  String get nyxRestore => 'بازیابی از پشتیبان';

  @override
  String get nyxRestoreHint => 'متن پشتیبان را بچسبانید';

  @override
  String get nyxRestored => 'بازیابی شد';

  @override
  String get nyxRestoreInvalid => 'این یک پشتیبان NyxonFX نیست';

  @override
  String get nyxStyles => 'سبک‌ها';

  @override
  String get nyxStyleMidnightTeal => 'شیشه‌ی فیروزه‌ای نیمه‌شب';

  @override
  String get nyxStyleNeon3d => 'نئون سه‌بعدی';

  @override
  String get nyxStyleAurora => 'شفق';

  @override
  String get nyxStyleObsidian => 'نئون ابسیدین';

  @override
  String get nyxStyleEclipse => 'کسوف';

  @override
  String get nyxColorPalettes => 'پالت‌های رنگ';

  @override
  String get nyxNeonPresets => 'رنگ‌های نئون';

  @override
  String get nyxCuratedPalettes => 'پالت‌های منتخب';

  @override
  String get nyxPaletteMidnightTeal => 'فیروزه‌ای نیمه‌شب';

  @override
  String get nyxPaletteAuroraViolet => 'بنفش شفق';

  @override
  String get nyxPaletteObsidianMagenta => 'سرخابی ابسیدین';

  @override
  String get nyxPaletteLimeVolt => 'لیمویی برقی';

  @override
  String get nyxPaletteEclipseGold => 'طلایی کسوف';

  @override
  String get nyxPaletteSunsetCoral => 'مرجانی غروب';

  @override
  String get nyxPaletteCrimsonPulse => 'زرشکی';

  @override
  String get nyxPaletteOceanBlue => 'آبی اقیانوس';

  @override
  String get nyxPaletteArcticFrost => 'یخ قطبی';

  @override
  String get nyxDisplay => 'نمایش';

  @override
  String get nyxAmoled => 'سیاه AMOLED';

  @override
  String get nyxAmoledHint =>
      'پس‌زمینه‌ی کاملا سیاه و شیشه‌ی تیره‌تر؛ در صفحه‌های OLED باتری کمتری مصرف می‌شود.';

  @override
  String get nyxDynamicColor => 'رنگ پویا';

  @override
  String get nyxDynamicColorHint =>
      'رنگ اصلی را از کاغذدیواری گوشی می‌گیرد (Material You).';

  @override
  String get nyxPreview => 'پیش‌نمایش زنده';

  @override
  String get nyxPreviewProtected => 'محافظت‌شده';

  @override
  String get nyxSplashBy => 'ساخته‌ی رامین';

  @override
  String get nyxSecConnection => 'اتصال';

  @override
  String get nyxSecSecurity => 'امنیت و حریم خصوصی';

  @override
  String get nyxSecNetwork => 'شبکه و DNS';

  @override
  String get nyxSecAntiFilter => 'ضدفیلتر';

  @override
  String get nyxSecServers => 'سرورها و کانفیگ‌ها';

  @override
  String get nyxSecAppearance => 'ظاهر';

  @override
  String get nyxSecTools => 'ابزارها و عیب‌یابی';

  @override
  String get nyxSecData => 'پشتیبان‌گیری و داده‌ها';

  @override
  String get nyxSecAbout => 'درباره و پشتیبانی';

  @override
  String nyxSecCount(int count) {
    return '$count مورد';
  }

  @override
  String get nyxAccountNoticeTitle => 'پیش از ورود';

  @override
  String get nyxAccountNoticeBody =>
      'NyxonFX یک برنامه غیررسمی است و ساخته یا تاییدشده Mozilla نیست. استفاده از حساب Firefox از طریق آن ممکن است با قوانین Mozilla مغایر باشد و Mozilla ممکن است حساب را محدود یا مسدود کند. از حسابی استفاده کنید که از دست دادنش برایتان مهم نیست. رمز عبور شما فقط برای ورود به Mozilla به کار می‌رود و توکن‌های حساب فقط روی همین دستگاه می‌مانند.';

  @override
  String get nyxAccountNoticeAgree => 'متوجه شدم، ادامه';

  @override
  String get nyxAccountNotice => 'هشدار درباره حساب';

  @override
  String get nyxDoctor => 'عیب‌یاب اتصال';

  @override
  String get nyxDoctorHint =>
      'با یک لمس DNS، TCP، TLS، UDP، رله و تونل را آزمایش می‌کند و علت مشکل را توضیح می‌دهد';

  @override
  String get nyxDoctorRun => 'شروع آزمایش';

  @override
  String get nyxDoctorRunning => 'در حال آزمایش…';

  @override
  String get nyxDoctorDns => 'DNS (پیدا کردن نشانی‌ها)';

  @override
  String get nyxDoctorTcp => 'اتصال TCP به Mozilla';

  @override
  String get nyxDoctorTls => 'دست‌دهی TLS';

  @override
  String get nyxDoctorUdp => 'UDP (برای HTTP/3)';

  @override
  String get nyxDoctorRelay => 'رله شما';

  @override
  String get nyxDoctorTunnel => 'از داخل تونل';

  @override
  String get nyxDoctorNoRelay => 'رله‌ای تنظیم نشده';

  @override
  String get nyxDoctorNotConnected => 'وصل نیست';

  @override
  String get nyxDoctorVerdict => 'نتیجه';

  @override
  String get nyxCauseOffline =>
      'اینترنت شما به هیچ جا نمی‌رسد. وای‌فای یا داده همراه و حالت هواپیما را بررسی کنید یا شبکه دیگری را امتحان کنید.';

  @override
  String get nyxCauseDns =>
      'نشانی سایت‌ها پیدا نمی‌شود: DNS در این شبکه مسدود یا خراب است. یک سرور DNS over HTTPS تنظیم کنید.';

  @override
  String get nyxCauseTcp =>
      'سرورهای Mozilla در دسترس نیستند؛ احتمالا این شبکه آن‌ها را فیلتر کرده است. WARP یا رله را امتحان کنید.';

  @override
  String get nyxCauseTls =>
      'اتصال برقرار می‌شود اما دست‌دهی امن قطع می‌شود: بازرسی عمیق بسته‌ها (DPI). تکه‌تکه کردن TLS (ضد DPI) را روشن کنید.';

  @override
  String get nyxCauseUdp =>
      'UDP در این شبکه بسته است، پس HTTP/3 کار نمی‌کند. برنامه خودش به HTTP/2 برمی‌گردد و کاری لازم نیست.';

  @override
  String get nyxCauseRelay =>
      'رله شما پاسخ نمی‌دهد. نشانی آن را بررسی کنید یا خاموشش کنید.';

  @override
  String get nyxCauseTunnel =>
      'شبکه سالم است اما آزمایش تونل ناموفق بود: ممکن است حجم حساب تمام شده باشد یا از حساب خارج شده باشید. حساب‌ها را بررسی کنید یا سرور دیگری انتخاب کنید.';

  @override
  String get nyxCauseOk =>
      'همه آزمایش‌ها موفق بود. اگر سایتی هنوز باز نمی‌شود، ممکن است خود سایت از دسترس خارج باشد یا VPN را مسدود کند.';

  @override
  String get nyxDoctorFix => 'رفع مشکل';

  @override
  String nyxDoctorExit(String ip) {
    return 'نشانی خروجی: $ip';
  }

  @override
  String get nyxDoctorIpv6Note =>
      'IPv6 هم وارد تونل می‌شود، پس از کنار آن نشت نمی‌کند. خود برنامه بیرون از تونل است، پس این آزمایش‌ها شبکه خود شما را می‌سنجند.';

  @override
  String get nyxErrorReport => 'گزارش خطا';

  @override
  String get nyxErrorReportHint =>
      'لاگ پاک‌سازی‌شده برای پشتیبانی: ایمیل‌ها، نشانی‌ها و کلیدها حذف می‌شوند';

  @override
  String get nyxErrorReportConsent =>
      'متن زیر را ببینید. تا خودتان آن را کپی، ذخیره یا ایمیل نکنید، چیزی از گوشی خارج نمی‌شود.';

  @override
  String get nyxReportCopy => 'کپی';

  @override
  String get nyxReportSave => 'ذخیره';

  @override
  String get nyxReportEmail => 'ایمیل به پشتیبانی';

  @override
  String get nyxReportCopied => 'گزارش کپی شد';

  @override
  String get nyxReportEmailHint => 'گزارش کپی شد: آن را در ایمیل بچسبانید.';

  @override
  String get nyxReportSendTo => 'گزارش را برای پشتیبانی بفرستید';

  @override
  String nyxReportTelegram(String id) {
    return 'تلگرام: $id';
  }

  @override
  String nyxReportGmail(String address) {
    return 'جیمیل: $address';
  }

  @override
  String get nyxTrust => 'اعتماد و حریم خصوصی';

  @override
  String get nyxTrustHint =>
      'حریم خصوصی، مسیر داده‌ها، هش فایل‌ها و گزارش آسیب‌پذیری';

  @override
  String get nyxTrustPrivacyTitle => 'حریم خصوصی';

  @override
  String get nyxTrustPrivacy =>
      'NyxonFX هیچ سرور اختصاصی، آمارگیر یا تبلیغی ندارد. حساب‌ها، تنظیمات و لاگ‌ها روی همین دستگاه می‌مانند و چیزی برای سازنده فرستاده نمی‌شود.';

  @override
  String get nyxTrustPathTitle => 'مسیر داده‌ها';

  @override
  String get nyxTrustPath =>
      'Firefox 50GB: برنامه‌های شما ← VPN همین گوشی ← سرورهای VPN موزیلا ← اینترنت. ورود به حساب با accounts.firefox.com انجام می‌شود. با روشن بودن WARP بعضی اتصال‌ها از Cloudflare می‌گذرند. رله، اگر تنظیم کنید، فقط درخواست‌های ورود و API را می‌برد و هرگز ترافیک شما را نمی‌برد. به‌روزرسانی‌ها و فهرست‌های مسیریابی از GitHub می‌آیند.';

  @override
  String get nyxTrustHashesTitle => 'بررسی فایل‌ها';

  @override
  String get nyxTrustHashes =>
      'هر نسخه، هش SHA-256 همه فایل‌ها را در SHA256SUMS.txt دارد. پیش از نصب آن را با APK مقایسه کنید. کد برنامه باز است (GPL-3.0) و APKها از روی همین کد با GitHub Actions ساخته می‌شوند.';

  @override
  String get nyxTrustVulnTitle => 'گزارش آسیب‌پذیری';

  @override
  String get nyxTrustVuln =>
      'مشکل امنیتی پیدا کرده‌اید؟ به‌جای ثبت issue عمومی، به nyxonfx@gmail.com با موضوع «Security» ایمیل بزنید تا پیش از انتشار رفع شود.';

  @override
  String get nyxTrustReleases => 'نسخه‌ها';

  @override
  String get nyxTrustSource => 'کد منبع';

  @override
  String get nyxStatDown => 'دانلود';

  @override
  String get nyxStatUp => 'آپلود';

  @override
  String get nyxStatPing => 'پینگ';

  @override
  String nyxStageIp(String ip) {
    return 'آی‌پی $ip';
  }

  @override
  String get nyxRemoteUpdate => 'نسخه تازه آماده است';

  @override
  String get nyxRemoteMaintenance => 'اطلاعیه تعمیر و نگهداری';

  @override
  String get nyxRemoteNews => 'اطلاعیه';

  @override
  String get nyxRemoteLater => 'بعدا';

  @override
  String get nyxRemoteDownload => 'دانلود';

  @override
  String get nyxRemoteOpen => 'باز کردن';

  @override
  String get nyxAppIcon => 'آیکون برنامه';

  @override
  String get nyxAppIconAuto => 'خودکار (همرنگ پوسته)';

  @override
  String get nyxAppIconHint =>
      'بعضی لانچرها چند ثانیه طول می‌کشد تا آیکون تازه را نشان دهند و ممکن است جای آن را در صفحه اصلی تغییر دهند.';

  @override
  String get nyxIconTeal => 'سبزآبی نیمه‌شب';

  @override
  String get nyxIconObsidian => 'مشکی ابسیدین';

  @override
  String get nyxSubStartup => 'شروع و اتصال دوباره';

  @override
  String get nyxSubMode => 'مسیر ترافیک';

  @override
  String get nyxSubProtection => 'محافظت';

  @override
  String get nyxSubTransparency => 'شفافیت';

  @override
  String get nyxSubDnsIp => 'DNS و IP';

  @override
  String get nyxSubRoutingTun => 'مسیریابی و تونل';

  @override
  String get nyxSubBypass => 'عبور از فیلتر';

  @override
  String get nyxSubScanners => 'اسکنرها';

  @override
  String get nyxSubLook => 'ظاهر برنامه';

  @override
  String get nyxSubShortcuts => 'میانبرها و اعلان‌ها';

  @override
  String get nyxSubDiagnostics => 'عیب‌یابی';

  @override
  String get nyxSubMaintenance => 'نگهداری';

  @override
  String get nyxSubBackup => 'پشتیبان';

  @override
  String get nyxSubReset => 'بازنشانی';

  @override
  String get nyxPublicConnected => 'وصل است';

  @override
  String get nyxPublicAuto => 'سریع‌ترین سرور (خودکار)';

  @override
  String get nyxPublicAutoHint =>
      'یک سرور عمومی سالم انتخاب می‌کند و وقتی کند شد، عوضش می‌کند.';

  @override
  String get nyxPublicServers => 'سرورهای عمومی';

  @override
  String nyxPublicServersCount(int count, int countries) {
    return '$count سرور تست‌شده در $countries کشور';
  }

  @override
  String get nyxPublicRefresh => 'پیدا کردن سرور';

  @override
  String get nyxPublicRefreshing => 'در حال پیدا کردن و تست سرورها…';

  @override
  String get nyxPublicNoPool =>
      'هنوز سرور تست‌شده‌ای نیست. «پیدا کردن سرور» را بزنید؛ یکی دو دقیقه طول می‌کشد.';

  @override
  String get nyxPublicNotice =>
      'سرورهای عمومی را افراد ناشناس اداره می‌کنند و می‌توانند ببینند ترافیک شما به کجا می‌رود. برای بانک یا کارهای خصوصی از آن‌ها استفاده نکنید.';

  @override
  String nyxPublicStartFailed(String error) {
    return 'وصل نشد: $error';
  }

  @override
  String get nyxPublicVpnDenied => 'اندروید اجازه‌ی VPN را نداد.';

  @override
  String get nyxPublicEngine => 'موتور کانفیگ‌های عمومی';

  @override
  String get nyxPublicAutoSwitch => 'عوض کردن سرور کند';

  @override
  String get nyxPublicAutoSwitchHint =>
      'هر ۳۰ ثانیه سرور را بررسی می‌کند و اگر کند یا قطع شد، به سرور دیگری می‌رود؛ اول از همان کشور.';

  @override
  String get nyxPublicMaxDelay => 'کند از (میلی‌ثانیه)';

  @override
  String get nyxPublicCheckEvery => 'بررسی هر (ثانیه)';

  @override
  String get nyxPublicRefreshEvery => 'پیدا کردن دوباره‌ی سرورها هر (دقیقه)';

  @override
  String get nyxPublicCountry => 'کشور دلخواه';

  @override
  String get nyxPublicCountryAny => 'سریع‌ترین، هر جا';

  @override
  String get nyxPublicCountryHint => 'کد دو حرفی، مثل DE؛ خالی برای هر کشوری.';

  @override
  String get nyxPublicTestUrl => 'آدرس تست';

  @override
  String get nyxSubServers => 'سرورها';

  @override
  String get nyxSubConfigs => 'کانفیگ‌ها و اشتراک‌ها';

  @override
  String get nyxSignedIn => 'وارد شده';

  @override
  String get nyxDataSaver => 'صرفه‌جویی حجم';

  @override
  String get nyxDataSaverHint =>
      'سایت‌ها و برنامه‌های ایرانی از VPN عبور نمی‌کنند (کانفیگ‌های عمومی) و حجم داخلی مصرف می‌کنند. به طور پیش‌فرض خاموش است.';

  @override
  String get nyxDataSaverHeavy => 'برنامه‌های پرمصرف پس‌زمینه هم عبور نکنند';

  @override
  String get nyxDataSaverHeavyHint =>
      'به‌روزرسانی‌های پلی‌استور و پشتیبان‌گیری عکس‌ها بیرون از VPN می‌روند. از اتصال بعدی اعمال می‌شود.';

  @override
  String get nyxDataSaverOn => 'صرفه‌جویی روشن';

  @override
  String get nyxDataSaverOff => 'صرفه‌جویی خاموش';

  @override
  String get nyxDataSaverReset => 'صفر کردن شمارنده مصرف';

  @override
  String get nyxDataSaverResetDone => 'شمارنده مصرف صفر شد';

  @override
  String get nyxFrontHop => 'فایرفاکس: مسیر رسیدن به موزیلا';

  @override
  String get nyxFrontHopHint =>
      'مسیری که حالت فایرفاکس ۵۰ گیگ برای رسیدن به موزیلا استفاده می‌کند. از شروع بعدی حالت فایرفاکس اعمال می‌شود.';

  @override
  String get nyxFrontHopRestart =>
      'ذخیره شد. برای اعمال، حالت فایرفاکس را یک بار خاموش و روشن کنید.';

  @override
  String get nyxFrontHopSaved =>
      'ذخیره شد. از شروع بعدی حالت فایرفاکس اعمال می‌شود.';

  @override
  String get nyxHopAuto => 'خودکار';

  @override
  String get nyxHopRelay => 'رله (پیش‌فرض)';

  @override
  String get nyxHopWarp => 'WARP';

  @override
  String get nyxHopPublic => 'کانفیگ عمومی';

  @override
  String get nyxHopAutoHint =>
      'فعلا مانند رله: اول مستقیم، بعد WARP داخلی موتور در صورت نیاز.';

  @override
  String get nyxHopRelayHint => 'موتور همان‌طور که هست. چیزی تغییر نمی‌کند.';

  @override
  String get nyxHopWarpHint =>
      'از ابتدا از طریق Cloudflare WARP. ممکن است موزیلا WARP را هنوز ایرانی ببیند.';

  @override
  String get nyxHopPublicHint =>
      'از طریق بهترین کانفیگ عمومی مخزن. مسیر مطمئن؛ اول مخزن را به‌روز کنید.';

  @override
  String get nyxUsageMonth => 'مصرف این ماه';

  @override
  String get nyxUsageDomestic => 'داخلی';

  @override
  String get nyxUsageInternational => 'بین‌المللی';

  @override
  String get nyxUsageSaved => 'صرفه‌جویی ≈';

  @override
  String get nyxUsageCaveat =>
      'این یک تخمین است: اپراتور تعیین می‌کند چه چیزی داخلی حساب شود. ایرانسل وقتی VPN روشن است همه را بین‌المللی حساب می‌کند.';

  @override
  String get nyxSignupGuide => 'راهنمای ثبت‌نام';

  @override
  String get nyxSignupDirect =>
      'هیچ کانفیگ عمومی آماده نیست، پس این صفحه مستقیم باز می‌شود و شاید فیلتر باشد. اول وصل شوید یا مخزن عمومی را به‌روز کنید.';

  @override
  String get nyxGuideNoAutofill =>
      'همه فرم‌ها را خودتان پر می‌کنید. NyxonFX هیچ‌وقت حسابی را برای شما پر یا ایجاد نمی‌کند.';

  @override
  String get nyxGuideMozilla1 => 'اول NyxonFX را روشن کنید.';

  @override
  String get nyxGuideMozilla2 => 'صفحه ثبت‌نام را همین‌جا باز کنید.';

  @override
  String get nyxGuideMozilla3 =>
      'از یک ایمیل واقعی که به آن دسترسی دارید استفاده کنید (جیمیل).';

  @override
  String get nyxGuideMozilla4 => 'کدی را که موزیلا ایمیل می‌کند وارد کنید.';

  @override
  String get nyxGuideMozilla5 => 'حساب را در بخش حساب‌ها اضافه کنید.';

  @override
  String get nyxGuideProton1 => 'اول وصل شوید (هر حالتی).';

  @override
  String get nyxGuideProton2 => 'صفحه account.proton.me/signup را باز کنید.';

  @override
  String get nyxGuideProton3 => 'طرح رایگان (Free) را انتخاب کنید.';

  @override
  String get nyxGuideProton4 => 'با کدی که به ایمیل‌تان می‌آید تایید کنید.';

  @override
  String get nyxGuideProton5 => 'دانلودها › WireGuard: یک کانفیگ دانلود کنید.';

  @override
  String get nyxGuideProton6 => 'فایل ‎.conf را اینجا وارد کنید.';

  @override
  String get nyxWgImport => 'واردکردن فایل WireGuard (‎.conf)';

  @override
  String get nyxWgNoFile => 'هنوز فایل WireGuard ندارید';

  @override
  String get nyxWgNotInBuild =>
      'این نسخه هنوز نمی‌تواند WireGuard را اجرا کند؛ فایل برای بعد نگه داشته می‌شود.';

  @override
  String get nyxWgOpensInApp =>
      'صفحه‌های ثبت‌نام در مرورگر داخل برنامه و از طریق یک کانفیگ سالم باز می‌شوند.';

  @override
  String get nyxWgSignUp => 'ثبت‌نام';

  @override
  String get nyxWgGetConfig => 'کانفیگ';

  @override
  String get nyxAllSettings => 'همه تنظیمات';

  @override
  String get nyxRailDoctor => 'عیب‌یابی';

  @override
  String get nyxRailShare => 'اشتراک';

  @override
  String get nyxRailAuto => 'انتخاب خودکار';

  @override
  String get nyxRailProtocol => 'پروتکل';

  @override
  String get nyxRailTheme => 'تم';

  @override
  String get nyxGroupConnection => 'اتصال';

  @override
  String get nyxGroupApp => 'برنامه';

  @override
  String get nyxGroupData => 'داده‌ها';

  @override
  String get nyxAutoSwitchFull => 'تعویض خودکار وقتی پر شد';

  @override
  String get nyxTrademarks =>
      'نام، لوگو و طرح‌های NyxonFX علامت تجاری هستند و زیر GPL نیستند (TRADEMARKS.md)';

  @override
  String get nyxIconNX => 'سپر NX (اصلی)';

  @override
  String get nyxFullEffects => 'جلوه‌های کامل';

  @override
  String get nyxFullEffectsHint =>
      'تاری زنده شیشه و پس‌زمینه متحرک. برای گوشی سنگین‌تر است؛ خاموش یعنی ظاهر سبک و سریع.';

  @override
  String get nyxEffectsOnlyFull =>
      'تاری و پس‌زمینه متحرک فقط با روشن بودن جلوه‌های کامل اعمال می‌شوند.';

  @override
  String get nyxSecAdvanced => 'پیشرفته';

  @override
  String get nyxNoVpnSignup => 'ثبت‌نام یا ورود فایرفاکس، بدون VPN دیگر';

  @override
  String get nyxNoVpnSignupHint =>
      'صفحه موزیلا از راه یک کانفیگ عمومی رایگان داخل برنامه باز می‌شود. همه چیز را خودتان وارد می‌کنید.';

  @override
  String get nyxPublicPathStarting =>
      'در حال باز کردن مسیر به موزیلا از راه کانفیگ عمومی…';

  @override
  String get nyxPublicPathFinding =>
      'در حال پیدا کردن کانفیگ عمومی سالم (تا دو دقیقه)…';

  @override
  String get nyxPublicPathOn => 'از راه کانفیگ عمومی: نیازی به VPN دیگر نیست.';

  @override
  String get nyxPublicPathFailed =>
      'هیچ کانفیگ عمومی جواب نداد، پس صفحه موزیلا مستقیم (با فرگمنت TLS) باز می‌شود.';

  @override
  String get nyxSecRouting => 'مسیریابی';

  @override
  String get nyxReconnectHint =>
      'همیشه فعال: با عوض شدن وای‌فای یا داده همراه، VPN خودش دوباره وصل می‌شود';

  @override
  String get nyxIranDirect => 'سایت‌ها و برنامه‌های ایرانی مستقیم';

  @override
  String get nyxIranDirectHint =>
      'سایت‌ها و برنامه‌های ایرانی در هر دو حالت از VPN عبور نمی‌کنند؛ پس سریع می‌مانند و داده داخلی مصرف می‌کنند';

  @override
  String get nyxSecureDns => 'DNS امن';

  @override
  String get nyxSecureDnsHint =>
      'DNS روی HTTPS و سرورهایی که VPN از آن‌ها می‌پرسد';

  @override
  String get nyxDiagnose => 'عیب‌یابی';

  @override
  String get nyxDiagnoseHint =>
      'با یک لمس: بررسی شبکه، تونل و سرور، تست پینگ و گزارش خطا';

  @override
  String get nyxDiagnosePublic => 'کانفیگ عمومی (تاخیر از طریق آن)';

  @override
  String get nyxBackupRestore => 'پشتیبان‌گیری و بازیابی';

  @override
  String get nyxBackupRestoreHint =>
      'تنظیمات، کانفیگ‌ها، اشتراک‌ها و حساب‌های فایرفاکس';

  @override
  String get nyxSubscriptionBackup => 'کپی لینک‌های اشتراک';

  @override
  String nyxSubscriptionsCopied(int count) {
    return '$count لینک اشتراک کپی شد';
  }

  @override
  String get nyxShortcuts => 'میان‌برها';

  @override
  String get nyxShortcutsHint => 'کاشی تنظیمات سریع، ویجت صفحه اصلی و پنل Edge';

  @override
  String get nyxHomeWidget => 'ویجت صفحه اصلی';

  @override
  String get nyxHomeWidgetHint => 'وضعیت VPN و اتصال با یک لمس روی صفحه اصلی';

  @override
  String get nyxHomeWidgetManual =>
      'صفحه اصلی را لمس طولانی کنید، «ویجت‌ها» را بزنید و NyxonFX را به صفحه بکشید.';

  @override
  String get nyxIpVersion => 'IPv4 / IPv6 و هسته';

  @override
  String get nyxIpVersionHint => 'نسخه IP و تنظیمات اتصال هسته';

  @override
  String get nyxNetworkDashboard => 'تنظیمات شبکه و داشبورد کلاسیک';

  @override
  String get nyxNetworkDashboardHint =>
      'داشبورد کلاسیک، سرورهای فایرفاکس، رله، پراکسی بالادستی و همه تنظیمات شبکه';

  @override
  String get nyxServiceTest => 'تست';

  @override
  String get nyxServiceTestTitle => 'سرویس‌ها از طریق این سرور';

  @override
  String get nyxServiceBlocked => 'برای این سرور مسدود';

  @override
  String get nyxServiceFail => 'در دسترس نیست';

  @override
  String get nyxServiceTesting => 'در حال تست…';

  @override
  String get nyxServiceAgain => 'تست دوباره';

  @override
  String get nyxServiceNoEngine =>
      'تست سرویس‌ها با موتور کانفیگ‌های عمومی انجام می‌شود (اندروید).';

  @override
  String get nyxServiceNote =>
      'برای این سرور مسدود: سرویس پاسخ داد اما کشور این سرور را نمی‌پذیرد (HTTP 403 یا صفحه منطقه). در دسترس نیست: تا ۸ ثانیه پاسخی نیامد.';

  @override
  String get nyxSmartActivate => 'فعال‌سازی هوشمند';

  @override
  String get nyxSmartStepSaved => 'در حال تست کانفیگ‌های خوب شما…';

  @override
  String get nyxSmartStepPool => 'در حال انتخاب سریع‌ترین کانفیگ عمومی…';

  @override
  String get nyxSmartStepFirefox => 'در حال اتصال فایرفاکس ۵۰ گیگ…';

  @override
  String get nyxSmartStepMirrors => 'دریافت کانفیگ‌های تازه از آینه‌ها…';

  @override
  String get nyxSmartStepFragment => 'فایرفاکس با فرگمنت TLS…';

  @override
  String get nyxSmartStepSni => 'فایرفاکس با تقسیم SNI…';

  @override
  String get nyxSmartStepRecord => 'فایرفاکس با رکوردهای TLS جدا…';

  @override
  String get nyxSmartDonePublic => 'با سریع‌ترین کانفیگ عمومی وصل شد';

  @override
  String get nyxSmartDoneFirefox => 'با فایرفاکس ۵۰ گیگ وصل شد';

  @override
  String get nyxSmartNone =>
      'اتصالی برقرار نشد. «حالت اضطراری ایران» را در تنظیمات › اتصال روشن کنید تا همه روش‌های ضدفیلتر امتحان شوند.';

  @override
  String get nyxSmartNoneEmergency =>
      'حتی با همه روش‌های ضدفیلتر اتصالی برقرار نشد. کمی بعد یا با شبکه دیگری دوباره امتحان کنید.';

  @override
  String get nyxRotateExit => 'چرخش سرور خروجی';

  @override
  String get nyxRotateExitHint =>
      'وقتی کانفیگ عمومی وصل است، هر چند دقیقه به کانفیگ سریع دیگری می‌رود. فقط نشانی خروجی عوض می‌شود، نه اثر انگشت دستگاه شما.';

  @override
  String get nyxEmergency => 'حالت اضطراری ایران';

  @override
  String get nyxEmergencyHint =>
      'وقتی هیچ اتصالی برقرار نشود، فعال‌سازی هوشمند به ترتیب امتحان می‌کند: کانفیگ‌های تازه از آینه‌ها، فایرفاکس با فرگمنت TLS، تقسیم SNI و رکوردهای جدا، و بعد کانفیگ‌های عمومی. روشی که جواب داد تنظیم می‌ماند.';

  @override
  String get nyxShareQr => 'اشتراک با QR';

  @override
  String get nyxShareQrTooLong =>
      'این لینک برای QR خیلی طولانی است؛ آن را اشتراک یا کپی کنید.';

  @override
  String get nyxShareQrNote =>
      'هر کس این لینک را داشته باشد می‌تواند از این کانفیگ عمومی استفاده کند. آن را در NyxonFX یا هر کلاینت v2ray اسکن کنید.';

  @override
  String get nyxShareLink => 'اشتراک';

  @override
  String get nyxCopyLink => 'کپی لینک';

  @override
  String get nyxLinkCopied => 'لینک کپی شد';

  @override
  String get nyxConfigMenu => 'بیشتر';

  @override
  String get nyxUsage => 'مصرف';

  @override
  String get nyxUsageHint =>
      'داده امروز، مدت اتصال و باقی‌مانده فایرفاکس ۵۰ گیگ';

  @override
  String get nyxUsageToday => 'داده امروز';

  @override
  String get nyxUsageConnected => 'مدت اتصال';

  @override
  String get nyxUsageNotConnected => 'وصل نیست';

  @override
  String get nyxUsageFirefoxLeft => 'باقی‌مانده فایرفاکس';

  @override
  String nyxUsageOf(String total) {
    return 'از $total';
  }

  @override
  String get nyxUsagePublicToday => 'کانفیگ‌های عمومی امروز';

  @override
  String get nyxUsageFirefoxToday => 'فایرفاکس ۵۰ گیگ امروز';

  @override
  String get nyxUsageNote =>
      'روی همین گوشی شمرده می‌شود. باقی‌مانده فایرفاکس شمارنده خود موزیلا برای حساب فعال است. مدت اتصال کانفیگ عمومی از وقتی است که برنامه اتصال را دیده.';

  @override
  String get nyxThemeTeal => 'NX فیروزه‌ای';

  @override
  String get nyxThemeGold => 'NX طلایی';

  @override
  String get nyxThemeViolet => 'NX بنفش';

  @override
  String get nyxThemeTealHint => 'زغالی مات با فیروزه‌ای درخشان. پیش‌فرض.';

  @override
  String get nyxThemeGoldHint => 'گرافیتی با طلایی گرم.';

  @override
  String get nyxThemeVioletHint => 'تقریبا مشکی با بنفش و ارغوانی.';

  @override
  String get nyxThemesHint =>
      'شش ظاهر و ظاهر دلخواه شما، همه سبک برای گوشی: کارت‌های مات، سایه نرم، بدون تاری زنده.';

  @override
  String get nyxSignupLoading => 'در حال بارگذاری صفحه از راه پراکسی…';

  @override
  String get nyxSignupLoadFailedTitle => 'صفحه باز نشد';

  @override
  String get nyxSignupLoadFailedBody =>
      'شاید این مسیر فیلتر یا کند باشد. با کانفیگ دیگری امتحان کنید یا یکی از آدرس‌های رسمی زیر را باز کنید؛ آن‌ها هم از همین پراکسی باز می‌شوند.';

  @override
  String get nyxSignupNextConfig => 'تلاش دوباره با کانفیگ دیگر';

  @override
  String get nyxSignupRetry => 'تلاش دوباره';

  @override
  String get nyxSignupAltLinks => 'آدرس‌های رسمی دیگر';

  @override
  String get nyxSignupSystemBrowser => 'باز کردن در مرورگر گوشی';

  @override
  String get nyxSignupFindingNext => 'در حال آزمودن سریع‌ترین کانفیگ بعدی…';

  @override
  String get nyxSignupNextConfigOn => 'اکنون از راه کانفیگ دیگری.';

  @override
  String get nyxSignupNoOtherConfig =>
      'کانفیگ دیگری جواب نداد؛ صفحه از همان مسیر قبلی باز می‌شود.';

  @override
  String get nyxSignupFragment => 'باز کردن با فرگمنت TLS (بدون کانفیگ)';

  @override
  String get nyxEmailAutoTitle => 'ساخت ایمیل خودکار';

  @override
  String get nyxEmailAutoCardHint =>
      'به صفحه ثبت‌نام نمی‌رسید یا ساخت ایمیل را بلد نیستید؟ پشتیبانی برایتان می‌سازد.';

  @override
  String get nyxEmailAutoIntro =>
      'سلام کاربر محترم، در صورت موفق نشدن اتصال به سایت برای ثبت‌نام و یا بلد نبودن ساخت ایمیل، با پر کردن فرم درخواست و کمی شکیبایی، ایمیل از طرف پشتیبانی برای شما ساخته و ارسال می‌گردد.';

  @override
  String get nyxEmailContinue => 'ادامه';

  @override
  String get nyxEmailFormTitle => 'فرم درخواست ساخت ایمیل';

  @override
  String get nyxEmailForFirefox => 'برای: ایمیل حساب فایرفاکس';

  @override
  String get nyxEmailForProton => 'برای: حساب Proton';

  @override
  String get nyxEmailTelegram => 'آیدی تلگرام';

  @override
  String get nyxEmailRubika => 'آیدی روبیکا';

  @override
  String get nyxEmailEmail => 'ایمیل';

  @override
  String get nyxEmailEmailHint => 'ایمیل فعلی شما، برای پاسخ پشتیبانی';

  @override
  String get nyxEmailContactRule =>
      'آیدی تلگرام یا روبیکا را پر کنید (دست‌کم یکی).';

  @override
  String get nyxEmailTelegramInvalid =>
      '۵ تا ۳۲ حرف انگلیسی، عدد یا _، که با حرف شروع شود';

  @override
  String get nyxEmailRubikaInvalid =>
      '۳ تا ۳۲ حرف انگلیسی، عدد، _ یا نقطه، که با حرف شروع شود';

  @override
  String get nyxEmailEmailInvalid =>
      'یک ایمیل درست وارد کنید، مثل name@gmail.com';

  @override
  String get nyxEmailRequired => 'این بخش لازم است';

  @override
  String get nyxEmailNoPassword =>
      'هرگز رمز عبور نفرستید؛ پشتیبانی فقط آیدی و ایمیل شما را لازم دارد.';

  @override
  String get nyxPuzzleTitle => 'بررسی امنیتی';

  @override
  String get nyxPuzzleHint =>
      'حرف جاافتاده را نگه دارید و به خانه درخشان بکشید.';

  @override
  String get nyxPuzzleWrong =>
      'این نبود. حروف جابه‌جا شدند؛ دوباره امتحان کنید.';

  @override
  String get nyxPuzzleSolved => 'تایید شد';

  @override
  String get nyxPuzzleSlot => 'خانه خالی در کلمه';

  @override
  String nyxPuzzleTile(String letter) {
    return 'حرف $letter، آن را به خانه خالی بکشید';
  }

  @override
  String get nyxEmailSubmit => 'ارسال درخواست';

  @override
  String get nyxEmailSending => 'در حال ارسال، در صورت نیاز از راه کانفیگ…';

  @override
  String get nyxEmailSentTitle => 'درخواست ارسال شد';

  @override
  String get nyxEmailSentBody =>
      'پشتیبانی به‌زودی از طریق تلگرام/روبیکا با شما تماس می‌گیرد.';

  @override
  String nyxEmailRequestId(String id) {
    return 'شناسه درخواست: $id';
  }

  @override
  String get nyxEmailFailedTitle => 'درخواست ارسال نشد';

  @override
  String get nyxEmailFailNetwork =>
      'سرور پشتیبانی نه مستقیم و نه از راه کانفیگ در دسترس نبود.';

  @override
  String get nyxEmailFailRate =>
      'از این شبکه درخواست زیادی رسیده است. لطفا یک ساعت دیگر دوباره امتحان کنید.';

  @override
  String nyxEmailFailRejected(String detail) {
    return 'سرور پشتیبانی فرم را نپذیرفت ($detail).';
  }

  @override
  String get nyxEmailFailNotConfigured =>
      'ارسال خودکار در این نسخه هنوز فعال نیست. درخواست را در تلگرام بفرستید.';

  @override
  String get nyxEmailViaTelegram => 'کپی درخواست و ارسال در تلگرام ‎@nyxonfx';

  @override
  String get nyxEmailCopied => 'درخواست کپی شد؛ آن را در گفتگو بچسبانید.';

  @override
  String get nyxEmailDone => 'تمام';

  @override
  String get nyxCompatTitle => 'تست سازگاری';

  @override
  String get nyxCompatMatrix => 'ماتریس سازگاری پلتفرم‌ها';

  @override
  String get nyxCompatButton => 'تست سازگاری';

  @override
  String get nyxCompatOptimizedRoute => 'مسیر بهینه';

  @override
  String get nyxCompatSuitableFor => 'مناسب برای برنامه';

  @override
  String get nyxCompatNotRunYet => 'هنوز آزمون نشده. «تست سازگاری» را بزنید.';

  @override
  String nyxCompatVpnOn(String name) {
    return 'VPN وصل است · $name';
  }

  @override
  String get nyxCompatVpnOff => 'VPN خاموش است؛ مسیرها جداگانه آزموده می‌شوند';

  @override
  String nyxCompatLastTest(String when) {
    return 'آخرین آزمون: $when';
  }

  @override
  String get nyxCompatNever => 'هنوز انجام نشده';

  @override
  String get nyxCompatJustNow => 'همین حالا';

  @override
  String nyxCompatMinutesAgo(int n) {
    return '$n دقیقه پیش';
  }

  @override
  String nyxCompatHoursAgo(int n) {
    return '$n ساعت پیش';
  }

  @override
  String get nyxCompatStale =>
      'این نتیجه قدیمی است و شاید دسترسی تغییر کرده باشد. دوباره آزمون کنید.';

  @override
  String get nyxCompatRetest => 'آزمون دوباره';

  @override
  String get nyxCompatQuick => 'سریع';

  @override
  String get nyxCompatFull => 'کامل';

  @override
  String get nyxCompatDisclaimer =>
      'نتیجه بر اساس دسترسی شبکه و پاسخ سرویس است و تضمین دائمی نیست.';

  @override
  String get nyxCompatImportant => 'سرویس‌های مهم';

  @override
  String get nyxCompatBestRoutes => 'بهترین مسیر برای هر سرویس';

  @override
  String get nyxCompatOk => 'در دسترس';

  @override
  String get nyxCompatSlow => 'کند یا ناپایدار';

  @override
  String get nyxCompatFailed => 'ناموفق';

  @override
  String get nyxCompatTesting => 'در حال آزمون';

  @override
  String get nyxCompatUntested => 'آزمون نشده';

  @override
  String get nyxCompatUnknown => 'نامشخص';

  @override
  String get nyxCompatGroupVideo => 'ویدیو';

  @override
  String get nyxCompatGroupSearchAi => 'جست‌وجو و هوش مصنوعی';

  @override
  String get nyxCompatGroupMessengers => 'سرویس‌های پیام‌رسان';

  @override
  String get nyxCompatGroupSocial => 'شبکه‌های اجتماعی';

  @override
  String get nyxCompatGroupWork => 'ابزارهای کاری و ابری';

  @override
  String get nyxCompatGroupStores => 'فروشگاه‌های برنامه و بازی';

  @override
  String get nyxCompatGroupNews => 'وب‌سایت‌های خبری و عمومی';

  @override
  String get nyxCompatGroupCustom => 'سرویس‌های شما';

  @override
  String get nyxCompatStepChecking => 'در حال بررسی اتصال و انتخاب مسیرها…';

  @override
  String nyxCompatStepRoute(int i, int n) {
    return 'آزمون مسیر $i از $n: DNS، مقصدها و تاخیر…';
  }

  @override
  String get nyxCompatStepAlternate =>
      'امتحان یک مسیر جایگزین برای موارد ناموفق…';

  @override
  String nyxCompatRouteN(int n) {
    return 'مسیر $n';
  }

  @override
  String get nyxCompatService => 'سرویس';

  @override
  String get nyxCompatSuggested => 'مسیر پیشنهادی';

  @override
  String get nyxCompatQuality => 'کیفیت';

  @override
  String get nyxCompatStable => 'پایدار';

  @override
  String get nyxCompatUnstable => 'ناپایدار';

  @override
  String get nyxCompatLatency => 'تاخیر';

  @override
  String get nyxCompatTestedAt => 'آخرین آزمون';

  @override
  String get nyxCompatConnect => 'اتصال به این مسیر';

  @override
  String get nyxCompatDetails => 'دیدن جزئیات';

  @override
  String nyxCompatWhy(String why) {
    return 'دلیل انتخاب: $why';
  }

  @override
  String nyxCompatWhyText(String state, int loss, String ms) {
    return '$state، افت بسته $loss٪، $ms';
  }

  @override
  String get nyxCompatNoRoute => 'هیچ مسیری این سرویس را باز نکرد.';

  @override
  String nyxCompatMs(int ms) {
    return '$ms میلی‌ثانیه';
  }

  @override
  String get nyxCompatConfigId => 'نام یا شناسه کانفیگ';

  @override
  String get nyxCompatLoss => 'افت بسته';

  @override
  String get nyxCompatEncryption => 'رمزنگاری';

  @override
  String get nyxCompatDestinations => 'مقصدهای آزموده‌شده';

  @override
  String nyxCompatLocalDns(String state) {
    return 'DNS محلی: $state';
  }

  @override
  String get nyxCompatDnsOk => 'سالم';

  @override
  String get nyxCompatDnsPoisoned => 'فیلتر (صفحه مسدود)';

  @override
  String get nyxCompatDnsFail => 'بی‌پاسخ';

  @override
  String get nyxCompatRawConfig => 'کانفیگ خام (خصوصی نگه دارید)';

  @override
  String get nyxCompatShowRaw => 'نمایش';

  @override
  String get nyxCompatCopyRaw => 'کپی';

  @override
  String get nyxCompatEncReality => 'TLS 1.3 با Reality';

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
  String get nyxCompatEncVmess => 'رمزنگاری خود VMess (بدون TLS)';

  @override
  String get nyxCompatEncNone => 'بدون رمزنگاری';

  @override
  String get nyxCompatReasonTimeout => 'پاسخ‌گویی سرویس کند است';

  @override
  String get nyxCompatReasonDns => 'نام سرویس پیدا نشد (DNS)';

  @override
  String get nyxCompatReasonTls => 'اتصال امن برقرار نشد';

  @override
  String get nyxCompatReasonRefused => 'اتصال رد یا قطع شد';

  @override
  String get nyxCompatReasonServer => 'سرویس با خطا پاسخ داد';

  @override
  String get nyxCompatReasonRegion => 'سرویس کشور این مسیر را نمی‌پذیرد';

  @override
  String get nyxCompatReasonRate =>
      'سرویس درخواست را محدود کرد؛ قضاوت ممکن نشد';

  @override
  String get nyxCompatReasonNotCheckable =>
      'این سرویس را نمی‌توان مستقیم بررسی کرد';

  @override
  String get nyxCompatReasonDest => 'آزمون مقصد انجام نشد';

  @override
  String get nyxCompatReasonRoute => 'مسیر ترافیک را عبور نداد';

  @override
  String get nyxCompatReasonSlow => 'پاسخ داد، ولی کند';

  @override
  String get nyxCompatReasonPartial => 'بعضی از مقصدهای آن پاسخ ندادند';

  @override
  String get nyxCompatReasonNoEngine => 'این نسخه موتور کانفیگ عمومی ندارد';

  @override
  String get nyxCompatReasonNoRoutes =>
      'هنوز کانفیگ عمومی برای آزمون نیست؛ مخزن را به‌روز کنید';

  @override
  String get nyxCompatHistory => 'تاریخچه کیفیت';

  @override
  String get nyxCompatHistoryEmpty => 'تاریخچه با هر آزمون پر می‌شود.';

  @override
  String get nyxCompatHistoryLegend =>
      'خط: میانگین تاخیر · ستون: سرویس‌های در دسترس';

  @override
  String get nyxCompat6h => '۶ ساعت';

  @override
  String get nyxCompat24h => '۲۴ ساعت';

  @override
  String get nyxCompat7d => '۷ روز';

  @override
  String get nyxCompatShare => 'اشتراک گزارش';

  @override
  String get nyxCompatShareHint =>
      'فقط نتیجه کلی و اطلاعات فنی بی‌خطر؛ بدون لینک یا آدرس کانفیگ.';

  @override
  String get nyxCompatEditServices => 'ویرایش سرویس‌ها';

  @override
  String get nyxCompatAddService => 'افزودن سرویس';

  @override
  String get nyxCompatServiceName => 'نام';

  @override
  String get nyxCompatServiceUrl => 'آدرس (https://…)';

  @override
  String get nyxCompatServiceInvalid => 'یک نام و یک آدرس https وارد کنید.';

  @override
  String get nyxCompatLowData => 'حالت کم‌مصرف';

  @override
  String get nyxCompatLowDataHint =>
      'مقصد و مسیر کمتر؛ مناسب اینترنت ضعیف و مصرف کمتر باتری.';

  @override
  String get nyxCompatAutoTest => 'آزمون خودکار دوره‌ای';

  @override
  String get nyxCompatAutoTestHint =>
      'هر ۳۰ دقیقه وقتی برنامه باز است، و وقتی اتصال افت می‌کند.';

  @override
  String get nyxCompatAutoSwitch => 'جابه‌جایی خودکار به مسیر بهتر';

  @override
  String get nyxCompatAutoSwitchHint =>
      'خاموش: مسیر بهتر پیشنهاد می‌شود و شما تایید می‌کنید.';

  @override
  String get nyxCompatAnimations => 'انیمیشن‌ها';

  @override
  String nyxCompatBetterRoute(String route) {
    return '$route برای سرویس‌های شما از کانفیگ وصل‌شده بهتر است.';
  }

  @override
  String get nyxCompatSwitch => 'جابه‌جایی';

  @override
  String nyxCompatSwitched(String route) {
    return 'به $route، مسیر بهتر، منتقل شد.';
  }

  @override
  String get nyxCompatSettings => 'تنظیمات آزمون';

  @override
  String get nyxCompatReportCopied => 'گزارش کپی شد.';

  @override
  String get nyxIconHex => 'شش ضلعی NX';

  @override
  String get nyxIconNeon => 'نئون NX';

  @override
  String get nyxIconHalo => 'هاله NX';

  @override
  String get nyxIconSilver => 'نقره ای NX';

  @override
  String get nyxThemeLight => 'NX روشن';

  @override
  String get nyxThemeLightHint =>
      'سفید مایل به خاکستری با متن تیره و رنگ بنفش عمیق. در نور روز خوانا.';

  @override
  String get nyxThemeDark => 'NX تاریک';

  @override
  String get nyxThemeDarkHint =>
      'مشکی واقعی و کارت‌های خنثی با آبی یخی. روی صفحه‌های OLED باتری کمتری مصرف می‌کند.';

  @override
  String get nyxThemeFireGold => 'NX طلای آتشین';

  @override
  String get nyxThemeFireGoldHint => 'مشکی با طلایی آتشین و درخشش نارنجی گرم.';

  @override
  String get nyxThemeCustom => 'دلخواه';

  @override
  String get nyxThemeCustomHint =>
      'ساخت خودتان: رنگ، روشن یا تیره، عمق، گوشه‌ها و درخشش را انتخاب کنید.';

  @override
  String get nyxCustomTheme => 'پوسته دلخواه';

  @override
  String get nyxCustomAccent => 'رنگ اصلی';

  @override
  String get nyxCustomMoreColors => 'رنگ‌های بیشتر';

  @override
  String get nyxCustomDark => 'تیره';

  @override
  String get nyxCustomLight => 'روشن';

  @override
  String get nyxCustomDepthDark => 'پس‌زمینه: زغالی ملایم تا مشکی کامل';

  @override
  String get nyxCustomDepthLight => 'پس‌زمینه: خاکستری ملایم تا سفید';

  @override
  String get nyxCustomCards => 'شفافیت کارت‌ها';

  @override
  String get nyxCustomCorners => 'گردی گوشه‌ها';

  @override
  String get nyxCustomGlow => 'درخشش';

  @override
  String get nyxCustomReset => 'بازنشانی پوسته دلخواه';

  @override
  String nyxCustomAdjusted(String direction) {
    return 'رنگ کمی $direction شد تا آیکون‌ها و خطوط خوانا بمانند (۳ به ۱).';
  }

  @override
  String get nyxCustomDarker => 'تیره‌تر';

  @override
  String get nyxCustomLighter => 'روشن‌تر';

  @override
  String get nyxCustomPreviewTitle => 'متصل';

  @override
  String get nyxCustomPreviewBody => 'متن و کارت‌ها این‌طور دیده می‌شوند.';

  @override
  String get nyxCustomPreviewButton => 'اتصال';

  @override
  String get nyxTextSize => 'اندازه متن';

  @override
  String get nyxTextSizeHint =>
      'متن بزرگ‌تر یا کوچک‌تر در کل برنامه، علاوه بر تنظیم خود گوشی.';

  @override
  String get nyxTextSizeReset => 'اندازه پیش‌فرض';

  @override
  String get nyxPaletteGrid => 'شبکه';

  @override
  String get nyxPaletteSpectrum => 'طیف';

  @override
  String get nyxPaletteSliders => 'اسلایدر';

  @override
  String get nyxPaletteHue => 'فام';

  @override
  String get nyxPaletteSaturation => 'اشباع';

  @override
  String get nyxPaletteBrightness => 'روشنایی';

  @override
  String get nyxPaletteUse => 'استفاده از این رنگ';

  @override
  String get nyxAdvSection => 'قابلیت‌های پیشرفته';

  @override
  String get nyxAdvSectionHint =>
      'ماژول‌های اختیاری؛ همه خاموش‌اند تا خودتان روشنشان کنید. ماژول خاموش هیچ کاری نمی‌کند.';

  @override
  String get nyxAdvRemove => 'حذف';

  @override
  String get nyxAdvTest => 'تست';

  @override
  String get nyxAdvTesting => 'در حال تست…';

  @override
  String get nyxAdvConnect => 'اتصال';

  @override
  String get nyxAdvNeedsEngine =>
      'به موتور کانفیگ‌های عمومی نیاز دارد (نسخه اندروید).';

  @override
  String get nyxAdvAndroidOnly => 'فقط در اندروید در دسترس است.';

  @override
  String get nyxAdvNoConfigs =>
      'اول کانفیگ‌های خودتان را در زبانه کانفیگ‌ها اضافه کنید.';

  @override
  String get nyxAdvKill => 'کیل‌سوییچ هوشمند و قفل شبکه';

  @override
  String get nyxAdvKillHint =>
      'راهنمای VPN همیشه روشن، اتصال دوباره خودکار، شبکه‌های مورد اعتماد';

  @override
  String get nyxAdvKillTitle => 'کیل‌سوییچ';

  @override
  String get nyxAdvKillSteps =>
      'اندروید فقط با تنظیم خودش ترافیک بیرون از VPN را مسدود می‌کند و هیچ برنامه‌ای به‌تنهایی نمی‌تواند. تنظیمات VPN را باز کنید، چرخ‌دنده کنار NyxonFX را بزنید و ۱) «VPN همیشه روشن» و ۲) «مسدود کردن اتصال‌های بدون VPN» را روشن کنید. این قفل اینترنت را هنگام عوض شدن سرور یا خاموش بودن NyxonFX هم قطع می‌کند.';

  @override
  String get nyxAdvKillOpen => 'باز کردن تنظیمات VPN اندروید';

  @override
  String get nyxAdvReconnect => 'اتصال دوباره خودکار';

  @override
  String get nyxAdvReconnectHint =>
      'وقتی تونل خودش قطع شود (نه وقتی شما خاموشش می‌کنید)، دوباره وصل می‌شود: بعد از ۱۵ ثانیه و سپس با فاصله بیشتر.';

  @override
  String get nyxAdvLockTitle => 'قفل شبکه';

  @override
  String get nyxAdvLock => 'قفل شبکه';

  @override
  String get nyxAdvLockHint =>
      'در شبکه‌ای که مورد اعتماد نیست و VPN خاموش است: هشدار یا اتصال';

  @override
  String get nyxAdvLockNow => 'شبکه فعلی';

  @override
  String get nyxAdvLockTrusted => 'مورد اعتماد';

  @override
  String get nyxAdvLockUntrusted => 'غیرقابل اعتماد';

  @override
  String get nyxAdvLockWarn => 'هشدار بده (اعلان)';

  @override
  String get nyxAdvLockConnect => 'VPN را خودکار وصل کن';

  @override
  String get nyxAdvLockTrustMobile => 'اعتماد به داده همراه';

  @override
  String get nyxAdvLockAddWifi => 'اعتماد به وای‌فای فعلی';

  @override
  String get nyxAdvLockLocationHint =>
      'اندروید نام وای‌فای را فقط با مجوز موقعیت مکانی نشان می‌دهد. این نام روی همین گوشی می‌ماند.';

  @override
  String get nyxAdvLockNoSsid =>
      'نام وای‌فای در دسترس نیست: به وای‌فای وصل شوید، مجوز موقعیت را بدهید و موقعیت مکانی را روشن کنید.';

  @override
  String get nyxAdvLockNote =>
      'قفل شبکه و اتصال دوباره خودکار تا وقتی NyxonFX باز یا وصل است کار می‌کنند (اندروید ممکن است برنامه بسته را متوقف کند). برای محافظت کامل از «VPN همیشه روشن» با قفل بالا استفاده کنید.';

  @override
  String get nyxAdvLockWarnTitle => 'شبکه غیرقابل اعتماد';

  @override
  String nyxAdvLockWarnBody(String network) {
    return '$network در فهرست مورد اعتماد شما نیست و VPN خاموش است.';
  }

  @override
  String get nyxAdvNetWifiHidden => 'وای‌فای (نام پنهان)';

  @override
  String get nyxAdvNetMobile => 'داده همراه';

  @override
  String get nyxAdvNetNone => 'بدون اتصال';

  @override
  String get nyxAdvSpeed => 'تست سرعت و انتخاب هوشمند';

  @override
  String get nyxAdvSpeedRowHint =>
      'تست دانلود واقعی؛ رتبه‌بندی کانفیگ‌ها با تاخیر، جیتر و افت بسته';

  @override
  String get nyxAdvSpeedTitle => 'تست سرعت';

  @override
  String get nyxAdvSpeedHint =>
      'تا ۱۰ مگابایت از سرویس تست سرعت Cloudflare از طریق کانفیگ عمومی وصل‌شده (یا انتخاب‌شده) دانلود و زمان‌گیری می‌کند.';

  @override
  String get nyxAdvSpeedRun => 'اجرای تست سرعت';

  @override
  String get nyxAdvSpeedLatency => 'تاخیر';

  @override
  String nyxAdvSpeedFailed(String error) {
    return 'تست کامل نشد: $error';
  }

  @override
  String get nyxAdvSpeedNothing => 'هیچ کانفیگ عمومی وصل یا انتخاب نشده است';

  @override
  String get nyxAdvSpeedNote =>
      'تست سرعت داده مصرف می‌کند (تا ۱۰ مگابایت). فایرفاکس ۵۰ گیگ اینجا اندازه‌گیری نمی‌شود؛ از «دکتر اتصال» استفاده کنید. امتیاز: میانه + ۲ × جیتر + ۱۵ میلی‌ثانیه برای هر درصد افت؛ کمتر بهتر است.';

  @override
  String get nyxAdvSelectTitle => 'انتخاب هوشمند';

  @override
  String get nyxAdvSelectHint =>
      'هر کدام از کانفیگ‌های شما (۱۲ مورد امیدوارکننده‌تر) چند بار تست می‌شود؛ امتیاز، تاخیر و جیتر و افت بسته را با هم می‌سنجد.';

  @override
  String get nyxAdvSelectRun => 'امتیازدهی کانفیگ‌ها';

  @override
  String get nyxAdvSelectConnect => 'اتصال به بهترین';

  @override
  String get nyxAdvSelectNone => 'هیچ کانفیگی پاسخ نداد.';

  @override
  String nyxAdvSelectDone(String name) {
    return 'انتخاب شد: $name';
  }

  @override
  String get nyxAdvAutoSelect => 'انتخاب خودکار';

  @override
  String get nyxAdvAutoSelectHint =>
      'با باز شدن برنامه، کانفیگ با بهترین امتیاز انتخاب می‌شود';

  @override
  String nyxAdvProbeLine(int median, int jitter, int loss) {
    return '$median میلی‌ثانیه · جیتر $jitter · افت $loss٪';
  }

  @override
  String get nyxAdvProbeDead => 'بدون پاسخ';

  @override
  String get nyxAdvProfiles => 'پروفایل‌های یک‌کلیکی';

  @override
  String get nyxAdvProfilesHint => 'حداکثر حریم خصوصی، سرعت بالا، استریم، بازی';

  @override
  String get nyxAdvProfilePrivacy => 'حداکثر حریم خصوصی';

  @override
  String get nyxAdvProfilePrivacyHint =>
      'DNS رمزنگاری‌شده Quad9، همه ترافیک از تونل (سایت‌های ایرانی هم)، کل دستگاه، بدون WARP';

  @override
  String get nyxAdvProfileSpeed => 'سرعت بالا';

  @override
  String get nyxAdvProfileSpeedHint =>
      'DNS کلادفلر، سایت‌های ایرانی مستقیم، WARP پشتیبان، تعویض کانفیگ‌های بالای ۲۰۰ میلی‌ثانیه';

  @override
  String get nyxAdvProfileStreaming => 'استریم';

  @override
  String get nyxAdvProfileStreamingHint =>
      'پایداری مهم‌تر از سرعت: کانفیگ در کندی‌های کوتاه (تا ۶۰۰ میلی‌ثانیه) عوض نمی‌شود تا ویدیو قطع نشود';

  @override
  String get nyxAdvProfileGaming => 'بازی';

  @override
  String get nyxAdvProfileGamingHint =>
      'اول تاخیر کم: کانفیگ‌های بالای ۱۵۰ میلی‌ثانیه سریع عوض می‌شوند؛ سایت‌های ایرانی مستقیم';

  @override
  String get nyxAdvProfileActive => 'فعال';

  @override
  String get nyxAdvProfileChanged => 'از آن زمان تغییر کرده';

  @override
  String nyxAdvProfileApplied(String name) {
    return '$name اعمال شد';
  }

  @override
  String get nyxAdvProfileNote =>
      'پروفایل فقط تنظیمات موجود را تغییر می‌دهد (DNS، تکه‌تکه کردن TLS، WARP، سایت‌های ایرانی مستقیم، نوع اتصال، تعویض موتور عمومی). بعدا می‌توانید هرکدام را عوض کنید؛ آن وقت پروفایل «تغییر کرده» نشان داده می‌شود. موتور فایرفاکس آن‌ها را در اتصال بعدی اعمال می‌کند.';

  @override
  String get nyxAdvSplit => 'تونل‌زنی تقسیمی هوشمند';

  @override
  String get nyxAdvSplitHint =>
      'پیش‌تنظیم بازی و استریم، گروه برنامه‌ها، جستجو';

  @override
  String get nyxAdvSplitPresets => 'پیش‌تنظیم‌ها';

  @override
  String get nyxAdvSplitGaming => 'حالت بازی';

  @override
  String get nyxAdvSplitStreaming => 'حالت استریم';

  @override
  String get nyxAdvSplitPresetHint =>
      'پیش‌تنظیم برنامه‌های خودش (بازی‌ها؛ یا برنامه‌های ویدیو و موسیقی) را به فهرست اضافه می‌کند و فقط همان‌ها از VPN استفاده می‌کنند. بقیه مستقیم می‌روند.';

  @override
  String nyxAdvSplitPresetDone(int count) {
    return 'اکنون $count برنامه از VPN استفاده می‌کنند';
  }

  @override
  String get nyxAdvSplitModeBypass =>
      'همه برنامه‌ها جز موارد تیک‌خورده از VPN استفاده می‌کنند';

  @override
  String get nyxAdvSplitModeOnly =>
      'فقط برنامه‌های تیک‌خورده از VPN استفاده می‌کنند';

  @override
  String get nyxAdvSplitPublic => 'برای کانفیگ‌های عمومی هم اعمال شود';

  @override
  String get nyxAdvSplitPublicHint =>
      'همین فهرست برنامه‌ها برای VPN کانفیگ‌های عمومی، از اتصال بعدی';

  @override
  String get nyxAdvSplitSearch => 'جستجوی برنامه‌ها';

  @override
  String get nyxAdvSplitListOnly =>
      'برنامه‌های تیک‌خورده از VPN استفاده می‌کنند:';

  @override
  String get nyxAdvSplitListBypass => 'برنامه‌های تیک‌خورده مستقیم می‌روند:';

  @override
  String get nyxAdvGroupAll => 'همه';

  @override
  String get nyxAdvGroupGames => 'بازی‌ها';

  @override
  String get nyxAdvGroupVideo => 'ویدیو';

  @override
  String get nyxAdvGroupAudio => 'موسیقی';

  @override
  String get nyxAdvGroupSocial => 'شبکه اجتماعی';

  @override
  String get nyxAdvGroupOther => 'سایر';

  @override
  String get nyxAdvStealth => 'حالت مخفی';

  @override
  String get nyxAdvStealthHint =>
      'یک کلید برای تکه‌تکه کردن TLS و WARP پشتیبان؛ تکه‌تکه کردن برای کانفیگ‌های عمومی';

  @override
  String get nyxAdvStealthFirefox => 'فایرفاکس ۵۰ گیگ';

  @override
  String get nyxAdvStealthFrag =>
      'نام سرور (SNI) در هر اتصال بین چند بسته TCP تقسیم می‌شود';

  @override
  String get nyxAdvStealthWarp =>
      'WARP به‌عنوان پشتیبان خودکار وقتی موزیلا مسدود است';

  @override
  String get nyxAdvStealthEch =>
      'Encrypted Client Hello خودکار می‌ماند: هرجا نام رله کلید منتشر کرده باشد استفاده می‌شود و اجباری‌شدنی نیست';

  @override
  String get nyxAdvStealthPublic => 'کانفیگ‌های عمومی (sing-box)';

  @override
  String get nyxAdvStealthPublicFrag =>
      'دست‌دهی TLS بین چند بخش TCP و رکورد TLS تقسیم می‌شود (گزینه‌های fragment در sing-box)، از اتصال بعدی';

  @override
  String get nyxAdvStealthUnchanged => 'بدون تغییر';

  @override
  String get nyxAdvStealthUnchangedHint =>
      'کانفیگ‌های Reality، Hysteria2، TUIC و WireGuard: یا دست‌دهی‌شان را پنهان می‌کنند یا از TCP استفاده نمی‌کنند';

  @override
  String get nyxAdvStealthNote =>
      'حالت مخفی ممکن است اتصال را کمی کندتر کند. خاموش کردنش تنظیمات قبلی تکه‌تکه کردن TLS و WARP را برمی‌گرداند.';

  @override
  String get nyxAdvHop => 'چندمرحله‌ای (Multi-Hop)';

  @override
  String get nyxAdvHopRowHint =>
      'دو کانفیگ خودتان را زنجیر کنید: ورودی → خروجی';

  @override
  String get nyxAdvHopTitle => 'زنجیره‌های شما';

  @override
  String get nyxAdvHopHint =>
      'ترافیک اول به سرور ورودی، بعد به سرور خروجی و سپس به اینترنت می‌رود (sing-box خروجی را از طریق ورودی شماره‌گیری می‌کند). گرداننده ورودی مقصدهای شما را نمی‌بیند و گرداننده خروجی آدرس شما را. دو مرحله کندتر است و تعویض خودکار برای زنجیره خاموش است.';

  @override
  String get nyxAdvHopNew => 'زنجیره جدید';

  @override
  String get nyxAdvHopEntry => 'ورودی (مرحله اول)';

  @override
  String get nyxAdvHopExit => 'خروجی (آنچه سایت‌ها می‌بینند)';

  @override
  String get nyxAdvHopName => 'نام (اختیاری)';

  @override
  String get nyxAdvHopNeedTwo => 'اول دست‌کم دو کانفیگ اضافه کنید.';

  @override
  String get nyxAdvHopUdpNote =>
      'خروجی Hysteria2 یا TUIC به ورودی‌ای نیاز دارد که UDP را منتقل کند.';

  @override
  String get nyxAdvHopFailed => 'زنجیره شروع نشد.';

  @override
  String get nyxAdvHopFirefox => 'زنجیره فایرفاکس ۵۰ گیگ';

  @override
  String get nyxAdvHopFirefoxHint =>
      '«پرش جلویی» از قبل زنجیره می‌سازد: با «کانفیگ عمومی»، اتصال به موزیلا از طریق یک کانفیگ عمومی انجام می‌شود (دو گرداننده).';

  @override
  String get nyxAdvHopNote =>
      'زنجیره‌ها فقط روی همین گوشی نگه داشته می‌شوند. چندمرحله‌ای هویت شما را از هر سرور پنهان می‌کند، اما سرور عمومی را قابل اعتماد نمی‌کند.';

  @override
  String get nyxAdvPrivacy => 'گزارش حریم خصوصی';

  @override
  String get nyxAdvPrivacyHint =>
      'ترافیک شما و اینکه چه کسی آن را منتقل می‌کند، فقط روی همین گوشی';

  @override
  String get nyxAdvPrivacyTraffic => 'ترافیک (شمارش‌شده روی همین گوشی)';

  @override
  String get nyxAdvPrivacySession => 'این نشست';

  @override
  String get nyxAdvPrivacyPublicToday => 'کانفیگ‌های عمومی، از تونل امروز';

  @override
  String get nyxAdvPrivacyDirectToday =>
      'کانفیگ‌های عمومی، مستقیم امروز (سایت‌های ایرانی)';

  @override
  String get nyxAdvPrivacyPublicMonth => 'کانفیگ‌های عمومی، از تونل این ماه';

  @override
  String get nyxAdvPrivacyFirefoxToday => 'فایرفاکس ۵۰ گیگ امروز';

  @override
  String get nyxAdvPrivacyFirefoxWeek => 'فایرفاکس ۵۰ گیگ، ۷ روز اخیر';

  @override
  String get nyxAdvPrivacyWho => 'چه کسی ترافیک شما را منتقل می‌کند';

  @override
  String nyxAdvPrivacyNowPublic(String server) {
    return 'اکنون: یک کانفیگ عمومی ($server) که گرداننده‌اش ناشناس است';
  }

  @override
  String get nyxAdvPrivacyNowFirefox =>
      'اکنون: فایرفاکس ۵۰ گیگ، سرورهای VPN موزیلا';

  @override
  String get nyxAdvPrivacyNowOff => 'اکنون: وصل نیست';

  @override
  String get nyxAdvPrivacyMozilla =>
      'فایرفاکس ۵۰ گیگ: موزیلا سرورها را اداره می‌کند و خروج ترافیک شما از آن‌ها را می‌بیند (سایت‌ها آدرس موزیلا را می‌بینند).';

  @override
  String get nyxAdvPrivacyPublic =>
      'کانفیگ‌های عمومی: هر کس سرور را اداره کند ترافیک شما را منتقل می‌کند و می‌تواند مقصدش را ببیند. NyxonFX آن‌ها را نمی‌شناسد.';

  @override
  String get nyxAdvPrivacyWarp =>
      'با روشن بودن WARP، بعضی اتصال‌ها از Cloudflare عبور می‌کنند.';

  @override
  String get nyxAdvPrivacyApp => 'خود NyxonFX چه می‌کند';

  @override
  String get nyxAdvPrivacyNoAnalytics =>
      'بدون آنالیتیکس، بدون تبلیغات، بدون حساب NyxonFX و بدون سرور اختصاصی.';

  @override
  String get nyxAdvPrivacyLogs =>
      'لاگ‌ها، تنظیمات، حساب‌ها و همین اعداد روی همین گوشی می‌مانند. گزارش خطا فقط وقتی خودتان بفرستید خارج می‌شود.';

  @override
  String get nyxAdvPrivacyFetches =>
      'بدون هیچ شناسه‌ای این‌ها را دانلود می‌کند: فایل تنظیمات و به‌روزرسانی‌ها از گیت‌هاب، فهرست کانفیگ‌های عمومی، و صفحه‌های موزیلا یا پروتون هنگام ورود.';

  @override
  String get nyxAdvPrivacyThisReport =>
      'این گزارش روی همین گوشی ساخته می‌شود و به هیچ جا فرستاده نمی‌شود.';

  @override
  String get nyxAdvPrivacyNote =>
      'اعداد از شمارنده‌های خود برنامه می‌آیند (شمارنده صرفه‌جویی داده برای کانفیگ‌های عمومی و شمارنده هسته برای فایرفاکس ۵۰ گیگ) و ممکن است با صورت‌حساب اپراتور فرق داشته باشند.';
}
