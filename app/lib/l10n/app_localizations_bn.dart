// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'NyxonFX';

  @override
  String get navOverview => 'সারসংক্ষেপ';

  @override
  String get navAccounts => 'অ্যাকাউন্ট';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get stateConnected => 'সংযুক্ত';

  @override
  String get stateConnecting => 'সংযোগ হচ্ছে…';

  @override
  String get stateWaiting => 'অপেক্ষা করছে';

  @override
  String get waitingForAccount =>
      'সংযোগ করতে অ্যাকাউন্ট পাতায় একটি Firefox Account যোগ করুন।';

  @override
  String get waitingForEnabledAccount =>
      'সব অ্যাকাউন্ট বন্ধ আছে। অ্যাকাউন্ট পাতা থেকে একটি চালু করুন।';

  @override
  String get stateError => 'ত্রুটি';

  @override
  String get stateUnknown => 'অজানা';

  @override
  String get restartProxy => 'প্রক্সি পুনরায় চালু করুন';

  @override
  String copied(String value) {
    return '$value কপি হয়েছে';
  }

  @override
  String get activeAccount => 'সক্রিয় অ্যাকাউন্ট';

  @override
  String get noActiveAccount => 'কোনো সক্রিয় অ্যাকাউন্ট নেই';

  @override
  String get quotaNotRead => 'ডেটার তথ্য এখনও আসেনি';

  @override
  String get unlimited => 'সীমাহীন';

  @override
  String usedOf(String used, String limit) {
    return '$limit-এর মধ্যে $used ব্যবহৃত';
  }

  @override
  String resets(String date) {
    return '$date তারিখে রিসেট হবে';
  }

  @override
  String switchAt(int percent) {
    return '$percent% হলে অ্যাকাউন্ট বদলাবে';
  }

  @override
  String get publicIp => 'পাবলিক IP';

  @override
  String get testConnection => 'সংযোগ পরীক্ষা করুন';

  @override
  String get testing => 'পরীক্ষা চলছে…';

  @override
  String get testFailed => 'ব্যর্থ';

  @override
  String milliseconds(int value) {
    return '$value ms';
  }

  @override
  String get justNow => 'এইমাত্র';

  @override
  String minutesAgo(int n) {
    return '$n মিনিট আগে';
  }

  @override
  String hoursAgo(int n) {
    return '$n ঘণ্টা আগে';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন আগে',
    );
    return '$_temp0';
  }

  @override
  String atTime(String time) {
    return '$time-এ';
  }

  @override
  String durationDays(int d, int h) {
    return '$d দিন $h ঘণ্টা';
  }

  @override
  String durationHours(int h, int m) {
    return '$h ঘ $m মি';
  }

  @override
  String durationMinutes(int m, int s) {
    return '$m মি $s সে';
  }

  @override
  String durationSeconds(int s) {
    return '$s সে';
  }

  @override
  String accountsGuide(String size) {
    return 'প্রতিটি Firefox Account-এ মাসে $size ডেটা থাকে। আপনি একাধিক অ্যাকাউন্ট যোগ করতে পারেন: একটির ডেটা শেষ হলে অ্যাপ নিজে থেকেই পরেরটিতে যায়।';
  }

  @override
  String get accountsGuideUnlimited =>
      'Firefox অ্যাকাউন্টে এখন আনলিমিটেড ডাটা আছে।';

  @override
  String accountsOrderNote(int percent) {
    return 'এই তালিকার ক্রমে: প্রতিটি অ্যাকাউন্ট $percent% পর্যন্ত, শেষটি ডেটা শেষ না হওয়া পর্যন্ত।';
  }

  @override
  String get addAccount => 'অ্যাকাউন্ট যোগ করুন';

  @override
  String lowQuotaNotice(String size) {
    return 'এই অ্যাকাউন্টের ডেটা প্রায় শেষ। আরেকটি অ্যাকাউন্ট যোগ করলে আরও $size পাবেন।';
  }

  @override
  String get noAccounts => 'এখনও কোনো অ্যাকাউন্ট নেই';

  @override
  String get noAccountsHint => 'সংযোগ করতে একটি Firefox Account যোগ করুন।';

  @override
  String get delayTestFailed =>
      'সার্ভারগুলোর বিলম্ব মাপা যায়নি। ইন্টারনেট পরীক্ষা করুন।';

  @override
  String get delayFromLastTest => 'আগের পরীক্ষা থেকে';

  @override
  String get createAccountTitle => 'Firefox Account নেই?';

  @override
  String get createAccountHint =>
      'accounts.firefox.com-এ বিনামূল্যে একটি তৈরি করুন, তারপর এখানে ফিরে “অ্যাকাউন্ট যোগ করুন” চাপুন।';

  @override
  String get moveUp => 'উপরে সরান';

  @override
  String get moveDown => 'নিচে সরান';

  @override
  String get statusActive => 'সক্রিয়';

  @override
  String get statusReady => 'প্রস্তুত';

  @override
  String get statusNeedsSignIn => 'সাইন-ইন দরকার';

  @override
  String get statusRefused => 'প্রত্যাখ্যাত';

  @override
  String get statusReserved => 'রিজার্ভ';

  @override
  String get statusUnavailable => 'উপলভ্য নয়';

  @override
  String statusUnavailableUntil(String date) {
    return '$date পর্যন্ত উপলভ্য নয়';
  }

  @override
  String get statusDisabled => 'বন্ধ';

  @override
  String get statusEnabled => 'চালু';

  @override
  String get useNow => 'এখন ব্যবহার করুন';

  @override
  String get signInAgain => 'আবার সাইন ইন করুন';

  @override
  String reasonQuotaThreshold(int percent) {
    return 'এই অ্যাকাউন্টের ডেটা $percent% ব্যবহৃত হয়েছে, তাই পরের অ্যাকাউন্টটি চালু হয়েছে।';
  }

  @override
  String get reasonQuotaExhausted =>
      'এই মাসের ডেটা শেষ; মাসিক রিসেটের পর আবার ব্যবহার হবে।';

  @override
  String get reasonSignInRequired =>
      'এই অ্যাকাউন্ট ব্যবহার করতে আবার সাইন ইন করুন।';

  @override
  String get reasonSignInConfirm =>
      'Mozilla সাইন-ইন নিশ্চিত করতে বলছে: «আবার সাইন ইন করুন» চাপুন (শুধু কোড লাগবে)।';

  @override
  String reasonSignInFailed(String detail) {
    return 'স্বয়ংক্রিয় সাইন-ইন ব্যর্থ হয়েছে ($detail)। আবার সাইন ইন করুন।';
  }

  @override
  String reasonSignInWait(String time) {
    return 'শেষ স্বয়ংক্রিয় সাইন-ইন কিছুক্ষণ পরেই কাজ করা বন্ধ করেছে; পরের চেষ্টা $time-এ।';
  }

  @override
  String reasonSignInRetry(String detail, String time) {
    return 'স্বয়ংক্রিয় সাইন-ইন শেষ হয়নি ($detail); $time-এ আবার চেষ্টা হবে।';
  }

  @override
  String get reasonNotEntitled =>
      'Mozilla এই অ্যাকাউন্টটি গ্রহণ করেনি। আবার এতে সাইন ইন করুন; আবারও প্রত্যাখ্যাত হলে Mozilla এই অ্যাকাউন্টকে VPN দেয় না (প্রায়ই অস্থায়ী ইমেইলের অ্যাকাউন্ট), তাই অন্য অ্যাকাউন্ট যোগ করুন।';

  @override
  String get more => 'আরও';

  @override
  String get refreshQuota => 'ডেটার হিসাব রিফ্রেশ করুন';

  @override
  String get remove => 'সরান';

  @override
  String get removeTitle => 'অ্যাকাউন্ট সরাবেন?';

  @override
  String removeBody(String name) {
    return '$name এবং এর সেভ করা সাইন-ইন এই ডিভাইস থেকে মুছে যাবে। পরে আবার যোগ করতে পারবেন।';
  }

  @override
  String get unlimitedQuota => 'সীমাহীন ডেটা';

  @override
  String get signInTitle => 'সাইন ইন';

  @override
  String get signInIntro => 'একটি Firefox Account দিয়ে সাইন ইন করুন।';

  @override
  String get email => 'ইমেইল';

  @override
  String get emailInvalid => 'অ্যাকাউন্টের ইমেইল লিখুন';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get passwordEmpty => 'পাসওয়ার্ড লিখুন';

  @override
  String get show => 'দেখান';

  @override
  String get hide => 'লুকান';

  @override
  String get signIn => 'সাইন ইন';

  @override
  String get continueLabel => 'চালিয়ে যান';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get close => 'বন্ধ';

  @override
  String get noBrowserTitle => 'এই ডিভাইসে কোনো ব্রাউজার নেই';

  @override
  String get noBrowserText => 'এই ঠিকানাটি আপনার ফোন বা কম্পিউটারে খুলুন:';

  @override
  String get cancel => 'বাতিল';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get signingIn => 'সাইন ইন হচ্ছে…';

  @override
  String get accountReady => 'অ্যাকাউন্ট প্রস্তুত';

  @override
  String get accountReadyHint => 'এটি অ্যাকাউন্ট তালিকার শেষে যোগ হয়েছে।';

  @override
  String get captchaLabel => 'ছবির অক্ষরগুলো';

  @override
  String get codeLabel => 'কোড';

  @override
  String get captchaBroken => 'CAPTCHA ছবিটি দেখানো যায়নি।';

  @override
  String stepEmailCode(String email) {
    return 'Mozilla $email-এ একটি কোড ইমেইল করেছে। এখানে লিখুন।';
  }

  @override
  String get stepTotp => 'আপনার অথেনটিকেটর অ্যাপের কোডটি লিখুন।';

  @override
  String stepUnblockCode(String email) {
    return 'Mozilla এই সাইন-ইনটিকে অস্বাভাবিক মনে করছে এবং $email-এ একটি আনব্লক কোড ইমেইল করেছে। এখানে লিখুন।';
  }

  @override
  String get stepCaptcha => 'ছবির অক্ষরগুলো টাইপ করুন।';

  @override
  String stepEmailLink(String email) {
    return 'Mozilla $email-এ যে নিশ্চিতকরণ লিংক পাঠিয়েছে সেটি খুলুন। বাকিটা নিজে থেকেই হয়ে যাবে।';
  }

  @override
  String get signInFailed => 'অ্যাকাউন্ট যোগ হয়নি।';

  @override
  String get signInCancelled => 'সাইন ইন বাতিল হয়েছে।';

  @override
  String get signInNoAccount => 'এই ইমেইলে কোনো Firefox Account নেই।';

  @override
  String get signInNoAccountHint =>
      'ইমেইলটি দেখুন, অথবা এই ইমেইল দিয়ে Mozilla-র সাইটে একটি বিনামূল্যের Firefox Account তৈরি করুন, ইনবক্স থেকে নিশ্চিত করুন, তারপর এখানে যোগ করুন।';

  @override
  String get createAccountButton => 'Firefox Account তৈরি করুন';

  @override
  String get signInWrongPassword => 'পাসওয়ার্ড ভুল।';

  @override
  String get signInNoPassword =>
      'এই অ্যাকাউন্টের কোনো পাসওয়ার্ড নেই: এটি Google বা Apple দিয়ে সাইন ইন করে তৈরি। একটি পাসওয়ার্ড সেট করুন, তারপর সেটি দিয়ে এখানে সাইন ইন করুন।';

  @override
  String get setPasswordButton => 'পাসওয়ার্ড সেট করুন';

  @override
  String get signInTooManyAttempts =>
      'অনেকবার চেষ্টা হয়েছে। কিছুক্ষণ অপেক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get signInUnblockRejected =>
      'আনব্লক কোড গৃহীত হয়নি। Mozilla-র সর্বশেষ ইমেইলের কোডটি ব্যবহার করুন।';

  @override
  String get signInWrongCode =>
      'কোড ভুল বা মেয়াদোত্তীর্ণ। Mozilla-র সর্বশেষ ইমেইলের কোডটি ব্যবহার করুন; নতুন কোড পাঠালে পুরোনোটি আর কাজ করে না।';

  @override
  String get signInWrongTotp =>
      'কোড ভুল। অথেনটিকেটর অ্যাপ এখন যে কোড দেখাচ্ছে সেটি লিখুন।';

  @override
  String get signInTooManyCodes =>
      'অনেকগুলো ভুল কোড। আবার শুরু থেকে সাইন ইন করুন।';

  @override
  String get signInTimedOut => 'সাইন ইনে অনেক সময় লেগেছে। আবার শুরু করুন।';

  @override
  String get signInNetwork =>
      'Mozilla-তে পৌঁছানো যায়নি। ইন্টারনেট দেখে আবার চেষ্টা করুন।';

  @override
  String get signInDns =>
      'DNS সাড়া দেয়নি। সেটিংসে সিস্টেম DNS চালু করুন, অথবা সেটিংস রিসেট করুন।';

  @override
  String get coreConnecting => 'কোরের সাথে সংযোগ হচ্ছে…';

  @override
  String get coreLost => 'কোরের সাথে সংযোগ বিচ্ছিন্ন। আবার চেষ্টা হচ্ছে…';

  @override
  String get cantReachCore => 'কোরে পৌঁছানো যাচ্ছে না';

  @override
  String get startingCore => 'কোর চালু হচ্ছে…';

  @override
  String get retry => 'আবার চেষ্টা';

  @override
  String errNoCore(String path) {
    return 'অ্যাপের পাশে কোর প্রোগ্রামটি পাওয়া যায়নি ($path)।';
  }

  @override
  String errCoreExited(String detail) {
    return 'কোর বন্ধ হয়ে গেছে: $detail';
  }

  @override
  String get errNotAnswering => 'কোর সাড়া দিচ্ছে না।';

  @override
  String get errRefused =>
      'কোর এই অ্যাপকে সংযোগ করতে দিচ্ছে না; সম্ভবত এটি অ্যাপের অন্য কোনো কপির কোর।';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsNoMatch => 'কিছু মেলেনি';

  @override
  String get sectionGeneral => 'সাধারণ';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSystem => 'সিস্টেম ডিফল্ট';

  @override
  String get theme => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'লাইট';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get closeBehavior => 'উইন্ডো বন্ধ করার সময়';

  @override
  String get closeAsk => 'প্রতিবার জিজ্ঞেস করুন';

  @override
  String get closeTray => 'সিস্টেম ট্রে-তে লুকান';

  @override
  String get closeQuit => 'অ্যাপ বন্ধ করুন';

  @override
  String get sectionConnection => 'সংযোগ';

  @override
  String get localProxy => 'লোকাল প্রক্সি';

  @override
  String get systemProxy => 'সিস্টেম প্রক্সি';

  @override
  String get sectionRouting => 'রাউটিং';

  @override
  String get routingDirect => 'দেশি সাইটে সরাসরি সংযোগ';

  @override
  String get routingDirectHint =>
      'নির্বাচিত দেশের সাইট ও IP VPN ছাড়া সরাসরি খোলে, তাই দ্রুত লোড হয় এবং ডেটা বাঁচে।';

  @override
  String get region => 'দেশ';

  @override
  String get regionIr => 'ইরান';

  @override
  String get regionCn => 'চীন';

  @override
  String get regionRu => 'রাশিয়া';

  @override
  String get regionAf => 'আফগানিস্তান';

  @override
  String get regionTr => 'তুরস্ক';

  @override
  String get regionId => 'ইন্দোনেশিয়া';

  @override
  String get regionBr => 'ব্রাজিল';

  @override
  String get regionNone => 'কোনোটি নয়';

  @override
  String get saved => 'সেভ হয়েছে';

  @override
  String get dataFolder => 'ডেটা ফোল্ডার';

  @override
  String get openFolder => 'ফোল্ডার খুলুন';

  @override
  String get unofficialNote =>
      'এটি অফিসিয়াল ক্লায়েন্ট নয়। Mozilla-র সাথে এর কোনো সম্পর্ক নেই।';

  @override
  String get closeTitle => 'উইন্ডো বন্ধ করবেন?';

  @override
  String get closeBody =>
      'ট্রে-তে থাকলে VPN চালু থাকে। অ্যাপ বন্ধ করলে VPN-ও বন্ধ হয়ে যাবে।';

  @override
  String get rememberChoice => 'আমার পছন্দ মনে রাখুন';

  @override
  String get minimizeToTray => 'ট্রে-তে লুকান';

  @override
  String get quit => 'বেরিয়ে যান';

  @override
  String get trayOpen => 'খুলুন';

  @override
  String get trayQuit => 'বেরিয়ে যান';

  @override
  String get trayProxyOnly => 'শুধু প্রক্সি সার্ভিস';

  @override
  String get traySetSystemProxy => 'সিস্টেম প্রক্সি সেট করুন';

  @override
  String errPortInUse(String port) {
    return 'পোর্ট $port অন্য একটি প্রোগ্রাম ব্যবহার করছে, তাই অ্যাপটি তার কোরে পৌঁছাতে পারছে না।';
  }

  @override
  String proxyPortInUse(String port) {
    return 'পোর্ট $port অন্য একটি প্রোগ্রাম ব্যবহার করছে, তাই প্রক্সি চালু হতে পারছে না।';
  }

  @override
  String get changePort => 'পোর্ট বদলান';

  @override
  String get portDialogTitle => 'একটি পোর্ট বেছে নিন';

  @override
  String portDialogBody(String port) {
    return 'পোর্ট $port ব্যস্ত। নিচে একটি খালি পোর্ট দেওয়া হয়েছে; চাইলে অন্য একটি লিখতে পারেন।';
  }

  @override
  String get portChangeBody =>
      'অ্যাপগুলো এই পোর্টে সংযোগ করে। 1024 থেকে 65535-এর মধ্যে একটি বেছে নিন।';

  @override
  String get portLabel => 'পোর্ট';

  @override
  String get portInvalid => '1024 থেকে 65535-এর মধ্যে একটি পোর্ট লিখুন';

  @override
  String get portBusy => 'এই পোর্টটিও ব্যস্ত';

  @override
  String get portInUse => 'অন্য একটি প্রোগ্রাম এই পোর্ট ব্যবহার করছে';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get proxyPort => 'প্রক্সি পোর্ট';

  @override
  String get appPort => 'অ্যাপ পোর্ট';

  @override
  String get welcomeTitle => 'স্বাগতম';

  @override
  String get welcomeBody =>
      'আপনার ভাষা ও দেশ বেছে নিন। আপনার দেশের সাইটগুলো VPN ছাড়া সরাসরি খুলবে, তাই দ্রুত লোড হবে এবং ডেটা বাঁচবে।';

  @override
  String get start => 'শুরু';

  @override
  String routingSuggestTitle(String country) {
    return '$country-এর সাইট সরাসরি খুলবেন?';
  }

  @override
  String routingSuggestBody(String country) {
    return '$country-এর সাইট ও IP VPN ছাড়া সরাসরি খুলবে। পরে রাউটিং থেকে এটি বদলাতে পারবেন।';
  }

  @override
  String get yes => 'হ্যাঁ';

  @override
  String get notNow => 'এখন নয়';

  @override
  String get navServers => 'সার্ভার';

  @override
  String get navLogs => 'লগ';

  @override
  String get realDelay => 'আসল ডিলে';

  @override
  String noticePort(String port) {
    return 'Mozilla-র প্রক্সি পোর্ট $port-এ সংযোগ করে না। শুধু 80, 443, 8080 ও 8443 পোর্ট VPN দিয়ে যায়।';
  }

  @override
  String get noticeCommand => 'এই ধরনের সংযোগ VPN-এ সমর্থিত নয়।';

  @override
  String noticeTimes(int count, String time) {
    return '$count বার, শেষবার $time';
  }

  @override
  String get dismiss => 'বাদ দিন';

  @override
  String get modeRecommended => 'প্রস্তাবিত';

  @override
  String get modeFastest => 'দ্রুততম';

  @override
  String get modeRecommendedHint => 'Mozilla আপনার জন্য লোকেশন বেছে নেয়।';

  @override
  String get modeFastestHint =>
      'প্রতিবার সংযোগের সময় সবচেয়ে কম ডিলের লোকেশন।';

  @override
  String get testDelay => 'আসল ডিলে পরীক্ষা করুন';

  @override
  String get testingDelay => 'পরীক্ষা চলছে… এতে এক মিনিট লাগতে পারে';

  @override
  String get search => 'খুঁজুন';

  @override
  String get noAnswer => 'সাড়া নেই';

  @override
  String get noLocationAnswered =>
      'কোনো সার্ভার সাড়া দেয়নি; এই ইন্টারনেটে সার্ভারগুলো ব্লক করা। সেটিংসে WARP চালু করুন, যাতে অ্যাপ এর মাধ্যমে পরীক্ষা করতে পারে।';

  @override
  String get noLocationAnsweredWarp =>
      'কোনো সার্ভার সাড়া দেয়নি, এমনকি WARP দিয়েও না। অন্য একটি ইন্টারনেট চেষ্টা করুন।';

  @override
  String get noLocationAnsweredPlain =>
      'কোনো সার্ভার সাড়া দেয়নি। অন্য একটি ইন্টারনেট চেষ্টা করুন।';

  @override
  String get noLocationAnsweredWarpLater =>
      'কোনো সার্ভার সাড়া দেয়নি। WARP এখনো পথ খুঁজছে; একটু পরে আবার পরীক্ষা করুন।';

  @override
  String get dataUsage => 'ডেটা ব্যবহার';

  @override
  String get usageToday => 'আজ';

  @override
  String get usageYesterday => 'গতকাল';

  @override
  String get usageNone => 'এখনও কিছু ব্যবহার হয়নি।';

  @override
  String get usageDown => 'ডাউনলোড';

  @override
  String get usageUp => 'আপলোড';

  @override
  String get usageVpn => 'VPN ট্রাফিক';

  @override
  String get usageDirect => 'সরাসরি ট্রাফিক';

  @override
  String get usageReset => 'ডেটা ব্যবহার রিসেট করুন';

  @override
  String get usageResetTitle => 'ডেটা ব্যবহার রিসেট করুন';

  @override
  String get usageResetBody =>
      'সব দিনের ব্যবহারের হিসাব মুছে যাবে এবং তা ফিরিয়ে আনা যাবে না।';

  @override
  String get usageResetConfirm => 'রিসেট';

  @override
  String get usageTotal => 'মোট';

  @override
  String get usageAll => 'সব';

  @override
  String get usageWeek => 'শেষ ৭ দিন';

  @override
  String get usageMonth => 'শেষ ৩০ দিন';

  @override
  String usagePage(int page, int pages) {
    return 'পৃষ্ঠা $page / $pages';
  }

  @override
  String get usageNewer => 'নতুন দিনগুলো';

  @override
  String get usageOlder => 'পুরোনো দিনগুলো';

  @override
  String delayProgress(int done, int total) {
    return '$totalটির মধ্যে $doneটি পরীক্ষা হয়েছে';
  }

  @override
  String get stopDelayTest => 'থামান';

  @override
  String testedAgo(String ago) {
    return '$ago পরীক্ষা করা হয়েছে';
  }

  @override
  String delaySummary(int answered, int total) {
    return '$totalটির মধ্যে $answeredটি সাড়া দিয়েছে';
  }

  @override
  String get noServers =>
      'এখনও কোনো সার্ভার নেই। কোর Mozilla-র সাথে সংযুক্ত হলে এখানে দেখা যাবে।';

  @override
  String get levelAll => 'সব';

  @override
  String get filter => 'ফিল্টার';

  @override
  String get follow => 'স্বয়ংক্রিয় স্ক্রল';

  @override
  String get clear => 'মুছুন';

  @override
  String get copyAll => 'কপি';

  @override
  String get logsCopied => 'লগ কপি হয়েছে';

  @override
  String get noLogs => 'এখনও কোনো লগ নেই।';

  @override
  String get sectionAccounts => 'স্বয়ংক্রিয় অ্যাকাউন্ট বদল';

  @override
  String get switchThreshold => 'অ্যাকাউন্ট বদলের সীমা';

  @override
  String get switchThresholdHint =>
      'ডেটার এই অংশ খরচ হলে পরের অ্যাকাউন্টে চলে যায়।';

  @override
  String get signInMethod => 'সাইন-ইন পদ্ধতি';

  @override
  String get signInMethodBrowser => 'ব্রাউজার দিয়ে সাইন ইন';

  @override
  String get signInMethodApi => 'সরাসরি সাইন ইন';

  @override
  String get browserSignInBroken => 'সাইন-ইন পৃষ্ঠা খোলা যায়নি।';

  @override
  String get browserSignInBlocked =>
      'Mozilla অ্যাকাউন্ট যোগ করার শেষ ধাপটি সম্পন্ন করেনি (HTTP 406)।';

  @override
  String get browserSignInFallback => 'ইমেল ও পাসওয়ার্ড দিয়ে সাইন ইন';

  @override
  String get backupExport => 'ব্যাকআপ সংরক্ষণ করুন';

  @override
  String get backupImport => 'ব্যাকআপ ইমপোর্ট করুন';

  @override
  String backupSaved(String name) {
    return 'সংরক্ষিত: $name';
  }

  @override
  String get backupImportTitle => 'এই অ্যাকাউন্টগুলো যোগ করবেন?';

  @override
  String get backupAccountExists => 'আগে থেকেই আছে; ফাইল থেকে সাইন ইন হবে';

  @override
  String get backupImportAction => 'যোগ করুন';

  @override
  String backupImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাকাউন্ট যোগ হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get sectionDns => 'DNS';

  @override
  String get dnsPreset => 'DNS সার্ভার';

  @override
  String get dnsSystem => 'সিস্টেম';

  @override
  String get dnsAuto => 'স্বয়ংক্রিয় (Cloudflare, Google, Quad9)';

  @override
  String get dnsCustom => 'কাস্টম';

  @override
  String get dnsCustomHint =>
      'প্রতি লাইনে একটি: https://…/dns-query, tls://…, অথবা একটি IP ঠিকানা।';

  @override
  String get dnsFallback => 'প্রয়োজনে সিস্টেম DNS ব্যবহার করুন';

  @override
  String get testDns => 'DNS পরীক্ষা করুন';

  @override
  String get transport => 'প্রোটোকল';

  @override
  String get transportH3 => 'HTTP/3 (QUIC)';

  @override
  String get ipVersion => 'IP সংস্করণ';

  @override
  String get ipVersionAuto => 'স্বয়ংক্রিয় (প্রথমে IPv4, পরে IPv6)';

  @override
  String get ipVersionDual => 'দুটোই একসাথে (dual-stack)';

  @override
  String get ipVersionV6First => 'প্রথমে IPv6, পরে IPv4';

  @override
  String get ipVersionV4 => 'শুধু IPv4';

  @override
  String get ipVersionV6 => 'শুধু IPv6';

  @override
  String get tunMtu => 'MTU';

  @override
  String get tunMtuHint =>
      'VPN ইন্টারফেসের প্যাকেটের আকার, 1280 থেকে 9000। খালি: স্বয়ংক্রিয়।';

  @override
  String get tunMtuInvalid => '1280 থেকে 9000-এর মধ্যে একটি সংখ্যা, বা খালি';

  @override
  String get transportH2 => 'HTTP/2 (TCP)';

  @override
  String get transportH1 => 'HTTP/1.1 (TLS)';

  @override
  String get directRules => 'সরাসরি';

  @override
  String get directRulesHint =>
      'এই তালিকার সাইট ও ঠিকানা VPN ছাড়া, সরাসরি আপনার নিজের ইন্টারনেটে খোলে।';

  @override
  String get restoreRegionRules => 'দেশের নিয়ম ফিরিয়ে আনুন';

  @override
  String get blockRules => 'ব্লক';

  @override
  String get blockRulesHint =>
      'এই তালিকার সাইট ও ঠিকানা ব্লক করা হয়: যেমন বিজ্ঞাপন, বা যে সাইট কখনো খুলতে চান না।';

  @override
  String get proxyRules => 'সবসময় প্রক্সি দিয়ে';

  @override
  String get proxyRulesHint =>
      'এই তালিকার সাইট ও ঠিকানা সবসময় প্রক্সি দিয়ে যায়, সরাসরি বা ব্লক তালিকায় থাকলেও।';

  @override
  String get rulesTitle => 'নিয়ম';

  @override
  String get ruleSyntaxTitle => 'নিয়ম কীভাবে লিখবেন';

  @override
  String get resolveDomains => 'ডোমেইনেও IP নিয়ম প্রয়োগ করুন';

  @override
  String get routingLists => 'Geo ফাইল';

  @override
  String routingMissingTags(String rules) {
    return 'তালিকায় এমন ট্যাগ নেই বলে বাদ দেওয়া হয়েছে: $rules। অন্য তালিকার উৎসে থাকতে পারে।';
  }

  @override
  String get listSourceNoIranTitle => 'ইরানের জন্য এই তালিকা অসম্পূর্ণ';

  @override
  String listSourceNoIran(String source, String better) {
    return '$source-এ ইরানের সাইটের তালিকা নেই, তাই সেগুলো VPN দিয়ে যায়। ইরানের জন্য $better ভালো।';
  }

  @override
  String get listSourceNoIranConfirm => 'তবুও ব্যবহার করুন';

  @override
  String get listSource => 'তালিকার উৎস';

  @override
  String get listSourceCustom => 'কাস্টম';

  @override
  String listsUpdatedAgo(String ago) {
    return 'আপডেট হয়েছে $ago';
  }

  @override
  String get updateLists => 'Geo ফাইল আপডেট করুন';

  @override
  String get listsUpdated => 'Geo ফাইলগুলো আপডেট হয়েছে।';

  @override
  String get testDestination => 'সাইটের রুট যাচাই';

  @override
  String get destinationHint => 'সাইটের নাম, ঠিকানা বা URL';

  @override
  String get check => 'যাচাই';

  @override
  String get routeDirect => 'সরাসরি যায়';

  @override
  String get routeProxy => 'VPN দিয়ে যায়';

  @override
  String get routeBlock => 'ব্লক করা';

  @override
  String ruleMatched(String rule) {
    return 'নিয়ম: $rule';
  }

  @override
  String get portRefusedNote => 'Mozilla-র প্রক্সি এই পোর্টে সংযোগ করে না।';

  @override
  String get sectionAdvanced => 'উন্নত';

  @override
  String get tlsFragment => 'TLS ফ্র্যাগমেন্টেশন';

  @override
  String get tlsFragmentAuto => 'স্বয়ংক্রিয়';

  @override
  String get tlsFragmentAutoHint =>
      'স্বাভাবিক সংযোগ ব্যর্থ হলে অন্য পদ্ধতি চেষ্টা করে।';

  @override
  String get tlsFragmentOff => 'বন্ধ';

  @override
  String get tlsFragmentFirstByte => 'প্রথম বাইট';

  @override
  String get tlsFragmentSni => 'সার্ভারের নাম (SNI)';

  @override
  String get tlsFragmentFirstByteHint => 'প্রথম বাইটে TLS হেডার ভাগ করে (0x16)';

  @override
  String get tlsFragmentSniHint =>
      'সার্ভারের নাম (SNI) কয়েকটি TCP প্যাকেটে ভাগ করে';

  @override
  String get tlsFragmentRecord => 'TLS রেকর্ড';

  @override
  String get tlsFragmentRecordHint =>
      'সার্ভারের নাম (SNI) দুটি TLS রেকর্ডে ভাগ করে';

  @override
  String get tlsFragmentOffHint => 'সাধারণ TLS সংযোগ';

  @override
  String get sectionBypass => 'Mozilla অবরুদ্ধ থাকলে';

  @override
  String get sharedRelay => 'শেয়ার করা রিলে';

  @override
  String get sharedRelayHint =>
      'Mozilla আপনার অঞ্চল ব্লক করলে অ্যাপের শেয়ার করা রিলে ব্যবহার করুন। চালু থাকা ব্যক্তিগত রিলে অগ্রাধিকার পায়।';

  @override
  String get personalRelay => 'ব্যক্তিগত রিলে';

  @override
  String get apiRelay => 'রিলে সার্ভার';

  @override
  String get apiRelayUse => 'রিলে সার্ভার ব্যবহার করুন';

  @override
  String get apiRelayHint =>
      'আপনার নিজের Cloudflare Worker, অথবা আপনার হোস্টে relay.php।\nশুধু Mozilla সরাসরি উত্তর না দিলে ব্যবহৃত হয়: সাইন-ইন, অ্যাকাউন্ট ও সার্ভার তালিকা এর মধ্য দিয়ে যায়, VPN ট্রাফিক নয়।';

  @override
  String get upstreamProxy => 'আপস্ট্রিম প্রক্সি';

  @override
  String get upstreamProxyOn => 'আপস্ট্রিম প্রক্সি চালু আছে';

  @override
  String get upstreamProxyAddress => 'প্রক্সির ঠিকানা';

  @override
  String get upstreamProxyPort => 'পোর্ট';

  @override
  String get upstreamProxyHint =>
      'Mozilla-র সংযোগ এই প্রক্সির মধ্য দিয়ে যায়; যেসব নেটওয়ার্ক Mozilla অবরুদ্ধ বা ধীর করে তাদের জন্য।\nপ্রক্সি এই ডিভাইসে চললে সেটিকে VPN-এর বাইরে রাখুন।';

  @override
  String get upstreamProxyInvalid => 'প্রক্সির ঠিকানা লিখুন, যেমন 127.0.0.1।';

  @override
  String get upstreamProxyInvalidPort =>
      '1 থেকে 65535-এর মধ্যে একটি পোর্ট লিখুন।';

  @override
  String get upstreamProxyOwn => 'এটি এই অ্যাপেরই প্রক্সি। অন্য একটি লিখুন।';

  @override
  String get apiRelayInvalid => 'একটি https:// ঠিকানা হতে হবে।';

  @override
  String get listenAddress => 'প্রক্সি অ্যাক্সেস';

  @override
  String get listenLocal => '127.0.0.1 · শুধু এই ডিভাইস';

  @override
  String get listenAll => '0.0.0.0 · সব নেটওয়ার্ক (LAN)';

  @override
  String get proxyUsername => 'প্রক্সি ইউজারনেম';

  @override
  String get proxyPassword => 'প্রক্সি পাসওয়ার্ড';

  @override
  String get proxyLoginHint =>
      'প্রক্সি ব্যবহার করতে অ্যাপগুলোকে এই ইউজারনেম ও পাসওয়ার্ড দিতে হবে। পাসওয়ার্ড ছাড়া চালাতে দুটোই খালি রাখুন।';

  @override
  String get loginBothOrNone => 'দুটোই পূরণ করুন, অথবা দুটোই খালি রাখুন।';

  @override
  String get proxyLogin => 'প্রক্সি ইউজারনেম ও পাসওয়ার্ড';

  @override
  String get idleSleep => 'কতক্ষণ নিষ্ক্রিয় থাকলে স্লিপ';

  @override
  String get sleepNever => 'কখনো না';

  @override
  String sleepMinutes(int count) {
    return '$count মিনিট';
  }

  @override
  String get sleepHour => '1 ঘণ্টা';

  @override
  String get showPublicIp => 'পাবলিক IP দেখান';

  @override
  String get speedInNotification => 'বিজ্ঞপ্তিতে গতি দেখান';

  @override
  String get showAppModeSwitch => 'দ্রুত VPN মোড পরিবর্তন';

  @override
  String get liveTraffic => 'বর্তমান গতি';

  @override
  String get totalTraffic => 'মোট ট্রাফিক';

  @override
  String get verboseLogs => 'বিস্তারিত লগ';

  @override
  String get webDashboard => 'ওয়েব ড্যাশবোর্ড';

  @override
  String get webDashboardOpen => 'খুলুন';

  @override
  String get webDashboardHint => 'উন্নত সেটিংস ও আরও টুল';

  @override
  String numberInvalid(int min, int max) {
    return '$min থেকে $max-এর মধ্যে একটি সংখ্যা লিখুন';
  }

  @override
  String get notifySwitchedTitle => 'অ্যাকাউন্ট বদলানো হয়েছে';

  @override
  String notifySwitchedBody(String name) {
    return 'এখন $name ব্যবহার হচ্ছে।';
  }

  @override
  String get notifySignInTitle => 'সাইন-ইন দরকার';

  @override
  String get notifySignInBody =>
      'একটি অ্যাকাউন্টে আবার সাইন ইন করা দরকার। অ্যাকাউন্ট পাতায় যান।';

  @override
  String get navAbout => 'সম্পর্কে';

  @override
  String get appVersionLabel => 'অ্যাপ সংস্করণ';

  @override
  String get coreVersionLabel => 'কোর সংস্করণ';

  @override
  String get checkUpdates => 'আপডেট আছে কিনা দেখুন';

  @override
  String get checkingUpdates => 'যাচাই হচ্ছে…';

  @override
  String get upToDate => 'আপনার কাছে সর্বশেষ সংস্করণ আছে।';

  @override
  String updateAvailable(String version) {
    return 'সংস্করণ $version পাওয়া যাচ্ছে।';
  }

  @override
  String updateRequired(String version) {
    return 'অনুগ্রহ করে $version সংস্করণে আপডেট করুন। এই আপডেটটি প্রয়োজন।';
  }

  @override
  String get download => 'ডাউনলোড';

  @override
  String updateCheckFailed(String error) {
    return 'আপডেট যাচাই করা যায়নি: $error';
  }

  @override
  String get updateCheckNoNetwork =>
      'GitHub-এ পৌঁছানো যায়নি। ইন্টারনেট সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get updateNow => 'আপডেট করুন';

  @override
  String updateDownloading(String version) {
    return 'সংস্করণ $version ডাউনলোড হচ্ছে…';
  }

  @override
  String updateReady(String version) {
    return 'সংস্করণ $version ইনস্টলের জন্য প্রস্তুত।';
  }

  @override
  String updateInstalling(String version) {
    return 'সংস্করণ $version ইনস্টল হচ্ছে। অ্যাপটি বন্ধ হয়ে আবার খুলবে।';
  }

  @override
  String updateFailed(String version) {
    return 'সংস্করণ $version-এ আপডেট করা গেল না।';
  }

  @override
  String updateDone(String version) {
    return 'সংস্করণ $version-এ আপডেট হয়েছে।';
  }

  @override
  String updateRolledBack(String version) {
    return 'সংস্করণ $version-এ আপডেট শেষ হয়নি, তাই অ্যাপটি আগের সংস্করণে ফিরে গেছে।';
  }

  @override
  String updateDenied(String version) {
    return 'সিস্টেম অ্যাপটিকে তার ফাইল বদলাতে দেয়নি, তাই সংস্করণ $version ইনস্টল হয়নি। এটি ডাউনলোড করে নিজে ইনস্টল করুন।';
  }

  @override
  String updateDeniedMac(String version) {
    return 'macOS অ্যাপটিকে নিজে থেকে সংস্করণ $version-এ আপডেট হতে দেয়নি। System Settings › Privacy & Security › App Management-এ Arman VPN-কে অনুমতি দিন, অথবা নতুন সংস্করণ ডাউনলোড করুন।';
  }

  @override
  String get repoNotSet => 'GitHub রিপোজিটরি এখনও সেট করা হয়নি।';

  @override
  String get sourceCode => 'সোর্স কোড';

  @override
  String get tapToConnect => 'সংযোগ করতে ক্লিক করুন';

  @override
  String get tapToDisconnect => 'সংযোগ বিচ্ছিন্ন করতে ক্লিক করুন';

  @override
  String get startOnBoot => 'সিস্টেম চালু হলে শুরু করুন';

  @override
  String get connectOnStartup => 'চালু হলে স্বয়ংক্রিয়ভাবে সংযোগ করুন';

  @override
  String get autostartShowsWindow => 'অ্যাপের উইন্ডো দেখান';

  @override
  String get proxyServiceActive => 'প্রক্সি সার্ভিস চালু আছে';

  @override
  String get navHome => 'হোম';

  @override
  String get groupApp => 'অ্যাপ';

  @override
  String get groupNetwork => 'নেটওয়ার্ক';

  @override
  String get stateOff => 'সংযোগ বিচ্ছিন্ন';

  @override
  String get tapToConnectPhone => 'সংযোগ করতে ট্যাপ করুন';

  @override
  String get tapToDisconnectPhone => 'সংযোগ বিচ্ছিন্ন করতে ট্যাপ করুন';

  @override
  String get tapToConnectTv => 'সংযোগ করতে OK চাপুন';

  @override
  String get tapToDisconnectTv => 'সংযোগ বিচ্ছিন্ন করতে OK চাপুন';

  @override
  String lanAddress(String address) {
    return 'LAN $address';
  }

  @override
  String get recommendedLocation => 'প্রস্তাবিত লোকেশন';

  @override
  String dataLeftOf(String limit) {
    return '$limit-এর মধ্যে';
  }

  @override
  String get homeLocation => 'লোকেশন';

  @override
  String get connectedTo => 'সংযুক্ত:';

  @override
  String get vpnNotAllowed =>
      'VPN-এর জন্য আপনার অনুমতি দরকার। বোতামটি আবার ট্যাপ করে অনুমতি দিন।';

  @override
  String get dataUsedTitle => 'ব্যবহৃত ডেটা';

  @override
  String get monthlyData => 'ডেটা';

  @override
  String get bypassApps => 'অ্যাপভিত্তিক প্রক্সি';

  @override
  String get appClipboardImport => 'ক্লিপবোর্ড থেকে আমদানি';

  @override
  String get appClipboardExport => 'ক্লিপবোর্ডে রপ্তানি';

  @override
  String get appClipboardUnavailable => 'ক্লিপবোর্ডে অ্যাক্সেস করা যায়নি।';

  @override
  String get appClipboardNoMatches =>
      'ক্লিপবোর্ডের প্যাকেজ নামের সঙ্গে ইনস্টল করা কোনো অ্যাপ মেলেনি।';

  @override
  String get appClipboardMerge => 'একত্র করুন';

  @override
  String get appClipboardReplace => 'প্রতিস্থাপন করুন';

  @override
  String appClipboardImportPrompt(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ইনস্টল করা $countটি অ্যাপ মিলেছে। সেগুলো বর্তমান নির্বাচনে যোগ করবেন, নাকি নির্বাচন প্রতিস্থাপন করবেন?',
    );
    return '$_temp0';
  }

  @override
  String appClipboardImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাপ আমদানি করা হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String appClipboardExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্যাকেজ নাম কপি করা হয়েছে।',
    );
    return '$_temp0';
  }

  @override
  String get connectRetrying => 'সংযোগ করা যায়নি। ইন্টারনেট পরীক্ষা করুন।';

  @override
  String get failUnreachable =>
      'Mozilla-র সার্ভারে পৌঁছানো যায়নি। অন্য ইন্টারনেট সংযোগ ব্যবহার করে দেখুন।';

  @override
  String get failUpstreamProxy =>
      'আপস্ট্রিম প্রক্সির মাধ্যমে Mozilla-য় পৌঁছানো যায়নি। প্রক্সিটি চালু আছে কি না দেখুন।';

  @override
  String get failInsideVpn =>
      'এই ইন্টারনেট আগে থেকেই একটি VPN দিয়ে যায়। সেটি বন্ধ করুন।';

  @override
  String get failRefused =>
      'Mozilla-র সার্ভার সংযোগ প্রত্যাখ্যান করেছে। কয়েক মিনিট পরে আবার চেষ্টা করুন।';

  @override
  String get failLocationRefused =>
      'এই দেশটি আপনার অ্যাকাউন্টের জন্য খোলা নয়। অন্য দেশ বেছে নিন।';

  @override
  String get useRecommendedLocation => 'প্রস্তাবিত লোকেশন ব্যবহার করুন';

  @override
  String exitMismatch(String exit, String chosen) {
    return 'আপনি $chosen বেছে নিয়েছেন, কিন্তু আপনার IP-র দেশ: $exit।';
  }

  @override
  String get failSignIn =>
      'এই অ্যাকাউন্টের সাইন-ইনের মেয়াদ শেষ। অ্যাকাউন্ট পাতা থেকে আবার সাইন ইন করুন।';

  @override
  String get failQuota => 'এই মাসের ডেটা শেষ। আরেকটি অ্যাকাউন্ট যোগ করুন।';

  @override
  String get failNotEntitled =>
      'Mozilla এই অ্যাকাউন্টকে VPN ব্যবহার করতে দেয় না। আরেকটি অ্যাকাউন্ট যোগ করুন।';

  @override
  String get failRegion => 'আপনার দেশে Mozilla তার পরিষেবা দেয় না।';

  @override
  String get failServer =>
      'Mozilla-র পরিষেবায় সাময়িক সমস্যা হয়েছে। অ্যাপ নিজেই আবার চেষ্টা করবে।';

  @override
  String get failNoAccount =>
      'কোনো অ্যাকাউন্ট প্রস্তুত নেই। অ্যাকাউন্ট পাতা খুলুন।';

  @override
  String get failTestSite =>
      'সার্ভারে সংযুক্ত হয়েছে, কিন্তু সাইট খুলছে না। অন্য দেশ চেষ্টা করুন।';

  @override
  String get failOther => 'সংযোগ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get failNoInternet =>
      'ইন্টারনেট নেই। Wi-Fi বা মোবাইল ডেটা পরীক্ষা করুন।';

  @override
  String get waitingForNetwork => 'ইন্টারনেট সংযোগের অপেক্ষায়…';

  @override
  String proxyStartFailed(String port) {
    return 'পোর্ট $port-এ প্রক্সি চালু হয়নি। অন্য একটি পোর্ট বেছে নিন।';
  }

  @override
  String get connectionSettings => 'সংযোগ সেটিংস';

  @override
  String get appModeExclude => 'নির্বাচিত অ্যাপ VPN ছাড়া';

  @override
  String get appModeInclude => 'শুধু নির্বাচিত অ্যাপ VPN-এ';

  @override
  String get appModeExcludeHint =>
      'নির্বাচিত অ্যাপগুলো VPN ছাড়া সরাসরি সংযোগ করে: যেমন বিদেশি ঠিকানা প্রত্যাখ্যান করে এমন ব্যাংকিং অ্যাপ।';

  @override
  String get appModeIncludeHint =>
      'শুধু নির্বাচিত অ্যাপগুলো VPN দিয়ে যায়; বাকিগুলো সরাসরি সংযোগ করে।';

  @override
  String get modeAllApps => 'সব অ্যাপ';

  @override
  String get modeAllAppsHint => 'সব অ্যাপ VPN দিয়ে যায়';

  @override
  String get modeSelectedApps => 'নির্বােবিত অ্যাপ';

  @override
  String get modeSelectedAppsHint => 'শুধু নির্বােবিত অ্যাপ';

  @override
  String selectedAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'VPN দিয়ে $countটি অ্যাপ',
    );
    return '$_temp0';
  }

  @override
  String bypassAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সরাসরি $countটি অ্যাপ',
    );
    return '$_temp0';
  }

  @override
  String get allTrafficThroughVpn => 'ফোনের সব ট্রাফিক VPN দিয়ে যায়।';

  @override
  String fromRegionList(String region) {
    return 'প্রস্তাবিত: $region-এর তালিকায় আছে';
  }

  @override
  String get modeProxy => 'প্রক্সি';

  @override
  String get connectionMode => 'সংযোগ মোড';

  @override
  String get modeProxyHint =>
      'শুধু যেসব অ্যাপে প্রক্সি সেট করা আছে সেগুলোই এর মধ্য দিয়ে যায়।';

  @override
  String get modeSystemProxyHint =>
      'Windows ও বেশিরভাগ অ্যাপ প্রক্সি দিয়ে যায়।';

  @override
  String get modeSystemProxyHintOther =>
      'ব্রাউজার ও বেশিরভাগ অ্যাপ প্রক্সি দিয়ে যায়।';

  @override
  String get suggestedApps => 'প্রস্তাবিত অ্যাপ';

  @override
  String get showSystemApps => 'সিস্টেম অ্যাপ দেখান';

  @override
  String suggestedAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রস্তাবিত অ্যাপ নির্বাচিত',
      one: '1টি প্রস্তাবিত অ্যাপ নির্বাচিত',
      zero: 'প্রস্তাবিত অ্যাপগুলো আগেই নির্বাচিত',
    );
    return '$_temp0';
  }

  @override
  String get autoSection => 'স্বয়ংক্রিয়';

  @override
  String get locationsSection => 'লোকেশন';

  @override
  String get dnsSummaryOk => 'এনক্রিপ্টেড DNS কাজ করছে';

  @override
  String dnsSummaryFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি নাম রিজলভ হয়নি',
      one: '1টি নাম রিজলভ হয়নি',
    );
    return '$_temp0';
  }

  @override
  String dnsVia(String server) {
    return '$server দিয়ে';
  }

  @override
  String dnsSummaryDiffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'আপনার নেটওয়ার্কের DNS $countটি নামের জন্য একটি ফিল্টারিং ঠিকানা দিয়েছে। এই অ্যাপ সেই উত্তরগুলো ব্যবহার করে না।',
      one: 'আপনার নেটওয়ার্কের DNS 1টি নামের জন্য একটি ফিল্টারিং ঠিকানা দিয়েছে। এই অ্যাপ সেই উত্তর ব্যবহার করে না।',
    );
    return '$_temp0';
  }

  @override
  String get dnsAnswer => 'উত্তর:';

  @override
  String get dnsNetworkAnswer => 'নেটওয়ার্ক DNS:';

  @override
  String get dnsFiltered => 'ফিল্টার করা';

  @override
  String get rulesSyntaxTitle => 'প্রতি লাইনে একটি নিয়ম';

  @override
  String get ruleDomain => 'সাইট ও এর সাবডোমেইন';

  @override
  String get ruleFull => 'ঠিক এই নামটি';

  @override
  String get ruleKeyword => 'যেসব নামে শব্দটি আছে';

  @override
  String get ruleGeosite => 'Geo ফাইলের একটি ট্যাগের সাইট';

  @override
  String get ruleGeoip => 'Geo ফাইলে থাকা একটি দেশের ঠিকানা';

  @override
  String get ruleIp => 'একটি ঠিকানা বা নেটওয়ার্ক';

  @override
  String get modeVpn => 'VPN';

  @override
  String get modeProxyOnly => 'শুধু প্রক্সি';

  @override
  String get noNetwork =>
      'ইন্টারনেট সংযোগ নেই। Wi-Fi বা মোবাইল ডেটা চালু করুন।';

  @override
  String get blockAds => 'বিজ্ঞাপন ব্লক করুন';

  @override
  String systemProxyTakenBy(String address) {
    return 'অন্য একটি প্রোগ্রাম সিস্টেম প্রক্সি $address-এ বদলে দিয়েছে, তাই ট্রাফিক VPN দিয়ে যাচ্ছে না।';
  }

  @override
  String get systemProxyTakenOff =>
      'অন্য একটি প্রোগ্রাম সিস্টেম প্রক্সি বন্ধ করে দিয়েছে, তাই ট্রাফিক VPN দিয়ে যাচ্ছে না।';

  @override
  String get setSystemProxyAgain => 'আবার সেট করুন';

  @override
  String get modeTun => 'TUN';

  @override
  String modeTunHint(String os) {
    return '$os-এর সব ট্রাফিক VPN দিয়ে যায়।';
  }

  @override
  String get osWindows => 'Windows';

  @override
  String get osLinux => 'Linux';

  @override
  String get osMacos => 'macOS';

  @override
  String get tunInstallWaiting => 'TUN সার্ভিস ইনস্টল করার অনুমতির অপেক্ষা…';

  @override
  String get tunInstallCancelled =>
      'TUN মোডের জন্য একবার অ্যাডমিনিস্ট্রেটর অনুমতি লাগে। অনুমতি দেওয়া হয়নি, তাই মোড বদলায়নি।';

  @override
  String tunInstallFailed(String error) {
    return 'TUN সার্ভিস ইনস্টল করা যায়নি: $error';
  }

  @override
  String get tunStarting => 'TUN মোড চালু হচ্ছে…';

  @override
  String get tunFailed => 'TUN মোড চালু হয়নি। আবার চেষ্টা করা হচ্ছে…';

  @override
  String get tunLost => 'TUN মোড হঠাৎ বন্ধ হয়ে গেছে। আবার চেষ্টা করা হচ্ছে…';

  @override
  String get tunNotRunning => 'TUN সার্ভিস চলছে না। আবার চেষ্টা করা হচ্ছে…';

  @override
  String get tunMissing => 'TUN সার্ভিস ইনস্টল করা নেই।';

  @override
  String get tunOutdated =>
      'TUN সার্ভিস এই অ্যাপের চেয়ে পুরোনো। TUN মোড ব্যবহার করতে এটি আবার ইনস্টল করুন।';

  @override
  String get tunAppOutdated =>
      'TUN সার্ভিস এই অ্যাপের চেয়ে নতুন। TUN মোড ব্যবহার করতে অ্যাপটি আপডেট করুন।';

  @override
  String get tunBusy => 'Arman VPN-এর অন্য একটি কপি TUN মোড ব্যবহার করছে।';

  @override
  String get tunNoDriver =>
      'সিস্টেমের TUN ড্রাইভার পাওয়া যাচ্ছে না। কম্পিউটার রিস্টার্ট করে আবার চেষ্টা করুন।';

  @override
  String get tunInstall => 'ইনস্টল করুন';

  @override
  String get tunInstallAgain => 'আবার ইনস্টল করুন';

  @override
  String get trayTunMode => 'TUN মোড (সব অ্যাপ)';

  @override
  String get removeTunService => 'TUN সার্ভিস সরান';

  @override
  String get removeTunServiceHint =>
      'TUN মোড যে সিস্টেম সার্ভিস ব্যবহার করে তা সরিয়ে দেয়। আবার TUN বেছে নিলে এটি আবার ইনস্টল হয়।';

  @override
  String get tunServiceRemoved => 'TUN সার্ভিস সরানো হয়েছে।';

  @override
  String get tunInstallPrompt =>
      'Arman VPN TUN মোডের জন্য সার্ভিসটি ইনস্টল করতে চায়।';

  @override
  String get tunRemovePrompt => 'Arman VPN TUN মোডের সার্ভিসটি সরাতে চায়।';

  @override
  String tunRemoveFailed(String error) {
    return 'TUN সার্ভিস সরানো যায়নি: $error';
  }

  @override
  String get sectionTun => 'TUN সেটিংস';

  @override
  String get tunPrograms => 'VPN এড়িয়ে চলা প্রোগ্রাম';

  @override
  String get tunProgramsHint =>
      'এগুলো Mozilla দিয়ে নয়, সরাসরি সংযোগ করে। শুধু VPN ছাড়া চলে এমন প্রোগ্রামের জন্য।';

  @override
  String get tunProgramsEmpty => 'এখনও কোনো প্রোগ্রাম নেই।';

  @override
  String get addProgram => 'প্রোগ্রাম যোগ করুন';

  @override
  String get programFiles => 'প্রোগ্রাম';

  @override
  String get tunProgramAll => 'সব ট্রাফিক সরাসরি';

  @override
  String get tunProgramAllHint => 'পুরো প্রোগ্রাম সরাসরি সংযোগ করে।';

  @override
  String get tunProgramUdp => 'শুধু UDP সরাসরি';

  @override
  String get tunProgramUdpHint => 'শুধু এর UDP সরাসরি যায়; বাকিটা VPN দিয়ে।';

  @override
  String get udpNoticeSetting => 'আটকে যাওয়া UDP-র নোটিশ';

  @override
  String udpNoticeBody(String program) {
    return '$program-এর UDP ট্রাফিক VPN দিয়ে যায় না।';
  }

  @override
  String upstreamLoopBody(String address) {
    return 'আপস্ট্রিম প্রক্সি $address এই কম্পিউটারেই আছে, কিন্তু এর প্রোগ্রাম পাওয়া যায়নি। এটিকে “VPN এড়িয়ে চলা প্রোগ্রাম”-এ যোগ করুন (সেটিংস, TUN), নইলে এর সংযোগ আবার VPN-এ ফিরে আসে।';
  }

  @override
  String upstreamLoopBodyMac(String address) {
    return 'আপস্ট্রিম প্রক্সি $address এই কম্পিউটারেই আছে, আর TUN মোডে এর সংযোগ আবার VPN-এ ফিরে আসে। সিস্টেম প্রক্সি মোড বা অন্য ডিভাইসের প্রক্সি ব্যবহার করুন।';
  }

  @override
  String get dontShowAgain => 'আর দেখাবেন না';

  @override
  String get addRunningProgram => 'চলমান প্রোগ্রাম থেকে';

  @override
  String get addProgramFile => 'ফাইল বেছে নিন…';

  @override
  String get addProgramName => 'নাম লিখুন…';

  @override
  String get programNameHint =>
      'প্রোগ্রামের ফাইলের নাম, যেমন steam.exe; * মানে যেকোনো লেখা (steam* মানে Steam-এর সব প্রোগ্রাম)।';

  @override
  String get runningProgramsEmpty => 'আর কোনো প্রোগ্রাম চলছে না।';

  @override
  String get tabLog => 'লগ';

  @override
  String get tabConnections => 'সংযোগ';

  @override
  String get connectionsEmpty => 'এখনও কোনো সংযোগ নেই।';

  @override
  String connectionsOpen(int count) {
    return '$countটি খোলা';
  }

  @override
  String get connTime => 'সময়';

  @override
  String get connRoute => 'নিয়ম';

  @override
  String get connDestination => 'গন্তব্য';

  @override
  String get connInbound => 'ইনবাউন্ড';

  @override
  String get connProtocol => 'প্রোটোকল';

  @override
  String get connColumns => 'কলাম';

  @override
  String get connTraffic => 'ট্রাফিক';

  @override
  String get connDuration => 'সময়কাল';

  @override
  String get connRouteVpn => 'প্রক্সি';

  @override
  String get connRouteDirect => 'সরাসরি';

  @override
  String get connRouteBlocked => 'অবরুদ্ধ';

  @override
  String get connRoutePort => 'পোর্ট প্রত্যাখ্যাত';

  @override
  String get connRouteFailed => 'ব্যর্থ';

  @override
  String get testRelay => 'রিলের অবস্থা পরীক্ষা';

  @override
  String get relayTestTitle => 'রিলের অবস্থা পরীক্ষা';

  @override
  String get relayTestHint =>
      'শুধু রিলে পরীক্ষা করা হয়। Mozilla-তে কোনো অনুরোধ বা অ্যাকাউন্টের তথ্য পাঠানো হয় না।';

  @override
  String get relayTestPassed => 'রিলে প্রস্তুত';

  @override
  String get relayTestFailed => 'রিলের অবস্থা নিশ্চিত করা যায়নি';

  @override
  String get relayTestCopy => 'রিপোর্ট কপি করুন';

  @override
  String get relayTestInterrupted =>
      'সম্পূর্ণ ফলাফল পাওয়ার আগে পরীক্ষা শেষ হয়েছে।';

  @override
  String get warp => 'WARP';

  @override
  String get warpHint =>
      'আপনার নেটওয়ার্ক Mozilla ব্লক করলে সংযোগ Cloudflare-এর WARP দিয়ে যায়।';

  @override
  String get warpUnavailable => 'এই সংস্করণে WARP নেই।';

  @override
  String get warpServer => 'WARP সার্ভার';

  @override
  String get warpSitesSee => 'সাইট যা দেখে';

  @override
  String get warpLog => 'WARP লগ';

  @override
  String get warpHelped => 'WARP দিয়ে সংযুক্ত';

  @override
  String get warpNetwork => 'আপনার নেটওয়ার্ক';

  @override
  String get warpTest => 'WARP পরীক্ষা';

  @override
  String get warpTesting => 'পরীক্ষা হচ্ছে…';

  @override
  String get warpTestFailed => 'কাজ করেনি';

  @override
  String get connRouteWarp => 'WARP';

  @override
  String get warpExit => 'WARP-এর নিজস্ব প্রস্থান';

  @override
  String get warpLogCopy => 'লগ কপি করুন';

  @override
  String get warpLogClear => 'লগ মুছুন';

  @override
  String get warpPath => 'সংযোগের পথ';

  @override
  String get warpOnlyWarnTitle => 'শুধু WARP চালু করবেন?';

  @override
  String get warpOnlyWarn =>
      'Mozilla ব্যবহার হবে না, আর সব সংযোগ WARP দিয়ে যাবে। আপনি কি নিশ্চিত?';

  @override
  String get warpOnlyConfirm => 'চালু করুন';

  @override
  String get warpAdvanced => 'WARP সেটিংস';

  @override
  String get warpSni => 'SNI';

  @override
  String get warpSniInvalid => 'chatgpt.com-এর মতো একটি ডোমেইন দিন';

  @override
  String get warpEndpoint => 'Endpoint';

  @override
  String get warpEndpointInvalid => '162.159.198.1:443-এর মতো IP ও পোর্ট দিন';

  @override
  String get warpWay => 'Fragment';

  @override
  String get warpSniSuggested => 'প্রস্তাবিত নাম';

  @override
  String get warpSniInUse => 'এখন ব্যবহৃত';

  @override
  String get warpScan => 'Scan mode';

  @override
  String get warpMtu => 'MTU';

  @override
  String get warpMtuInvalid => '576 থেকে 1500 এর মধ্যে একটি সংখ্যা';

  @override
  String get warpFingerprint => 'TLS fingerprint';

  @override
  String get warpTransport => 'Transport';

  @override
  String get warpNoize => 'Obfuscation profile';

  @override
  String get warpNoizeH3Only => 'শুধু HTTP/3-এ';

  @override
  String get warpServices => 'WARP দিয়ে যাওয়া অ্যাপ';

  @override
  String get warpServicesHint =>
      'এখানে যা বেছে নেন বা যোগ করেন, তা Mozilla-র বদলে WARP দিয়ে যায়। WARP সংযুক্ত না থাকলে Mozilla দিয়ে যায়।';

  @override
  String get serviceTelegram => 'Telegram';

  @override
  String get serviceInstagram => 'Instagram';

  @override
  String get serviceWhatsapp => 'WhatsApp';

  @override
  String get serviceYoutube => 'YouTube';

  @override
  String get warpRules => 'অন্য সাইট';

  @override
  String get warpRulesHint => 'ডোমেইন বা IP, প্রতি লাইনে একটি';

  @override
  String get warpOtherPorts => 'যে পোর্ট Mozilla সমর্থন করে না';

  @override
  String get warpOtherPortsHint =>
      'এই পোর্টগুলোর TCP ও UDP ট্রাফিক WARP দিয়ে যায়।';

  @override
  String get failWarp => 'WARP সংযোগের পথ খুঁজছে। অনুগ্রহ করে অপেক্ষা করুন।';

  @override
  String get upstreamProxyTest => 'পরীক্ষা';

  @override
  String get upstreamProxyWorks => 'প্রক্সি কাজ করছে';

  @override
  String get upstreamProxyNoAnswer =>
      'এই প্রক্সি দিয়ে কোনো উত্তর আসেনি। ঠিকানা, পোর্ট ও লগইন যাচাই করুন।';

  @override
  String get warpMode => 'WARP মোড';

  @override
  String get warpModeAuto => 'স্বয়ংক্রিয়';

  @override
  String get warpModeAutoHint =>
      'প্রথমে সরাসরি Mozilla-তে যুক্ত হয়, না হলে WARP দিয়ে।';

  @override
  String get warpModeAlways => 'সবসময় WARP দিয়ে';

  @override
  String get warpModeAlwaysHint => 'Mozilla-র সংযোগ সবসময় WARP দিয়ে যায়।';

  @override
  String get warpModeOnly => 'শুধু WARP';

  @override
  String get warpModeOnlyHint => 'Mozilla বাদ পড়ে এবং সবকিছু WARP দিয়ে যায়।';

  @override
  String get warpModeOff => 'বন্ধ';

  @override
  String get warpModeOffHint => 'WARP ব্যবহার হয় না।';

  @override
  String get failWarpGaveUp => 'WARP সংযুক্ত হতে পারেনি। আবার চেষ্টা করুন।';

  @override
  String get resetSettings => 'সেটিংস রিসেট করুন';

  @override
  String get resetSettingsText =>
      'আপনি কি নিশ্চিত যে ডিফল্ট সেটিংসে ফিরে যেতে চান?';

  @override
  String get reset => 'রিসেট';

  @override
  String get resetSettingsDone => 'সেটিংস রিসেট হয়েছে';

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
