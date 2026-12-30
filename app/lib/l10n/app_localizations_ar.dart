// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'نظرة عامة';

  @override
  String get navAccounts => 'الحسابات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get stateConnected => 'متصل';

  @override
  String get stateConnecting => 'جارٍ الاتصال…';

  @override
  String get stateWaiting => 'في الانتظار';

  @override
  String get waitingForAccount =>
      'أضف Firefox Account من صفحة الحسابات للاتصال.';

  @override
  String get waitingForEnabledAccount =>
      'كل الحسابات متوقفة. شغّل أحدها من صفحة الحسابات.';

  @override
  String get stateError => 'خطأ';

  @override
  String get stateUnknown => 'غير معروف';

  @override
  String get restartProxy => 'إعادة تشغيل البروكسي';

  @override
  String copied(String value) {
    return 'تم نسخ $value';
  }

  @override
  String get activeAccount => 'الحساب النشط';

  @override
  String get noActiveAccount => 'لا يوجد حساب نشط';

  @override
  String get quotaNotRead => 'لم يُعرف الرصيد بعد';

  @override
  String get unlimited => 'غير محدود';

  @override
  String usedOf(String used, String limit) {
    return 'استُخدم $used من $limit';
  }

  @override
  String resets(String date) {
    return 'يُصفَّر في $date';
  }

  @override
  String switchAt(int percent) {
    return 'يُبدَّل الحساب عند $percent%';
  }

  @override
  String get publicIp => 'عنوان IP العام';

  @override
  String get testConnection => 'اختبار الاتصال';

  @override
  String get testing => 'جارٍ الاختبار…';

  @override
  String get testFailed => 'فشل';

  @override
  String milliseconds(int value) {
    return '$value مللي ثانية';
  }

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int n) {
    return 'منذ $n دقيقة';
  }

  @override
  String hoursAgo(int n) {
    return 'قبل $n ساعة';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count يومًا',
      few: 'قبل $count أيام',
      two: 'قبل يومين',
      one: 'قبل يوم',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return 'في $time';
  }

  @override
  String durationDays(int d, int h) {
    return '$d ي $h س';
  }

  @override
  String durationHours(int h, int m) {
    return '$h س $m د';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m د $s ث';
  }

  @override
  String durationSeconds(int s) {
    return '$s ث';
  }

  @override
  String accountsGuide(String size) {
    return 'لكل Firefox Account رصيد $size شهريًا. يمكنك إضافة عدة حسابات: عندما ينفد أحدها، ينتقل التطبيق إلى التالي تلقائيًا.';
  }

  @override
  String get accountsGuideUnlimited =>
      'حسابات Firefox لديها بيانات غير محدودة حاليًا.';

  @override
  String accountsOrderNote(int percent) {
    return 'بترتيب هذه القائمة: كل حساب حتى $percent٪، والحساب الأخير حتى نفاد بياناته.';
  }

  @override
  String get addAccount => 'إضافة حساب';

  @override
  String lowQuotaNotice(String size) {
    return 'رصيد هذا الحساب على وشك النفاد. أضف حسابًا آخر لتحصل على $size إضافية.';
  }

  @override
  String get noAccounts => 'لا توجد حسابات بعد';

  @override
  String get noAccountsHint => 'أضف Firefox Account للاتصال.';

  @override
  String get delayTestFailed => 'تعذّر قياس تأخير الخوادم. تحقّق من الإنترنت.';

  @override
  String get delayFromLastTest => 'من الاختبار السابق';

  @override
  String get createAccountTitle => 'ليس لديك Firefox Account؟';

  @override
  String get createAccountHint =>
      'أنشئ حسابًا مجانيًا على accounts.firefox.com، ثم عد واضغط «إضافة حساب».';

  @override
  String get moveUp => 'نقل لأعلى';

  @override
  String get moveDown => 'نقل لأسفل';

  @override
  String get statusActive => 'نشط';

  @override
  String get statusReady => 'جاهز';

  @override
  String get statusNeedsSignIn => 'يلزم تسجيل الدخول';

  @override
  String get statusRefused => 'مرفوض';

  @override
  String get statusReserved => 'محجوز';

  @override
  String get statusUnavailable => 'غير متاح';

  @override
  String statusUnavailableUntil(String date) {
    return 'غير متاح حتى $date';
  }

  @override
  String get statusDisabled => 'معطّل';

  @override
  String get statusEnabled => 'مفعّل';

  @override
  String get useNow => 'استخدام الآن';

  @override
  String get signInAgain => 'تسجيل الدخول مجددًا';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'بلغ استهلاك هذا الحساب $percent%، فتولّى الحساب التالي.';
  }

  @override
  String get reasonQuotaExhausted =>
      'نفد رصيد هذا الشهر؛ يُستخدم مجددًا بعد التصفير الشهري.';

  @override
  String get reasonSignInRequired => 'سجّل الدخول مجددًا لاستخدام هذا الحساب.';

  @override
  String get reasonSignInConfirm =>
      'تطلب Mozilla تأكيد تسجيل الدخول: اضغط «تسجيل الدخول مجددًا» (يلزم الرمز فقط).';

  @override
  String reasonSignInFailed(String detail) {
    return 'فشل تسجيل الدخول التلقائي ($detail). سجّل الدخول مجددًا.';
  }

  @override
  String reasonSignInWait(String time) {
    return 'توقف آخر تسجيل دخول تلقائي عن العمل بعد قليل؛ المحاولة التالية الساعة $time.';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'لم يكتمل تسجيل الدخول التلقائي ($detail)؛ ستتم المحاولة مجددًا الساعة $time.';
  }

  @override
  String get reasonNotEntitled =>
      'رفضت موزيلا هذا الحساب. سجّل الدخول إليه مرة أخرى؛ وإن رُفض مجددًا فموزيلا لا تمنح هذا الحساب الـ VPN (غالبًا حساب ببريد مؤقت)، فأضف حسابًا آخر.';

  @override
  String get more => 'المزيد';

  @override
  String get refreshQuota => 'تحديث الرصيد';

  @override
  String get remove => 'إزالة';

  @override
  String get removeTitle => 'إزالة الحساب؟';

  @override
  String removeBody(String name) {
    return 'سيُحذف الحساب $name وبيانات دخوله المحفوظة من هذا الكمبيوتر. يمكنك إضافته مرة أخرى لاحقًا.';
  }

  @override
  String get unlimitedQuota => 'رصيد غير محدود';

  @override
  String get signInTitle => 'تسجيل الدخول';

  @override
  String get signInIntro => 'سجّل الدخول باستخدام Firefox Account.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailInvalid => 'أدخل البريد الإلكتروني للحساب';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordEmpty => 'أدخل كلمة المرور';

  @override
  String get show => 'إظهار';

  @override
  String get hide => 'إخفاء';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get done => 'تم';

  @override
  String get close => 'إغلاق';

  @override
  String get noBrowserTitle => 'لا يوجد متصفح على هذا الجهاز';

  @override
  String get noBrowserText => 'افتح هذا العنوان على هاتفك أو حاسوبك:';

  @override
  String get cancel => 'إلغاء';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول…';

  @override
  String get accountReady => 'الحساب جاهز';

  @override
  String get accountReadyHint => 'أُضيف في آخر قائمة الحسابات.';

  @override
  String get captchaLabel => 'الأحرف في الصورة';

  @override
  String get codeLabel => 'الرمز';

  @override
  String get captchaBroken => 'تعذّر عرض صورة CAPTCHA.';

  @override
  String stepEmailCode(String email) {
    return 'أرسلت Mozilla رمزًا إلى $email. أدخله هنا.';
  }

  @override
  String get stepTotp => 'أدخل الرمز من تطبيق المصادقة.';

  @override
  String stepUnblockCode(String email) {
    return 'رصدت Mozilla تسجيل دخول غير معتاد، وأرسلت رمز إلغاء الحظر إلى $email. أدخله هنا.';
  }

  @override
  String get stepCaptcha => 'اكتب الأحرف الظاهرة في الصورة.';

  @override
  String stepEmailLink(String email) {
    return 'افتح رابط التأكيد الذي أرسلته Mozilla إلى $email. ستستمر العملية تلقائيًا.';
  }

  @override
  String get signInFailed => 'لم تتم إضافة الحساب.';

  @override
  String get signInCancelled => 'أُلغي تسجيل الدخول.';

  @override
  String get signInNoAccount =>
      'لا يوجد Firefox Account بهذا البريد الإلكتروني.';

  @override
  String get signInNoAccountHint =>
      'تحقق من البريد الإلكتروني، أو أنشئ به Firefox Account مجانيًا على موقع Mozilla، وأكّده من بريدك، ثم أضفه هنا.';

  @override
  String get createAccountButton => 'إنشاء Firefox Account';

  @override
  String get signInWrongPassword => 'كلمة المرور غير صحيحة.';

  @override
  String get signInNoPassword =>
      'هذا الحساب بلا كلمة مرور: أُنشئ عبر تسجيل الدخول بـ Google أو Apple. عيّن كلمة مرور، ثم سجّل الدخول بها هنا.';

  @override
  String get setPasswordButton => 'تعيين كلمة مرور';

  @override
  String get signInTooManyAttempts =>
      'محاولات كثيرة جدًا. انتظر قليلًا ثم أعد المحاولة.';

  @override
  String get signInUnblockRejected =>
      'لم يُقبل رمز إلغاء الحظر. استخدم الرمز من أحدث رسالة من Mozilla.';

  @override
  String get signInWrongCode =>
      'الرمز خاطئ أو منتهي الصلاحية. استخدم الرمز من أحدث رسالة من Mozilla؛ يتوقف الرمز القديم عن العمل عند إرسال رمز جديد.';

  @override
  String get signInWrongTotp =>
      'الرمز خاطئ. أدخل الرمز الذي يعرضه تطبيق المصادقة الآن.';

  @override
  String get signInTooManyCodes =>
      'رموز خاطئة كثيرة جدًا. ابدأ تسجيل الدخول من جديد.';

  @override
  String get signInTimedOut =>
      'استغرق تسجيل الدخول وقتًا طويلًا. ابدأه من جديد.';

  @override
  String get signInNetwork =>
      'تعذّر الوصول إلى Mozilla. تحقق من الإنترنت وأعد المحاولة.';

  @override
  String get signInDns =>
      'لم يستجب DNS. شغّل DNS النظام في الإعدادات، أو أعد ضبط الإعدادات.';

  @override
  String get coreConnecting => 'جارٍ الاتصال بالنواة…';

  @override
  String get coreLost => 'انقطع الاتصال بالنواة. جارٍ إعادة المحاولة…';

  @override
  String get cantReachCore => 'تعذّر الوصول إلى النواة';

  @override
  String get startingCore => 'جارٍ تشغيل النواة…';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String errNoCore(String path) {
    return 'لم يُعثر على برنامج النواة بجوار التطبيق ($path).';
  }

  @override
  String errCoreExited(String detail) {
    return 'توقفت النواة: $detail';
  }

  @override
  String get errNotAnswering => 'النواة لا تستجيب.';

  @override
  String get errRefused =>
      'رفضت النواة الاتصال بالتطبيق؛ ربما تعود لنسخة أخرى منه.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsNoMatch => 'لا توجد نتائج';

  @override
  String get sectionGeneral => 'عام';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get theme => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get closeBehavior => 'عند إغلاق النافذة';

  @override
  String get closeAsk => 'السؤال في كل مرة';

  @override
  String get closeTray => 'الإخفاء بجوار الساعة';

  @override
  String get closeQuit => 'إنهاء التطبيق';

  @override
  String get sectionConnection => 'الاتصال';

  @override
  String get localProxy => 'البروكسي المحلي';

  @override
  String get systemProxy => 'بروكسي النظام';

  @override
  String get sectionRouting => 'التوجيه';

  @override
  String get routingDirect => 'اتصال مباشر للمواقع المحلية';

  @override
  String get routingDirectHint =>
      'مواقع البلد المختار وعناوين IP الخاصة به تتصل مباشرةً دون VPN، فتُفتح أسرع وتوفّر من رصيدك.';

  @override
  String get region => 'البلد';

  @override
  String get regionIr => 'إيران';

  @override
  String get regionCn => 'الصين';

  @override
  String get regionRu => 'روسيا';

  @override
  String get regionAf => 'أفغانستان';

  @override
  String get regionTr => 'تركيا';

  @override
  String get regionId => 'إندونيسيا';

  @override
  String get regionBr => 'البرازيل';

  @override
  String get regionNone => 'لا شيء';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get dataFolder => 'مجلد البيانات';

  @override
  String get openFolder => 'فتح المجلد';

  @override
  String get unofficialNote => 'عميل غير رسمي. لا صلة له بـ Mozilla.';

  @override
  String get closeTitle => 'إغلاق النافذة؟';

  @override
  String get closeBody =>
      'عند الإخفاء بجوار الساعة يبقى VPN متصلًا، أما الإنهاء فيقطعه.';

  @override
  String get rememberChoice => 'تذكّر اختياري';

  @override
  String get minimizeToTray => 'إخفاء بجوار الساعة';

  @override
  String get quit => 'إنهاء';

  @override
  String get trayOpen => 'فتح';

  @override
  String get trayQuit => 'إنهاء';

  @override
  String get trayProxyOnly => 'خدمة البروكسي فقط';

  @override
  String get traySetSystemProxy => 'تعيين بروكسي النظام';

  @override
  String errPortInUse(String port) {
    return 'المنفذ $port يستخدمه برنامج آخر، لذا لا يستطيع التطبيق الوصول إلى نواته.';
  }

  @override
  String proxyPortInUse(String port) {
    return 'تعذّر تشغيل البروكسي لأن برنامجًا آخر يستخدم المنفذ $port.';
  }

  @override
  String get changePort => 'تغيير المنفذ';

  @override
  String get portDialogTitle => 'اختر منفذًا';

  @override
  String portDialogBody(String port) {
    return 'المنفذ $port مشغول. نقترح أدناه منفذًا متاحًا؛ ويمكنك كتابة منفذ آخر.';
  }

  @override
  String get portChangeBody =>
      'تتصل التطبيقات بهذا المنفذ. اختر منفذًا بين 1024 و65535.';

  @override
  String get portLabel => 'المنفذ';

  @override
  String get portInvalid => 'أدخل منفذًا من 1024 إلى 65535';

  @override
  String get portBusy => 'هذا المنفذ مستخدم أيضًا';

  @override
  String get portInUse => 'برنامج آخر يستخدم هذا المنفذ';

  @override
  String get save => 'حفظ';

  @override
  String get proxyPort => 'منفذ البروكسي';

  @override
  String get appPort => 'منفذ التطبيق';

  @override
  String get welcomeTitle => 'مرحبًا';

  @override
  String get welcomeBody =>
      'اختر لغتك وبلدك. تُفتح مواقع بلدك مباشرةً دون VPN، فتكون أسرع وتوفّر من رصيدك.';

  @override
  String get start => 'ابدأ';

  @override
  String routingSuggestTitle(String country) {
    return 'فتح مواقع $country مباشرةً؟';
  }

  @override
  String routingSuggestBody(String country) {
    return 'ستُفتح مواقع وعناوين IP الخاصة بـ $country مباشرةً دون VPN. يمكنك تغيير ذلك في التوجيه.';
  }

  @override
  String get yes => 'نعم';

  @override
  String get notNow => 'ليس الآن';

  @override
  String get navServers => 'الخوادم';

  @override
  String get navLogs => 'السجلات';

  @override
  String get realDelay => 'التأخير الفعلي';

  @override
  String noticePort(String port) {
    return 'بروكسي Mozilla لا يتصل بالمنفذ $port. لا تمر عبر VPN إلا المنافذ 80 و443 و8080 و8443.';
  }

  @override
  String get noticeCommand => 'هذا النوع من الاتصال غير مدعوم في VPN.';

  @override
  String noticeTimes(int count, String time) {
    return '$count مرة، آخرها $time';
  }

  @override
  String get dismiss => 'تجاهل';

  @override
  String get modeRecommended => 'مُوصى به';

  @override
  String get modeFastest => 'الأسرع';

  @override
  String get modeRecommendedHint => 'تختار Mozilla الموقع نيابةً عنك.';

  @override
  String get modeFastestHint => 'الموقع الأقل تأخيرًا عند كل اتصال.';

  @override
  String get testDelay => 'اختبار التأخير الفعلي';

  @override
  String get testingDelay => 'جارٍ الاختبار… قد يستغرق ذلك دقيقة';

  @override
  String get search => 'بحث';

  @override
  String get noAnswer => 'لا استجابة';

  @override
  String get noLocationAnswered =>
      'لم يستجب أي خادم؛ الخوادم محجوبة على هذا الإنترنت. فعّل WARP في الإعدادات ليختبر التطبيق عبره.';

  @override
  String get noLocationAnsweredWarp =>
      'لم يستجب أي خادم، حتى عبر WARP. جرّب اتصالًا آخر بالإنترنت.';

  @override
  String get noLocationAnsweredPlain =>
      'لم يستجب أي خادم. جرّب اتصالًا آخر بالإنترنت.';

  @override
  String get noLocationAnsweredWarpLater =>
      'لم يستجب أي خادم. ما زال WARP يبحث عن طريق؛ أعد الاختبار بعد قليل.';

  @override
  String get dataUsage => 'استهلاك البيانات';

  @override
  String get usageToday => 'اليوم';

  @override
  String get usageYesterday => 'أمس';

  @override
  String get usageNone => 'لم يُستهلك شيء بعد.';

  @override
  String get usageDown => 'تنزيل';

  @override
  String get usageUp => 'رفع';

  @override
  String get usageVpn => 'حركة VPN';

  @override
  String get usageDirect => 'الحركة المباشرة';

  @override
  String get usageReset => 'تصفير استهلاك البيانات';

  @override
  String get usageResetTitle => 'تصفير استهلاك البيانات';

  @override
  String get usageResetBody =>
      'سيتم حذف إحصاءات الاستهلاك لكل الأيام، ولا يمكن التراجع عن ذلك.';

  @override
  String get usageResetConfirm => 'تصفير';

  @override
  String get usageTotal => 'المجموع';

  @override
  String get usageAll => 'الكل';

  @override
  String get usageWeek => 'آخر 7 أيام';

  @override
  String get usageMonth => 'آخر 30 يومًا';

  @override
  String usagePage(int page, int pages) {
    return 'الصفحة $page من $pages';
  }

  @override
  String get usageNewer => 'أيام أحدث';

  @override
  String get usageOlder => 'أيام أقدم';

  @override
  String delayProgress(int done, int total) {
    return 'تم اختبار $done من $total';
  }

  @override
  String get stopDelayTest => 'إيقاف';

  @override
  String testedAgo(String ago) {
    return 'اختُبر $ago';
  }

  @override
  String delaySummary(int answered, int total) {
    return 'استجاب $answered من $total';
  }

  @override
  String get noServers =>
      'لا توجد خوادم بعد. ستظهر بمجرد وصول النواة إلى Mozilla.';

  @override
  String get levelAll => 'الكل';

  @override
  String get filter => 'تصفية';

  @override
  String get follow => 'تمرير تلقائي';

  @override
  String get clear => 'مسح';

  @override
  String get copyAll => 'نسخ';

  @override
  String get logsCopied => 'تم نسخ السجلات';

  @override
  String get noLogs => 'السجل فارغ حتى الآن.';

  @override
  String get sectionAccounts => 'تبديل الحساب تلقائيًا';

  @override
  String get switchThreshold => 'تبديل الحساب عند';

  @override
  String get switchThresholdHint =>
      'ينتقل التطبيق إلى الحساب التالي عند استهلاك هذه النسبة من الرصيد.';

  @override
  String get signInMethod => 'طريقة تسجيل الدخول';

  @override
  String get signInMethodBrowser => 'تسجيل الدخول عبر المتصفح';

  @override
  String get signInMethodApi => 'تسجيل الدخول المباشر';

  @override
  String get browserSignInBroken => 'تعذّر فتح صفحة تسجيل الدخول.';

  @override
  String get browserSignInBlocked =>
      'لم تُكمل Mozilla الخطوة الأخيرة لإضافة الحساب (خطأ HTTP 406).';

  @override
  String get browserSignInFallback => 'تسجيل الدخول بالبريد وكلمة المرور';

  @override
  String get backupExport => 'حفظ نسخة احتياطية';

  @override
  String get backupImport => 'استيراد نسخة احتياطية';

  @override
  String backupSaved(String name) {
    return 'تم الحفظ: $name';
  }

  @override
  String get backupImportTitle => 'إضافة هذه الحسابات؟';

  @override
  String get backupAccountExists => 'مضاف من قبل؛ سيؤخذ تسجيل دخوله من الملف';

  @override
  String get backupImportAction => 'إضافة';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count حسابات',
      one: 'تمت إضافة حساب واحد',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'خوادم DNS';

  @override
  String get dnsSystem => 'النظام';

  @override
  String get dnsAuto => 'تلقائي (Cloudflare وGoogle وQuad9)';

  @override
  String get dnsCustom => 'مخصص';

  @override
  String get dnsCustomHint =>
      'واحد في كل سطر: https://…/dns-query أو tls://… أو عنوان IP.';

  @override
  String get dnsFallback => 'الرجوع إلى DNS النظام';

  @override
  String get testDns => 'اختبار DNS';

  @override
  String get transport => 'البروتوكول';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'إصدار IP';

  @override
  String get ipVersionAuto => 'تلقائي (IPv4 أولًا ثم IPv6)';

  @override
  String get ipVersionDual => 'كلاهما معًا (Dual-Stack)';

  @override
  String get ipVersionV6First => 'IPv6 أولًا ثم IPv4';

  @override
  String get ipVersionV4 => 'IPv4 فقط';

  @override
  String get ipVersionV6 => 'IPv6 فقط';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint => 'حجم حزم واجهة VPN، من 1280 إلى 9000. فارغ: تلقائي.';

  @override
  String get tunMtuInvalid => 'رقم من 1280 إلى 9000، أو فارغ';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'مباشر';

  @override
  String get directRulesHint =>
      'المواقع والعناوين في هذه القائمة تُفتح دون VPN، مباشرة عبر اتصالك بالإنترنت.';

  @override
  String get restoreRegionRules => 'استعادة قواعد البلد';

  @override
  String get blockRules => 'حظر';

  @override
  String get blockRulesHint =>
      'المواقع والعناوين في هذه القائمة محظورة: الإعلانات مثلًا، أو مواقع لا تريد فتحها أبدًا.';

  @override
  String get proxyRules => 'دائمًا عبر الوكيل';

  @override
  String get proxyRulesHint =>
      'المواقع والعناوين في هذه القائمة تمر دائمًا عبر الوكيل، حتى لو كانت في قائمة المباشر أو الحظر أيضًا.';

  @override
  String get rulesTitle => 'القواعد';

  @override
  String get ruleSyntaxTitle => 'طريقة كتابة القواعد';

  @override
  String get resolveDomains => 'تطبيق قواعد IP على النطاقات';

  @override
  String get routingLists => 'ملفات geo';

  @override
  String routingMissingTags(String rules) {
    return 'استُبعدت لأن القوائم لا تحتوي هذا الوسم: $rules. قد يحتويه مصدر قوائم آخر.';
  }

  @override
  String get listSourceNoIranTitle => 'هذه القوائم ناقصة لإيران';

  @override
  String listSourceNoIran(String source, String better) {
    return 'لا تحتوي $source على قائمة مواقع إيران، فتمر عبر VPN. لإيران، $better أفضل.';
  }

  @override
  String get listSourceNoIranConfirm => 'استخدمها';

  @override
  String get listSource => 'مصدر القوائم';

  @override
  String get listSourceCustom => 'مضبوط يدويًا';

  @override
  String listsUpdatedAgo(String ago) {
    return 'آخر تحديث: $ago';
  }

  @override
  String get updateLists => 'تحديث ملفات geo';

  @override
  String get listsUpdated => 'تم تحديث ملفات geo.';

  @override
  String get testDestination => 'فحص المسار';

  @override
  String get destinationHint => 'اسم نطاق أو عنوان IP أو رابط';

  @override
  String get check => 'فحص';

  @override
  String get routeDirect => 'يمر مباشرةً';

  @override
  String get routeProxy => 'يمر عبر VPN';

  @override
  String get routeBlock => 'محظور';

  @override
  String ruleMatched(String rule) {
    return 'القاعدة: $rule';
  }

  @override
  String get portRefusedNote => 'بروكسي Mozilla لا يتصل بهذا المنفذ.';

  @override
  String get sectionAdvanced => 'متقدم';

  @override
  String get tlsFragment => 'تجزئة TLS';

  @override
  String get tlsFragmentAuto => 'تلقائي';

  @override
  String get tlsFragmentAutoHint =>
      'يجرّب طرقًا أخرى إذا تعذّر إنشاء الاتصال العادي.';

  @override
  String get tlsFragmentOff => 'معطّل';

  @override
  String get tlsFragmentFirstByte => 'البايت الأول';

  @override
  String get tlsFragmentSni => 'اسم الخادم (SNI)';

  @override
  String get tlsFragmentFirstByteHint =>
      'يفصل ترويسة TLS عند البايت الأول (0x16)';

  @override
  String get tlsFragmentSniHint => 'يقسّم اسم الخادم (SNI) على عدة حزم TCP';

  @override
  String get tlsFragmentRecord => 'سجل TLS';

  @override
  String get tlsFragmentRecordHint => 'يقسّم اسم الخادم (SNI) على سجلَّي TLS';

  @override
  String get tlsFragmentOffHint => 'اتصال TLS عادي';

  @override
  String get sectionBypass => 'إذا كانت Mozilla محجوبة';

  @override
  String get sharedRelay => 'الترحيل المشترك';

  @override
  String get sharedRelayHint =>
      'استخدم خوادم الترحيل المشتركة إذا حظرت موزيلا منطقتك. لخادم الترحيل الشخصي المفعّل الأولوية.';

  @override
  String get personalRelay => 'الترحيل الشخصي';

  @override
  String get apiRelay => 'خادم الترحيل';

  @override
  String get apiRelayUse => 'استخدام خادم الترحيل';

  @override
  String get apiRelayHint =>
      'Cloudflare Worker الخاص بك، أو relay.php على استضافتك.\nيُستخدم فقط عندما لا تجيب Mozilla مباشرة: يمر عبره تسجيل الدخول والحسابات وقائمة الخوادم، لا حركة VPN.';

  @override
  String get upstreamProxy => 'بروكسي المنبع';

  @override
  String get upstreamProxyOn => 'بروكسي المنبع قيد التشغيل';

  @override
  String get upstreamProxyAddress => 'عنوان البروكسي';

  @override
  String get upstreamProxyPort => 'المنفذ';

  @override
  String get upstreamProxyHint =>
      'يمر الاتصال بـ Mozilla عبر هذا البروكسي، للشبكات التي تحجب Mozilla أو تبطئها.\nإذا كان البروكسي يعمل على هذا الجهاز، فاستثنِه من VPN.';

  @override
  String get upstreamProxyInvalid => 'أدخل عنوان البروكسي، مثل 127.0.0.1.';

  @override
  String get upstreamProxyInvalidPort => 'أدخل منفذًا من 1 إلى 65535.';

  @override
  String get upstreamProxyOwn =>
      'هذا هو بروكسي هذا التطبيق نفسه. أدخل بروكسيًا آخر.';

  @override
  String get apiRelayInvalid => 'يجب أن يكون عنوان https://.';

  @override
  String get listenAddress => 'الوصول إلى البروكسي';

  @override
  String get listenLocal => '127.0.0.1 · هذا الجهاز فقط';

  @override
  String get listenAll => '0.0.0.0 · كل الشبكات (LAN)';

  @override
  String get proxyUsername => 'اسم مستخدم البروكسي';

  @override
  String get proxyPassword => 'كلمة مرور البروكسي';

  @override
  String get proxyLoginHint =>
      'يجب على التطبيقات إدخال هذه البيانات للاتصال بالبروكسي. اتركهما فارغين للاتصال دونها.';

  @override
  String get loginBothOrNone => 'املأ الحقلين معًا، أو اترك كليهما فارغين.';

  @override
  String get proxyLogin => 'مصادقة البروكسي';

  @override
  String get idleSleep => 'السكون بعد الخمول لمدة';

  @override
  String get sleepNever => 'أبدًا';

  @override
  String sleepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get sleepHour => 'ساعة واحدة';

  @override
  String get showPublicIp => 'إظهار عنوان IP العام';

  @override
  String get speedInNotification => 'عرض السرعة في الإشعار';

  @override
  String get showAppModeSwitch => 'تبديل سريع لوضع VPN';

  @override
  String get liveTraffic => 'السرعة الآن';

  @override
  String get totalTraffic => 'إجمالي البيانات';

  @override
  String get verboseLogs => 'سجلات مفصّلة';

  @override
  String get webDashboard => 'لوحة التحكم عبر الويب';

  @override
  String get webDashboardOpen => 'فتح';

  @override
  String get webDashboardHint => 'إعدادات متقدمة وأدوات إضافية';

  @override
  String numberInvalid(int min, int max) {
    return 'أدخل رقمًا من $min إلى $max';
  }

  @override
  String get notifySwitchedTitle => 'تم تبديل الحساب';

  @override
  String notifySwitchedBody(String name) {
    return 'يُستخدم الآن $name.';
  }

  @override
  String get notifySignInTitle => 'يلزم تسجيل الدخول';

  @override
  String get notifySignInBody =>
      'أحد الحسابات يحتاج إلى تسجيل الدخول مجددًا من صفحة الحسابات.';

  @override
  String get navAbout => 'حول';

  @override
  String get appVersionLabel => 'إصدار التطبيق';

  @override
  String get coreVersionLabel => 'إصدار النواة';

  @override
  String get checkUpdates => 'التحقق من التحديثات';

  @override
  String get checkingUpdates => 'جارٍ التحقق…';

  @override
  String get upToDate => 'لديك أحدث إصدار.';

  @override
  String updateAvailable(String version) {
    return 'الإصدار $version متاح.';
  }

  @override
  String updateRequired(String version) {
    return 'يرجى التحديث إلى الإصدار $version. هذا التحديث ضروري.';
  }

  @override
  String get download => 'تنزيل';

  @override
  String updateCheckFailed(String error) {
    return 'تعذّر التحقق من التحديثات: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'تعذّر الوصول إلى GitHub. تحقّق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get updateNow => 'تحديث';

  @override
  String updateDownloading(String version) {
    return 'جارٍ تنزيل الإصدار $version…';
  }

  @override
  String updateReady(String version) {
    return 'الإصدار $version جاهز للتثبيت.';
  }

  @override
  String updateInstalling(String version) {
    return 'جارٍ تثبيت الإصدار $version. سيُغلق التطبيق ثم يُفتح من جديد.';
  }

  @override
  String updateFailed(String version) {
    return 'تعذّر التحديث إلى الإصدار $version.';
  }

  @override
  String updateDone(String version) {
    return 'تم التحديث إلى الإصدار $version.';
  }

  @override
  String updateRolledBack(String version) {
    return 'لم يكتمل التحديث إلى الإصدار $version، فعاد التطبيق إلى الإصدار السابق.';
  }

  @override
  String updateDenied(String version) {
    return 'لم يسمح النظام للتطبيق باستبدال ملفاته، فلم يُثبَّت الإصدار $version. نزّله وثبّته يدويًا.';
  }

  @override
  String updateDeniedMac(String version) {
    return 'لم يسمح macOS للتطبيق بتحديث نفسه إلى الإصدار $version. اسمح لـ Arman VPN في System Settings › Privacy & Security › App Management، أو نزّل الإصدار الجديد.';
  }

  @override
  String get repoNotSet => 'لم يُحدَّد مستودع GitHub بعد.';

  @override
  String get sourceCode => 'الشيفرة المصدرية';

  @override
  String get tapToConnect => 'انقر للاتصال';

  @override
  String get tapToDisconnect => 'انقر لقطع الاتصال';

  @override
  String get startOnBoot => 'التشغيل عند بدء النظام';

  @override
  String get connectOnStartup => 'الاتصال تلقائيًا عند بدء التشغيل';

  @override
  String get autostartShowsWindow => 'إظهار نافذة التطبيق';

  @override
  String get proxyServiceActive => 'خدمة البروكسي تعمل';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get groupApp => 'التطبيق';

  @override
  String get groupNetwork => 'الشبكة';

  @override
  String get stateOff => 'غير متصل';

  @override
  String get tapToConnectPhone => 'اضغط للاتصال';

  @override
  String get tapToDisconnectPhone => 'اضغط لقطع الاتصال';

  @override
  String get tapToConnectTv => 'اضغط OK للاتصال';

  @override
  String get tapToDisconnectTv => 'اضغط OK لقطع الاتصال';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'الموقع المُوصى به';

  @override
  String dataLeftOf(String limit) {
    return 'من $limit';
  }

  @override
  String get homeLocation => 'الموقع';

  @override
  String get connectedTo => 'متصل بـ';

  @override
  String get vpnNotAllowed => 'يحتاج VPN إلى إذنك. اضغط الزر مجددًا واسمح به.';

  @override
  String get dataUsedTitle => 'البيانات المستخدمة';

  @override
  String get monthlyData => 'البيانات';

  @override
  String get bypassApps => 'بروكسي لكل تطبيق';

  @override
  String get appClipboardImport => 'استيراد من الحافظة';

  @override
  String get appClipboardExport => 'تصدير إلى الحافظة';

  @override
  String get appClipboardUnavailable => 'تعذّر الوصول إلى الحافظة.';

  @override
  String get appClipboardNoMatches =>
      'لا توجد تطبيقات مثبّتة تطابق أسماء الحزم في الحافظة.';

  @override
  String get appClipboardMerge => 'دمج';

  @override
  String get appClipboardReplace => 'استبدال';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'عدد التطبيقات المثبّتة المطابقة هو $count. هل تريد إضافتها إلى التحديد الحالي أم استبداله بها؟',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم استيراد $count من التطبيقات.',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نسخ $count من أسماء الحزم.',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'تعذّر الاتصال. تحقّق من الإنترنت.';

  @override
  String get failUnreachable =>
      'تعذّر الوصول إلى خوادم Mozilla. جرّب اتصال إنترنت آخر.';

  @override
  String get failUpstreamProxy =>
      'تعذّر الوصول إلى Mozilla عبر بروكسي المنبع. تأكد من أنه يعمل.';

  @override
  String get failInsideVpn => 'هذا الإنترنت يمر بالفعل عبر VPN. أوقفه.';

  @override
  String get failRefused =>
      'رفض خادم Mozilla الاتصال. حاول مجددًا بعد بضع دقائق.';

  @override
  String get failLocationRefused =>
      'هذه الدولة غير متاحة لحسابك. اختر دولة أخرى.';

  @override
  String get useRecommendedLocation => 'استخدام الموقع المُوصى به';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'اخترت $chosen، لكن عنوان IP الخاص بك في $exit.';
  }

  @override
  String get failSignIn =>
      'انتهت صلاحية تسجيل دخول هذا الحساب. سجّل الدخول مجددًا من صفحة الحسابات.';

  @override
  String get failQuota => 'نفدت بيانات هذا الشهر. أضف حسابًا آخر.';

  @override
  String get failNotEntitled =>
      'لا تسمح Mozilla لهذا الحساب باستخدام VPN. أضف حسابًا آخر.';

  @override
  String get failRegion => 'لا تقدّم Mozilla خدمتها في بلدك.';

  @override
  String get failServer =>
      'خدمة Mozilla بها مشكلة مؤقتة. سيعيد التطبيق المحاولة تلقائيًا.';

  @override
  String get failNoAccount => 'لا يوجد حساب جاهز. افتح صفحة الحسابات.';

  @override
  String get failTestSite =>
      'تم الاتصال بالخادم، لكن المواقع لا تفتح. جرّب دولة أخرى.';

  @override
  String get failOther => 'تعذّر الاتصال. حاول مجددًا.';

  @override
  String get failNoInternet =>
      'لا يوجد اتصال بالإنترنت. تحقّق من Wi-Fi أو بيانات الجوال.';

  @override
  String get waitingForNetwork => 'في انتظار الاتصال بالإنترنت…';

  @override
  String proxyStartFailed(String port) {
    return 'تعذّر تشغيل البروكسي على المنفذ $port. اختر منفذًا آخر.';
  }

  @override
  String get connectionSettings => 'إعدادات الاتصال';

  @override
  String get appModeExclude => 'استثناء التطبيقات المحددة';

  @override
  String get appModeInclude => 'تمرير التطبيقات المحددة فقط';

  @override
  String get appModeExcludeHint =>
      'تتصل التطبيقات المحددة مباشرةً، لا عبر VPN: مثل تطبيقات البنوك التي ترفض العناوين الأجنبية.';

  @override
  String get appModeIncludeHint =>
      'تمر التطبيقات المحددة فقط عبر VPN؛ وتتصل البقية مباشرةً.';

  @override
  String get modeAllApps => 'كل التطبيقات';

  @override
  String get modeAllAppsHint => 'كل التطبيقات تمر عبر VPN';

  @override
  String get modeSelectedApps => 'التطبيقات المحددة';

  @override
  String get modeSelectedAppsHint => 'التطبيقات المحددة فقط';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيقات عبر VPN',
      one: 'تطبيق واحد عبر VPN',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيقات تتصل مباشرة',
      one: 'تطبيق واحد يتصل مباشرة',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => 'كل حركة بيانات الهاتف تمر عبر VPN.';

  @override
  String fromRegionList(String region) {
    return 'مقترح: من قائمة $region';
  }

  @override
  String get modeProxy => 'بروكسي';

  @override
  String get connectionMode => 'وضع الاتصال';

  @override
  String get modeProxyHint =>
      'تمر عبره فقط التطبيقات المضبوطة على استخدام البروكسي.';

  @override
  String get modeSystemProxyHint => 'يمر Windows ومعظم التطبيقات عبر البروكسي.';

  @override
  String get modeSystemProxyHintOther =>
      'تمر المتصفحات ومعظم التطبيقات عبر البروكسي.';

  @override
  String get suggestedApps => 'التطبيقات المقترحة';

  @override
  String get showSystemApps => 'عرض تطبيقات النظام';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تحديد $count تطبيق مقترح',
      many: 'تم تحديد $count تطبيقًا مقترحًا',
      few: 'تم تحديد $count تطبيقات مقترحة',
      two: 'تم تحديد تطبيقين مقترحين',
      one: 'تم تحديد تطبيق مقترح واحد',
      zero: 'التطبيقات المقترحة محددة بالفعل',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'تلقائي';

  @override
  String get locationsSection => 'المواقع';

  @override
  String get dnsSummaryOk => 'DNS المشفّر يعمل';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر حل $count اسم',
      many: 'تعذّر حل $count اسمًا',
      few: 'تعذّر حل $count أسماء',
      two: 'تعذّر حل اسمين',
      one: 'تعذّر حل اسم واحد',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return 'عبر $server';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أعاد DNS شبكتك عنوان حجب لـ $count اسم، ولا يستخدمه هذا التطبيق.',
      many:
          'أعاد DNS شبكتك عنوان حجب لـ $count اسمًا، ولا يستخدمه هذا التطبيق.',
      few: 'أعاد DNS شبكتك عنوان حجب لـ $count أسماء، ولا يستخدمه هذا التطبيق.',
      two: 'أعاد DNS شبكتك عنوان حجب لاسمين، ولا يستخدمه هذا التطبيق.',
      one: 'أعاد DNS شبكتك عنوان حجب لاسم واحد، ولا يستخدمه هذا التطبيق.',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'الإجابة:';

  @override
  String get dnsNetworkAnswer => 'DNS الشبكة:';

  @override
  String get dnsFiltered => 'محجوب';

  @override
  String get rulesSyntaxTitle => 'قاعدة واحدة في كل سطر';

  @override
  String get ruleDomain => 'الموقع ونطاقاته الفرعية';

  @override
  String get ruleFull => 'هذا الاسم بالضبط';

  @override
  String get ruleKeyword => 'الأسماء التي تحتوي على الكلمة';

  @override
  String get ruleGeosite => 'مواقع فئة من ملفات geo';

  @override
  String get ruleGeoip => 'عناوين IP لبلد من ملفات geo';

  @override
  String get ruleIp => 'عنوان IP أو نطاق شبكة';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'البروكسي فقط';

  @override
  String get noNetwork =>
      'لا يوجد اتصال بالإنترنت. شغّل Wi-Fi أو بيانات الجوال.';

  @override
  String get blockAds => 'حظر الإعلانات';

  @override
  String systemProxyTakenBy(String address) {
    return 'غيّر برنامج آخر بروكسي النظام إلى $address، لذا لا تمر حركة المرور عبر VPN.';
  }

  @override
  String get systemProxyTakenOff =>
      'أوقف برنامج آخر بروكسي النظام، لذا لا تمر حركة المرور عبر VPN.';

  @override
  String get setSystemProxyAgain => 'اضبطه مرة أخرى';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return 'تمر كل حركة بيانات $os عبر VPN.';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => 'بانتظار الإذن لتثبيت خدمة TUN…';

  @override
  String get tunInstallCancelled =>
      'يحتاج وضع TUN إلى إذن المسؤول مرة واحدة. لم يُمنح الإذن، فلم يتغير الوضع.';

  @override
  String tunInstallFailed(String error) {
    return 'تعذّر تثبيت خدمة TUN: $error';
  }

  @override
  String get tunStarting => 'جارٍ تشغيل وضع TUN…';

  @override
  String get tunFailed => 'تعذّر تشغيل وضع TUN. جارٍ المحاولة مرة أخرى…';

  @override
  String get tunLost => 'توقف وضع TUN فجأة. جارٍ المحاولة مرة أخرى…';

  @override
  String get tunNotRunning => 'خدمة TUN لا تعمل. جارٍ المحاولة مرة أخرى…';

  @override
  String get tunMissing => 'خدمة TUN غير مثبّتة.';

  @override
  String get tunOutdated =>
      'خدمة TUN أقدم من هذا التطبيق. ثبّتها مرة أخرى لاستخدام وضع TUN.';

  @override
  String get tunAppOutdated =>
      'خدمة TUN أحدث من هذا التطبيق. حدّث التطبيق لاستخدام وضع TUN.';

  @override
  String get tunBusy => 'نسخة أخرى من Arman VPN تستخدم وضع TUN.';

  @override
  String get tunNoDriver =>
      'برنامج تشغيل TUN في النظام غير متوفر. أعد تشغيل الكمبيوتر وحاول مرة أخرى.';

  @override
  String get tunInstall => 'تثبيت';

  @override
  String get tunInstallAgain => 'إعادة التثبيت';

  @override
  String get trayTunMode => 'وضع TUN (جميع التطبيقات)';

  @override
  String get removeTunService => 'إزالة خدمة TUN';

  @override
  String get removeTunServiceHint =>
      'يزيل خدمة النظام التي يستخدمها وضع TUN. اختيار TUN مرة أخرى يثبّتها من جديد.';

  @override
  String get tunServiceRemoved => 'أُزيلت خدمة TUN.';

  @override
  String get tunInstallPrompt => 'يريد Arman VPN تثبيت الخدمة لوضع TUN.';

  @override
  String get tunRemovePrompt => 'يريد Arman VPN إزالة خدمة وضع TUN.';

  @override
  String tunRemoveFailed(String error) {
    return 'تعذّرت إزالة خدمة TUN: $error';
  }

  @override
  String get sectionTun => 'إعدادات TUN';

  @override
  String get tunPrograms => 'برامج تتجاوز VPN';

  @override
  String get tunProgramsHint =>
      'تتصل مباشرةً، لا عبر Mozilla. فقط للبرامج التي تعمل دون VPN.';

  @override
  String get tunProgramsEmpty => 'لا توجد برامج بعد.';

  @override
  String get addProgram => 'إضافة برنامج';

  @override
  String get programFiles => 'البرامج';

  @override
  String get tunProgramAll => 'كل الحركة مباشرة';

  @override
  String get tunProgramAllHint => 'يتصل البرنامج كله مباشرةً.';

  @override
  String get tunProgramUdp => 'UDP فقط مباشرة';

  @override
  String get tunProgramUdpHint =>
      'يتصل UDP الخاص به فقط مباشرةً؛ والباقي عبر VPN.';

  @override
  String get udpNoticeSetting => 'تنبيه عند حظر UDP';

  @override
  String udpNoticeBody(String program) {
    return 'حركة UDP للبرنامج $program لا تمر عبر VPN.';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'بروكسي المنبع $address على هذا الحاسوب، لكن لم يُعثر على برنامجه. أضفه إلى «برامج تتجاوز VPN» (الإعدادات، TUN)، وإلا عادت اتصالاته إلى VPN في حلقة.';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'بروكسي المنبع $address على هذا الحاسوب، وفي وضع TUN تعود اتصالاته إلى VPN في حلقة. استخدم وضع بروكسي النظام، أو بروكسي على جهاز آخر.';
  }

  @override
  String get dontShowAgain => 'عدم الإظهار مجددًا';

  @override
  String get addRunningProgram => 'من البرامج قيد التشغيل';

  @override
  String get addProgramFile => 'اختيار ملف…';

  @override
  String get addProgramName => 'كتابة اسم…';

  @override
  String get programNameHint =>
      'اسم ملف البرنامج، مثل steam.exe؛ والعلامة * تعني أي نص (steam* هي كل برامج Steam).';

  @override
  String get runningProgramsEmpty => 'لا توجد برامج أخرى قيد التشغيل.';

  @override
  String get tabLog => 'السجل';

  @override
  String get tabConnections => 'الاتصالات';

  @override
  String get connectionsEmpty => 'لا توجد اتصالات بعد.';

  @override
  String connectionsOpen(int count) {
    return 'مفتوح: $count';
  }

  @override
  String get connTime => 'الوقت';

  @override
  String get connRoute => 'القاعدة';

  @override
  String get connDestination => 'الوجهة';

  @override
  String get connInbound => 'الوارد';

  @override
  String get connProtocol => 'البروتوكول';

  @override
  String get connColumns => 'الأعمدة';

  @override
  String get connTraffic => 'حركة البيانات';

  @override
  String get connDuration => 'المدة';

  @override
  String get connRouteVpn => 'بروكسي';

  @override
  String get connRouteDirect => 'مباشر';

  @override
  String get connRouteBlocked => 'محظور';

  @override
  String get connRoutePort => 'منفذ مرفوض';

  @override
  String get connRouteFailed => 'فشل';

  @override
  String get testRelay => 'اختبار سلامة المرحّل';

  @override
  String get relayTestTitle => 'اختبار سلامة المرحّل';

  @override
  String get relayTestHint =>
      'يتم فحص المرحّل فقط، دون إرسال طلب إلى Mozilla أو معلومات الحساب.';

  @override
  String get relayTestPassed => 'المرحّل جاهز';

  @override
  String get relayTestFailed => 'تعذّر تأكيد سلامة المرحّل';

  @override
  String get relayTestCopy => 'نسخ التقرير';

  @override
  String get relayTestInterrupted => 'انتهى الاختبار قبل استلام نتيجة كاملة.';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'عندما تحجب شبكتك Mozilla، يمر الاتصال عبر WARP من Cloudflare.';

  @override
  String get warpUnavailable => 'WARP غير مضمّن في هذا الإصدار.';

  @override
  String get warpServer => 'خادم WARP';

  @override
  String get warpSitesSee => 'ما تراه المواقع';

  @override
  String get warpLog => 'سجل WARP';

  @override
  String get warpHelped => 'متصل عبر WARP';

  @override
  String get warpNetwork => 'شبكتك';

  @override
  String get warpTest => 'اختبار WARP';

  @override
  String get warpTesting => 'جارٍ الاختبار…';

  @override
  String get warpTestFailed => 'لم ينجح';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'مخرج WARP نفسه';

  @override
  String get warpLogCopy => 'نسخ السجل';

  @override
  String get warpLogClear => 'مسح السجل';

  @override
  String get warpPath => 'مسار الاتصال';

  @override
  String get warpOnlyWarnTitle => 'استخدام WARP فقط؟';

  @override
  String get warpOnlyWarn =>
      'لن يُستخدم Mozilla، وستمر كل الاتصالات عبر WARP. هل أنت متأكد؟';

  @override
  String get warpOnlyConfirm => 'تشغيل';

  @override
  String get warpAdvanced => 'إعدادات WARP';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'أدخل نطاقًا مثل chatgpt.com';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid => 'أدخل IP ومنفذًا مثل 162.159.198.1:443';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'أسماء مقترحة';

  @override
  String get warpSniInUse => 'قيد الاستخدام';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => 'رقم من 576 إلى 1500';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'مع HTTP/3 فقط';

  @override
  String get warpServices => 'تطبيقات عبر WARP';

  @override
  String get warpServicesHint =>
      'كل ما تختاره أو تضيفه هنا يمر عبر WARP بدلًا من Mozilla. وإذا لم يكن WARP متصلًا، يمر عبر Mozilla.';

  @override
  String get serviceTelegram => 'تيليجرام';

  @override
  String get serviceInstagram => 'إنستغرام';

  @override
  String get serviceWhatsapp => 'واتساب';

  @override
  String get serviceYoutube => 'يوتيوب';

  @override
  String get warpRules => 'مواقع أخرى';

  @override
  String get warpRulesHint => 'نطاقات أو عناوين IP، واحد في كل سطر';

  @override
  String get warpOtherPorts => 'منافذ لا يدعمها Mozilla';

  @override
  String get warpOtherPortsHint =>
      'حركة TCP وUDP على هذه المنافذ تمر عبر WARP.';

  @override
  String get failWarp => 'يبحث WARP عن طريق للاتصال. يرجى الانتظار.';

  @override
  String get upstreamProxyTest => 'اختبار';

  @override
  String get upstreamProxyWorks => 'البروكسي يعمل';

  @override
  String get upstreamProxyNoAnswer =>
      'لم يصل أي رد عبر هذا البروكسي. تحقق من العنوان والمنفذ وبيانات الدخول.';

  @override
  String get warpMode => 'وضع WARP';

  @override
  String get warpModeAuto => 'تلقائي';

  @override
  String get warpModeAutoHint =>
      'يتصل بـ Mozilla مباشرة أولا، وعبر WARP إذا فشل ذلك.';

  @override
  String get warpModeAlways => 'دائما عبر WARP';

  @override
  String get warpModeAlwaysHint => 'يمر الاتصال بـ Mozilla دائما عبر WARP.';

  @override
  String get warpModeOnly => 'WARP فقط';

  @override
  String get warpModeOnlyHint => 'يتم تجاوز Mozilla ويمر كل شيء عبر WARP.';

  @override
  String get warpModeOff => 'متوقف';

  @override
  String get warpModeOffHint => 'لا يُستخدم WARP.';

  @override
  String get failWarpGaveUp => 'تعذّر اتصال WARP. حاول مرة أخرى.';

  @override
  String get resetSettings => 'إعادة ضبط الإعدادات';

  @override
  String get resetSettingsText =>
      'هل أنت متأكد أنك تريد العودة إلى الإعدادات الافتراضية؟';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get resetSettingsDone => 'أُعيد ضبط الإعدادات';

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
