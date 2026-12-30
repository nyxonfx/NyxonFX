import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('az'),
    Locale('bn'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hu'),
    Locale('id'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NyxonFX'**
  String get appTitle;

  /// No description provided for @navOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navOverview;

  /// No description provided for @navAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get navAccounts;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @stateConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get stateConnected;

  /// No description provided for @stateConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get stateConnecting;

  /// No description provided for @stateWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get stateWaiting;

  /// No description provided for @waitingForAccount.
  ///
  /// In en, this message translates to:
  /// **'Add a Firefox Account on the Accounts page to connect.'**
  String get waitingForAccount;

  /// Home hint while the proxy waits: accounts exist, but every one is turned off.
  ///
  /// In en, this message translates to:
  /// **'All accounts are turned off. Turn one on in Accounts.'**
  String get waitingForEnabledAccount;

  /// No description provided for @stateError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get stateError;

  /// No description provided for @stateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get stateUnknown;

  /// No description provided for @restartProxy.
  ///
  /// In en, this message translates to:
  /// **'Restart the proxy'**
  String get restartProxy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied {value}'**
  String copied(String value);

  /// No description provided for @activeAccount.
  ///
  /// In en, this message translates to:
  /// **'Active account'**
  String get activeAccount;

  /// No description provided for @noActiveAccount.
  ///
  /// In en, this message translates to:
  /// **'No active account'**
  String get noActiveAccount;

  /// No description provided for @quotaNotRead.
  ///
  /// In en, this message translates to:
  /// **'Quota not read yet'**
  String get quotaNotRead;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @usedOf.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} used'**
  String usedOf(String used, String limit);

  /// No description provided for @resets.
  ///
  /// In en, this message translates to:
  /// **'resets {date}'**
  String resets(String date);

  /// No description provided for @switchAt.
  ///
  /// In en, this message translates to:
  /// **'Switches account at {percent}%'**
  String switchAt(int percent);

  /// No description provided for @publicIp.
  ///
  /// In en, this message translates to:
  /// **'Public IP'**
  String get publicIp;

  /// No description provided for @testConnection.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get testConnection;

  /// No description provided for @testing.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get testing;

  /// No description provided for @testFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get testFailed;

  /// No description provided for @milliseconds.
  ///
  /// In en, this message translates to:
  /// **'{value} ms'**
  String milliseconds(int value);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String minutesAgo(int n);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String hoursAgo(int n);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @atTime.
  ///
  /// In en, this message translates to:
  /// **'at {time}'**
  String atTime(String time);

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'{d}d {h}h'**
  String durationDays(int d, int h);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String durationHours(int h, int m);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{m}m {s}s'**
  String durationMinutes(int m, int s);

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{s}s'**
  String durationSeconds(int s);

  /// No description provided for @accountsGuide.
  ///
  /// In en, this message translates to:
  /// **'Each Firefox Account has {size} of data a month. You can add several: when one runs out, the app moves to the next one by itself.'**
  String accountsGuide(String size);

  /// No description provided for @accountsGuideUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Firefox Accounts have unlimited data at the moment.'**
  String get accountsGuideUnlimited;

  /// No description provided for @accountsOrderNote.
  ///
  /// In en, this message translates to:
  /// **'In the order of this list: each up to {percent}%, the last one until its data runs out.'**
  String accountsOrderNote(int percent);

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get addAccount;

  /// No description provided for @lowQuotaNotice.
  ///
  /// In en, this message translates to:
  /// **'This account is running out of data. Add another account to get {size} more.'**
  String lowQuotaNotice(String size);

  /// No description provided for @noAccounts.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get noAccounts;

  /// No description provided for @noAccountsHint.
  ///
  /// In en, this message translates to:
  /// **'Add a Firefox Account to connect.'**
  String get noAccountsHint;

  /// No description provided for @delayTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t measure the servers\' delay. Check your internet.'**
  String get delayTestFailed;

  /// No description provided for @delayFromLastTest.
  ///
  /// In en, this message translates to:
  /// **'From the last test'**
  String get delayFromLastTest;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have a Firefox Account?'**
  String get createAccountTitle;

  /// No description provided for @createAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Create one for free at accounts.firefox.com, then come back and press Add account.'**
  String get createAccountHint;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get statusReady;

  /// No description provided for @statusNeedsSignIn.
  ///
  /// In en, this message translates to:
  /// **'Needs sign-in'**
  String get statusNeedsSignIn;

  /// No description provided for @statusRefused.
  ///
  /// In en, this message translates to:
  /// **'Refused'**
  String get statusRefused;

  /// No description provided for @statusReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get statusReserved;

  /// No description provided for @statusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get statusUnavailable;

  /// No description provided for @statusUnavailableUntil.
  ///
  /// In en, this message translates to:
  /// **'Unavailable until {date}'**
  String statusUnavailableUntil(String date);

  /// No description provided for @statusDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get statusDisabled;

  /// No description provided for @statusEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get statusEnabled;

  /// No description provided for @useNow.
  ///
  /// In en, this message translates to:
  /// **'Use now'**
  String get useNow;

  /// No description provided for @signInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get signInAgain;

  /// An account set aside at the switch threshold (percent, the setting) while the next account is used.
  ///
  /// In en, this message translates to:
  /// **'Used {percent}% of its data, so the next account took over.'**
  String reasonQuotaThreshold(int percent);

  /// No description provided for @reasonQuotaExhausted.
  ///
  /// In en, this message translates to:
  /// **'This month\'s data is used up; it is used again after the monthly reset.'**
  String get reasonQuotaExhausted;

  /// No description provided for @reasonSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to use this account.'**
  String get reasonSignInRequired;

  /// No description provided for @reasonSignInConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mozilla asks to confirm the sign-in: press Sign in again (only the code is needed).'**
  String get reasonSignInConfirm;

  /// No description provided for @reasonSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Automatic sign-in failed ({detail}). Sign in again.'**
  String reasonSignInFailed(String detail);

  /// No description provided for @reasonSignInWait.
  ///
  /// In en, this message translates to:
  /// **'The last automatic sign-in stopped working soon after; the next try is at {time}.'**
  String reasonSignInWait(String time);

  /// No description provided for @reasonSignInRetry.
  ///
  /// In en, this message translates to:
  /// **'Automatic sign-in could not finish ({detail}); trying again at {time}.'**
  String reasonSignInRetry(String detail, String time);

  /// No description provided for @reasonNotEntitled.
  ///
  /// In en, this message translates to:
  /// **'Mozilla refused this account. Sign in to it again; if it is refused again, Mozilla does not give this account the VPN (often one with a temporary email), so add another account.'**
  String get reasonNotEntitled;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @refreshQuota.
  ///
  /// In en, this message translates to:
  /// **'Refresh quota'**
  String get refreshQuota;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @removeTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove account?'**
  String get removeTitle;

  /// No description provided for @removeBody.
  ///
  /// In en, this message translates to:
  /// **'{name} and its saved sign-in will be removed from this computer. You can add it again later.'**
  String removeBody(String name);

  /// No description provided for @unlimitedQuota.
  ///
  /// In en, this message translates to:
  /// **'Unlimited quota'**
  String get unlimitedQuota;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInTitle;

  /// No description provided for @signInIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in with a Firefox Account.'**
  String get signInIntro;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the account email'**
  String get emailInvalid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter the password'**
  String get passwordEmpty;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @noBrowserTitle.
  ///
  /// In en, this message translates to:
  /// **'No browser on this device'**
  String get noBrowserTitle;

  /// No description provided for @noBrowserText.
  ///
  /// In en, this message translates to:
  /// **'Open this address on your phone or computer:'**
  String get noBrowserText;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// No description provided for @accountReady.
  ///
  /// In en, this message translates to:
  /// **'Account ready'**
  String get accountReady;

  /// No description provided for @accountReadyHint.
  ///
  /// In en, this message translates to:
  /// **'It joined the end of the account order.'**
  String get accountReadyHint;

  /// No description provided for @captchaLabel.
  ///
  /// In en, this message translates to:
  /// **'Characters in the image'**
  String get captchaLabel;

  /// No description provided for @codeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get codeLabel;

  /// No description provided for @captchaBroken.
  ///
  /// In en, this message translates to:
  /// **'The CAPTCHA image could not be shown.'**
  String get captchaBroken;

  /// No description provided for @stepEmailCode.
  ///
  /// In en, this message translates to:
  /// **'Mozilla emailed a code to {email}. Enter it here.'**
  String stepEmailCode(String email);

  /// No description provided for @stepTotp.
  ///
  /// In en, this message translates to:
  /// **'Enter the code from your authenticator app.'**
  String get stepTotp;

  /// No description provided for @stepUnblockCode.
  ///
  /// In en, this message translates to:
  /// **'Mozilla finds this sign-in unusual and emailed an unblock code to {email}. Enter it here.'**
  String stepUnblockCode(String email);

  /// No description provided for @stepCaptcha.
  ///
  /// In en, this message translates to:
  /// **'Type the characters in the image.'**
  String get stepCaptcha;

  /// No description provided for @stepEmailLink.
  ///
  /// In en, this message translates to:
  /// **'Open the confirmation link Mozilla emailed to {email}. This continues by itself.'**
  String stepEmailLink(String email);

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'The account was not added.'**
  String get signInFailed;

  /// No description provided for @signInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled.'**
  String get signInCancelled;

  /// No description provided for @signInNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No Firefox Account exists for this email.'**
  String get signInNoAccount;

  /// No description provided for @signInNoAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Check the email, or create a free Firefox Account with it on Mozilla\'s site, confirm it from your inbox, then add it here.'**
  String get signInNoAccountHint;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create a Firefox Account'**
  String get createAccountButton;

  /// No description provided for @signInWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get signInWrongPassword;

  /// Sign-in failed: the Firefox Account was made with Google or Apple sign-in and has no password (FxA errno 210).
  ///
  /// In en, this message translates to:
  /// **'This account has no password: it was made with Google or Apple sign-in. Set a password, then sign in here with it.'**
  String get signInNoPassword;

  /// Button in place of Try again after signInNoPassword; opens Mozilla's page to set a password.
  ///
  /// In en, this message translates to:
  /// **'Set a password'**
  String get setPasswordButton;

  /// No description provided for @signInTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a while and try again.'**
  String get signInTooManyAttempts;

  /// No description provided for @signInUnblockRejected.
  ///
  /// In en, this message translates to:
  /// **'The unblock code was not accepted. Use the code from the latest email from Mozilla.'**
  String get signInUnblockRejected;

  /// No description provided for @signInWrongCode.
  ///
  /// In en, this message translates to:
  /// **'Wrong or expired code. Use the code from the latest email from Mozilla; an older code stops working when a new one is sent.'**
  String get signInWrongCode;

  /// No description provided for @signInWrongTotp.
  ///
  /// In en, this message translates to:
  /// **'Wrong code. Enter the code the authenticator app shows now.'**
  String get signInWrongTotp;

  /// No description provided for @signInTooManyCodes.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong codes. Start the sign-in again.'**
  String get signInTooManyCodes;

  /// No description provided for @signInTimedOut.
  ///
  /// In en, this message translates to:
  /// **'The sign-in took too long. Start it again.'**
  String get signInTimedOut;

  /// No description provided for @signInNetwork.
  ///
  /// In en, this message translates to:
  /// **'Mozilla could not be reached. Check your internet and try again.'**
  String get signInNetwork;

  /// No description provided for @signInDns.
  ///
  /// In en, this message translates to:
  /// **'DNS did not answer. Turn on the system DNS in Settings, or reset the settings.'**
  String get signInDns;

  /// No description provided for @coreConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to the core…'**
  String get coreConnecting;

  /// No description provided for @coreLost.
  ///
  /// In en, this message translates to:
  /// **'Lost the connection to the core. Retrying…'**
  String get coreLost;

  /// No description provided for @cantReachCore.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the core'**
  String get cantReachCore;

  /// No description provided for @startingCore.
  ///
  /// In en, this message translates to:
  /// **'Starting the core…'**
  String get startingCore;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errNoCore.
  ///
  /// In en, this message translates to:
  /// **'The core program was not found next to the app ({path}).'**
  String errNoCore(String path);

  /// No description provided for @errCoreExited.
  ///
  /// In en, this message translates to:
  /// **'The core stopped: {detail}'**
  String errCoreExited(String detail);

  /// No description provided for @errNotAnswering.
  ///
  /// In en, this message translates to:
  /// **'The core is not answering.'**
  String get errNotAnswering;

  /// No description provided for @errRefused.
  ///
  /// In en, this message translates to:
  /// **'The core refused the app; it may belong to another copy.'**
  String get errRefused;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches that'**
  String get settingsNoMatch;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sectionGeneral;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @closeBehavior.
  ///
  /// In en, this message translates to:
  /// **'When closing the window'**
  String get closeBehavior;

  /// No description provided for @closeAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask every time'**
  String get closeAsk;

  /// No description provided for @closeTray.
  ///
  /// In en, this message translates to:
  /// **'Minimize to the tray'**
  String get closeTray;

  /// No description provided for @closeQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit the app'**
  String get closeQuit;

  /// No description provided for @sectionConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get sectionConnection;

  /// No description provided for @localProxy.
  ///
  /// In en, this message translates to:
  /// **'Local proxy'**
  String get localProxy;

  /// No description provided for @systemProxy.
  ///
  /// In en, this message translates to:
  /// **'System proxy'**
  String get systemProxy;

  /// No description provided for @sectionRouting.
  ///
  /// In en, this message translates to:
  /// **'Routing'**
  String get sectionRouting;

  /// No description provided for @routingDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct connection for local sites'**
  String get routingDirect;

  /// No description provided for @routingDirectHint.
  ///
  /// In en, this message translates to:
  /// **'Sites and IPs of the chosen country skip the VPN: they open faster and save quota.'**
  String get routingDirectHint;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get region;

  /// No description provided for @regionIr.
  ///
  /// In en, this message translates to:
  /// **'Iran'**
  String get regionIr;

  /// No description provided for @regionCn.
  ///
  /// In en, this message translates to:
  /// **'China'**
  String get regionCn;

  /// No description provided for @regionRu.
  ///
  /// In en, this message translates to:
  /// **'Russia'**
  String get regionRu;

  /// No description provided for @regionAf.
  ///
  /// In en, this message translates to:
  /// **'Afghanistan'**
  String get regionAf;

  /// No description provided for @regionTr.
  ///
  /// In en, this message translates to:
  /// **'Turkey'**
  String get regionTr;

  /// No description provided for @regionId.
  ///
  /// In en, this message translates to:
  /// **'Indonesia'**
  String get regionId;

  /// No description provided for @regionBr.
  ///
  /// In en, this message translates to:
  /// **'Brazil'**
  String get regionBr;

  /// No description provided for @regionNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get regionNone;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @dataFolder.
  ///
  /// In en, this message translates to:
  /// **'Data folder'**
  String get dataFolder;

  /// No description provided for @openFolder.
  ///
  /// In en, this message translates to:
  /// **'Open folder'**
  String get openFolder;

  /// No description provided for @unofficialNote.
  ///
  /// In en, this message translates to:
  /// **'Unofficial NyxonFX client, based on Arman VPN. Not affiliated with Mozilla.'**
  String get unofficialNote;

  /// No description provided for @closeTitle.
  ///
  /// In en, this message translates to:
  /// **'Close the window?'**
  String get closeTitle;

  /// No description provided for @closeBody.
  ///
  /// In en, this message translates to:
  /// **'In the tray, the VPN stays connected. Quitting turns it off.'**
  String get closeBody;

  /// No description provided for @rememberChoice.
  ///
  /// In en, this message translates to:
  /// **'Remember my choice'**
  String get rememberChoice;

  /// No description provided for @minimizeToTray.
  ///
  /// In en, this message translates to:
  /// **'Minimize to tray'**
  String get minimizeToTray;

  /// No description provided for @quit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get quit;

  /// No description provided for @trayOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get trayOpen;

  /// No description provided for @trayQuit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get trayQuit;

  /// No description provided for @trayProxyOnly.
  ///
  /// In en, this message translates to:
  /// **'Proxy service only'**
  String get trayProxyOnly;

  /// No description provided for @traySetSystemProxy.
  ///
  /// In en, this message translates to:
  /// **'Set system proxy'**
  String get traySetSystemProxy;

  /// No description provided for @errPortInUse.
  ///
  /// In en, this message translates to:
  /// **'Port {port} is used by another program, so the app cannot reach its core.'**
  String errPortInUse(String port);

  /// No description provided for @proxyPortInUse.
  ///
  /// In en, this message translates to:
  /// **'Port {port} is used by another program, so the proxy cannot start.'**
  String proxyPortInUse(String port);

  /// No description provided for @changePort.
  ///
  /// In en, this message translates to:
  /// **'Change port'**
  String get changePort;

  /// No description provided for @portDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a port'**
  String get portDialogTitle;

  /// No description provided for @portDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Port {port} is taken. A free port is suggested below; you can type another one.'**
  String portDialogBody(String port);

  /// No description provided for @portChangeBody.
  ///
  /// In en, this message translates to:
  /// **'Apps connect to this port. Choose one from 1024 to 65535.'**
  String get portChangeBody;

  /// No description provided for @portLabel.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get portLabel;

  /// No description provided for @portInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a port from 1024 to 65535'**
  String get portInvalid;

  /// No description provided for @portBusy.
  ///
  /// In en, this message translates to:
  /// **'This port is in use too'**
  String get portBusy;

  /// No description provided for @portInUse.
  ///
  /// In en, this message translates to:
  /// **'Another program uses this port'**
  String get portInUse;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @proxyPort.
  ///
  /// In en, this message translates to:
  /// **'Proxy port'**
  String get proxyPort;

  /// No description provided for @appPort.
  ///
  /// In en, this message translates to:
  /// **'App port'**
  String get appPort;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose your language and your country. Sites of your country open directly, without the VPN, which is faster and saves quota.'**
  String get welcomeBody;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @routingSuggestTitle.
  ///
  /// In en, this message translates to:
  /// **'Route {country} directly?'**
  String routingSuggestTitle(String country);

  /// No description provided for @routingSuggestBody.
  ///
  /// In en, this message translates to:
  /// **'Sites and IPs of {country} would open directly, without the VPN. You can change this in Routing.'**
  String routingSuggestBody(String country);

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @navServers.
  ///
  /// In en, this message translates to:
  /// **'Servers'**
  String get navServers;

  /// No description provided for @navLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get navLogs;

  /// No description provided for @realDelay.
  ///
  /// In en, this message translates to:
  /// **'Real delay'**
  String get realDelay;

  /// No description provided for @noticePort.
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s proxy does not connect to port {port}. Only ports 80, 443, 8080 and 8443 go through the VPN.'**
  String noticePort(String port);

  /// No description provided for @noticeCommand.
  ///
  /// In en, this message translates to:
  /// **'This type of connection isn\'t supported by the VPN.'**
  String get noticeCommand;

  /// No description provided for @noticeTimes.
  ///
  /// In en, this message translates to:
  /// **'{count} times, last {time}'**
  String noticeTimes(int count, String time);

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @modeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get modeRecommended;

  /// No description provided for @modeFastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get modeFastest;

  /// No description provided for @modeRecommendedHint.
  ///
  /// In en, this message translates to:
  /// **'Mozilla picks the location for you.'**
  String get modeRecommendedHint;

  /// No description provided for @modeFastestHint.
  ///
  /// In en, this message translates to:
  /// **'The location with the lowest delay at each connection.'**
  String get modeFastestHint;

  /// No description provided for @testDelay.
  ///
  /// In en, this message translates to:
  /// **'Test real delay'**
  String get testDelay;

  /// No description provided for @testingDelay.
  ///
  /// In en, this message translates to:
  /// **'Testing… this can take a minute'**
  String get testingDelay;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get noAnswer;

  /// No description provided for @noLocationAnswered.
  ///
  /// In en, this message translates to:
  /// **'No server answered; the servers are filtered on this internet. Turn on WARP in Settings so the app can test through it.'**
  String get noLocationAnswered;

  /// No description provided for @noLocationAnsweredWarp.
  ///
  /// In en, this message translates to:
  /// **'No server answered, not even through WARP. Try another internet.'**
  String get noLocationAnsweredWarp;

  /// No description provided for @noLocationAnsweredPlain.
  ///
  /// In en, this message translates to:
  /// **'No server answered. Try another internet.'**
  String get noLocationAnsweredPlain;

  /// No description provided for @noLocationAnsweredWarpLater.
  ///
  /// In en, this message translates to:
  /// **'No server answered. WARP is still finding a way; test again in a moment.'**
  String get noLocationAnsweredWarpLater;

  /// No description provided for @dataUsage.
  ///
  /// In en, this message translates to:
  /// **'Data usage'**
  String get dataUsage;

  /// No description provided for @usageToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get usageToday;

  /// No description provided for @usageYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get usageYesterday;

  /// No description provided for @usageNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing used yet.'**
  String get usageNone;

  /// No description provided for @usageDown.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get usageDown;

  /// No description provided for @usageUp.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get usageUp;

  /// No description provided for @usageVpn.
  ///
  /// In en, this message translates to:
  /// **'VPN traffic'**
  String get usageVpn;

  /// No description provided for @usageDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct traffic'**
  String get usageDirect;

  /// No description provided for @usageReset.
  ///
  /// In en, this message translates to:
  /// **'Reset data usage'**
  String get usageReset;

  /// No description provided for @usageResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset data usage'**
  String get usageResetTitle;

  /// No description provided for @usageResetBody.
  ///
  /// In en, this message translates to:
  /// **'All data usage history will be deleted. This cannot be undone.'**
  String get usageResetBody;

  /// No description provided for @usageResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get usageResetConfirm;

  /// No description provided for @usageTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get usageTotal;

  /// No description provided for @usageAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get usageAll;

  /// No description provided for @usageWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get usageWeek;

  /// No description provided for @usageMonth.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get usageMonth;

  /// No description provided for @usagePage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pages}'**
  String usagePage(int page, int pages);

  /// No description provided for @usageNewer.
  ///
  /// In en, this message translates to:
  /// **'Newer days'**
  String get usageNewer;

  /// No description provided for @usageOlder.
  ///
  /// In en, this message translates to:
  /// **'Older days'**
  String get usageOlder;

  /// No description provided for @delayProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} tested'**
  String delayProgress(int done, int total);

  /// No description provided for @stopDelayTest.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopDelayTest;

  /// No description provided for @testedAgo.
  ///
  /// In en, this message translates to:
  /// **'Tested {ago}'**
  String testedAgo(String ago);

  /// No description provided for @delaySummary.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total} answered'**
  String delaySummary(int answered, int total);

  /// No description provided for @noServers.
  ///
  /// In en, this message translates to:
  /// **'No servers yet. They appear once the core reaches Mozilla.'**
  String get noServers;

  /// No description provided for @levelAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get levelAll;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll'**
  String get follow;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @copyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyAll;

  /// No description provided for @logsCopied.
  ///
  /// In en, this message translates to:
  /// **'Logs copied'**
  String get logsCopied;

  /// No description provided for @noLogs.
  ///
  /// In en, this message translates to:
  /// **'No log lines yet.'**
  String get noLogs;

  /// No description provided for @sectionAccounts.
  ///
  /// In en, this message translates to:
  /// **'Account switching'**
  String get sectionAccounts;

  /// No description provided for @switchThreshold.
  ///
  /// In en, this message translates to:
  /// **'Switch account at'**
  String get switchThreshold;

  /// No description provided for @switchThresholdHint.
  ///
  /// In en, this message translates to:
  /// **'The next account takes over when this share of the quota is used.'**
  String get switchThresholdHint;

  /// No description provided for @signInMethod.
  ///
  /// In en, this message translates to:
  /// **'Sign-in method'**
  String get signInMethod;

  /// No description provided for @signInMethodBrowser.
  ///
  /// In en, this message translates to:
  /// **'Sign in with the browser'**
  String get signInMethodBrowser;

  /// No description provided for @signInMethodApi.
  ///
  /// In en, this message translates to:
  /// **'Sign in directly'**
  String get signInMethodApi;

  /// No description provided for @browserSignInBroken.
  ///
  /// In en, this message translates to:
  /// **'The sign-in page could not be opened.'**
  String get browserSignInBroken;

  /// No description provided for @browserSignInBlocked.
  ///
  /// In en, this message translates to:
  /// **'Mozilla did not complete the final step of adding the account (HTTP 406).'**
  String get browserSignInBlocked;

  /// No description provided for @browserSignInFallback.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email and password'**
  String get browserSignInFallback;

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Save a backup'**
  String get backupExport;

  /// No description provided for @backupImport.
  ///
  /// In en, this message translates to:
  /// **'Import a backup'**
  String get backupImport;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved: {name}'**
  String backupSaved(String name);

  /// No description provided for @backupImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Add these accounts?'**
  String get backupImportTitle;

  /// No description provided for @backupAccountExists.
  ///
  /// In en, this message translates to:
  /// **'Already added; it signs in from the file'**
  String get backupAccountExists;

  /// No description provided for @backupImportAction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get backupImportAction;

  /// No description provided for @backupImported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 account added} other{{count} accounts added}}'**
  String backupImported(int count);

  /// No description provided for @sectionDns.
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get sectionDns;

  /// No description provided for @dnsPreset.
  ///
  /// In en, this message translates to:
  /// **'DNS servers'**
  String get dnsPreset;

  /// No description provided for @dnsSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get dnsSystem;

  /// No description provided for @dnsAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto (Cloudflare, Google, Quad9)'**
  String get dnsAuto;

  /// No description provided for @dnsCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get dnsCustom;

  /// No description provided for @dnsCustomHint.
  ///
  /// In en, this message translates to:
  /// **'One per line: https://…/dns-query, tls://…, or an IP address.'**
  String get dnsCustomHint;

  /// No description provided for @dnsFallback.
  ///
  /// In en, this message translates to:
  /// **'Fall back to the system DNS'**
  String get dnsFallback;

  /// No description provided for @testDns.
  ///
  /// In en, this message translates to:
  /// **'Test DNS'**
  String get testDns;

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get transport;

  /// No description provided for @transportH3.
  ///
  /// In en, this message translates to:
  /// **'HTTP/3 (QUIC)'**
  String get transportH3;

  /// No description provided for @ipVersion.
  ///
  /// In en, this message translates to:
  /// **'IP version'**
  String get ipVersion;

  /// No description provided for @ipVersionAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto (IPv4, then IPv6)'**
  String get ipVersionAuto;

  /// No description provided for @ipVersionDual.
  ///
  /// In en, this message translates to:
  /// **'Both at once (dual-stack)'**
  String get ipVersionDual;

  /// No description provided for @ipVersionV6First.
  ///
  /// In en, this message translates to:
  /// **'IPv6 first, then IPv4'**
  String get ipVersionV6First;

  /// No description provided for @ipVersionV4.
  ///
  /// In en, this message translates to:
  /// **'IPv4 only'**
  String get ipVersionV4;

  /// No description provided for @ipVersionV6.
  ///
  /// In en, this message translates to:
  /// **'IPv6 only'**
  String get ipVersionV6;

  /// No description provided for @tunMtu.
  ///
  /// In en, this message translates to:
  /// **'MTU'**
  String get tunMtu;

  /// No description provided for @tunMtuHint.
  ///
  /// In en, this message translates to:
  /// **'The VPN interface\'s packet size, 1280 to 9000. Empty: automatic.'**
  String get tunMtuHint;

  /// No description provided for @tunMtuInvalid.
  ///
  /// In en, this message translates to:
  /// **'A number from 1280 to 9000, or empty'**
  String get tunMtuInvalid;

  /// No description provided for @transportH2.
  ///
  /// In en, this message translates to:
  /// **'HTTP/2 (TCP)'**
  String get transportH2;

  /// No description provided for @transportH1.
  ///
  /// In en, this message translates to:
  /// **'HTTP/1.1 (TLS)'**
  String get transportH1;

  /// No description provided for @directRules.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get directRules;

  /// No description provided for @directRulesHint.
  ///
  /// In en, this message translates to:
  /// **'Sites and addresses in this list open without the VPN, straight through your own internet.'**
  String get directRulesHint;

  /// No description provided for @restoreRegionRules.
  ///
  /// In en, this message translates to:
  /// **'Restore the region\'s rules'**
  String get restoreRegionRules;

  /// No description provided for @blockRules.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockRules;

  /// No description provided for @blockRulesHint.
  ///
  /// In en, this message translates to:
  /// **'Sites and addresses in this list are blocked: ads, for example, or sites you never want to open.'**
  String get blockRulesHint;

  /// No description provided for @proxyRules.
  ///
  /// In en, this message translates to:
  /// **'Always through the proxy'**
  String get proxyRules;

  /// No description provided for @proxyRulesHint.
  ///
  /// In en, this message translates to:
  /// **'Sites and addresses in this list always go through the proxy, even when the Direct or Block list names them too.'**
  String get proxyRulesHint;

  /// No description provided for @rulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get rulesTitle;

  /// No description provided for @ruleSyntaxTitle.
  ///
  /// In en, this message translates to:
  /// **'How to write a rule'**
  String get ruleSyntaxTitle;

  /// No description provided for @resolveDomains.
  ///
  /// In en, this message translates to:
  /// **'Look up names for IP rules'**
  String get resolveDomains;

  /// No description provided for @routingLists.
  ///
  /// In en, this message translates to:
  /// **'Geo files'**
  String get routingLists;

  /// Routing settings, under the lists: rules left out because the downloaded lists lack their tags.
  ///
  /// In en, this message translates to:
  /// **'Left out because the lists have no such tag: {rules}. Another list source may have it.'**
  String routingMissingTags(String rules);

  /// No description provided for @listSourceNoIranTitle.
  ///
  /// In en, this message translates to:
  /// **'These lists are incomplete for Iran'**
  String get listSourceNoIranTitle;

  /// Confirmation when a list source without geosite:ir is chosen while the routing country is Iran.
  ///
  /// In en, this message translates to:
  /// **'{source} has no list of Iran\'s sites, so they go through the VPN. For Iran, {better} is better.'**
  String listSourceNoIran(String source, String better);

  /// No description provided for @listSourceNoIranConfirm.
  ///
  /// In en, this message translates to:
  /// **'Use anyway'**
  String get listSourceNoIranConfirm;

  /// No description provided for @listSource.
  ///
  /// In en, this message translates to:
  /// **'List source'**
  String get listSource;

  /// No description provided for @listSourceCustom.
  ///
  /// In en, this message translates to:
  /// **'Set by hand'**
  String get listSourceCustom;

  /// No description provided for @listsUpdatedAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {ago}'**
  String listsUpdatedAgo(String ago);

  /// No description provided for @updateLists.
  ///
  /// In en, this message translates to:
  /// **'Update the geo files'**
  String get updateLists;

  /// No description provided for @listsUpdated.
  ///
  /// In en, this message translates to:
  /// **'The geo files were updated.'**
  String get listsUpdated;

  /// No description provided for @testDestination.
  ///
  /// In en, this message translates to:
  /// **'Test a destination'**
  String get testDestination;

  /// No description provided for @destinationHint.
  ///
  /// In en, this message translates to:
  /// **'A name, an address, or a URL'**
  String get destinationHint;

  /// No description provided for @check.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get check;

  /// No description provided for @routeDirect.
  ///
  /// In en, this message translates to:
  /// **'Goes directly'**
  String get routeDirect;

  /// No description provided for @routeProxy.
  ///
  /// In en, this message translates to:
  /// **'Goes through the VPN'**
  String get routeProxy;

  /// No description provided for @routeBlock.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get routeBlock;

  /// No description provided for @ruleMatched.
  ///
  /// In en, this message translates to:
  /// **'Rule: {rule}'**
  String ruleMatched(String rule);

  /// No description provided for @portRefusedNote.
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s proxy does not connect to this port.'**
  String get portRefusedNote;

  /// No description provided for @sectionAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get sectionAdvanced;

  /// No description provided for @tlsFragment.
  ///
  /// In en, this message translates to:
  /// **'TLS fragmentation'**
  String get tlsFragment;

  /// No description provided for @tlsFragmentAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get tlsFragmentAuto;

  /// No description provided for @tlsFragmentAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Tries other methods if the normal connection fails.'**
  String get tlsFragmentAutoHint;

  /// No description provided for @tlsFragmentOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get tlsFragmentOff;

  /// No description provided for @tlsFragmentFirstByte.
  ///
  /// In en, this message translates to:
  /// **'First byte'**
  String get tlsFragmentFirstByte;

  /// No description provided for @tlsFragmentSni.
  ///
  /// In en, this message translates to:
  /// **'Server name (SNI)'**
  String get tlsFragmentSni;

  /// No description provided for @tlsFragmentFirstByteHint.
  ///
  /// In en, this message translates to:
  /// **'Splits the TLS header at the first byte (0x16)'**
  String get tlsFragmentFirstByteHint;

  /// No description provided for @tlsFragmentSniHint.
  ///
  /// In en, this message translates to:
  /// **'Splits the server name (SNI) across TCP packets'**
  String get tlsFragmentSniHint;

  /// No description provided for @tlsFragmentRecord.
  ///
  /// In en, this message translates to:
  /// **'TLS record'**
  String get tlsFragmentRecord;

  /// No description provided for @tlsFragmentRecordHint.
  ///
  /// In en, this message translates to:
  /// **'Splits the server name (SNI) across two TLS records'**
  String get tlsFragmentRecordHint;

  /// No description provided for @tlsFragmentOffHint.
  ///
  /// In en, this message translates to:
  /// **'Normal TLS connection'**
  String get tlsFragmentOffHint;

  /// No description provided for @sectionBypass.
  ///
  /// In en, this message translates to:
  /// **'If Mozilla is blocked'**
  String get sectionBypass;

  /// No description provided for @sharedRelay.
  ///
  /// In en, this message translates to:
  /// **'Shared relay'**
  String get sharedRelay;

  /// No description provided for @sharedRelayHint.
  ///
  /// In en, this message translates to:
  /// **'Use the app\'s shared relays if Mozilla blocks your region. An enabled personal relay takes priority.'**
  String get sharedRelayHint;

  /// No description provided for @personalRelay.
  ///
  /// In en, this message translates to:
  /// **'Personal relay'**
  String get personalRelay;

  /// No description provided for @apiRelay.
  ///
  /// In en, this message translates to:
  /// **'Relay server'**
  String get apiRelay;

  /// No description provided for @apiRelayUse.
  ///
  /// In en, this message translates to:
  /// **'Use the relay server'**
  String get apiRelayUse;

  /// No description provided for @apiRelayHint.
  ///
  /// In en, this message translates to:
  /// **'Your own Cloudflare Worker, or relay.php on your own host.\nUsed only when Mozilla doesn\'t answer directly: the sign-in, accounts, and server list go through it, not the VPN traffic.'**
  String get apiRelayHint;

  /// No description provided for @upstreamProxy.
  ///
  /// In en, this message translates to:
  /// **'Upstream proxy'**
  String get upstreamProxy;

  /// No description provided for @upstreamProxyOn.
  ///
  /// In en, this message translates to:
  /// **'Upstream proxy is on'**
  String get upstreamProxyOn;

  /// No description provided for @upstreamProxyAddress.
  ///
  /// In en, this message translates to:
  /// **'Proxy address'**
  String get upstreamProxyAddress;

  /// No description provided for @upstreamProxyPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get upstreamProxyPort;

  /// No description provided for @upstreamProxyHint.
  ///
  /// In en, this message translates to:
  /// **'The connection to Mozilla goes through this proxy, for networks that block or slow Mozilla.\nIf the proxy runs on this device, leave it out of the VPN.'**
  String get upstreamProxyHint;

  /// No description provided for @upstreamProxyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the proxy\'s address, such as 127.0.0.1.'**
  String get upstreamProxyInvalid;

  /// No description provided for @upstreamProxyInvalidPort.
  ///
  /// In en, this message translates to:
  /// **'Enter a port from 1 to 65535.'**
  String get upstreamProxyInvalidPort;

  /// No description provided for @upstreamProxyOwn.
  ///
  /// In en, this message translates to:
  /// **'That\'s this app\'s own proxy. Enter another one.'**
  String get upstreamProxyOwn;

  /// No description provided for @apiRelayInvalid.
  ///
  /// In en, this message translates to:
  /// **'Must be an https:// address.'**
  String get apiRelayInvalid;

  /// No description provided for @listenAddress.
  ///
  /// In en, this message translates to:
  /// **'Listen on'**
  String get listenAddress;

  /// No description provided for @listenLocal.
  ///
  /// In en, this message translates to:
  /// **'127.0.0.1 · this device only'**
  String get listenLocal;

  /// No description provided for @listenAll.
  ///
  /// In en, this message translates to:
  /// **'0.0.0.0 · all networks (LAN)'**
  String get listenAll;

  /// No description provided for @proxyUsername.
  ///
  /// In en, this message translates to:
  /// **'Proxy username'**
  String get proxyUsername;

  /// No description provided for @proxyPassword.
  ///
  /// In en, this message translates to:
  /// **'Proxy password'**
  String get proxyPassword;

  /// No description provided for @proxyLoginHint.
  ///
  /// In en, this message translates to:
  /// **'Apps must sign in with these. Leave both empty for no login.'**
  String get proxyLoginHint;

  /// No description provided for @loginBothOrNone.
  ///
  /// In en, this message translates to:
  /// **'Fill in both, or leave both empty.'**
  String get loginBothOrNone;

  /// No description provided for @proxyLogin.
  ///
  /// In en, this message translates to:
  /// **'Proxy login'**
  String get proxyLogin;

  /// No description provided for @idleSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep when idle after'**
  String get idleSleep;

  /// No description provided for @sleepNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get sleepNever;

  /// No description provided for @sleepMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes'**
  String sleepMinutes(int count);

  /// No description provided for @sleepHour.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get sleepHour;

  /// No description provided for @showPublicIp.
  ///
  /// In en, this message translates to:
  /// **'Show the public IP'**
  String get showPublicIp;

  /// No description provided for @speedInNotification.
  ///
  /// In en, this message translates to:
  /// **'Show speed in the notification'**
  String get speedInNotification;

  /// No description provided for @showAppModeSwitch.
  ///
  /// In en, this message translates to:
  /// **'Quick VPN mode switch'**
  String get showAppModeSwitch;

  /// No description provided for @liveTraffic.
  ///
  /// In en, this message translates to:
  /// **'Current speed'**
  String get liveTraffic;

  /// No description provided for @totalTraffic.
  ///
  /// In en, this message translates to:
  /// **'Total traffic'**
  String get totalTraffic;

  /// No description provided for @verboseLogs.
  ///
  /// In en, this message translates to:
  /// **'Detailed logs'**
  String get verboseLogs;

  /// No description provided for @webDashboard.
  ///
  /// In en, this message translates to:
  /// **'Web dashboard'**
  String get webDashboard;

  /// No description provided for @webDashboardOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get webDashboardOpen;

  /// No description provided for @webDashboardHint.
  ///
  /// In en, this message translates to:
  /// **'Advanced settings and more tools'**
  String get webDashboardHint;

  /// No description provided for @numberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from {min} to {max}'**
  String numberInvalid(int min, int max);

  /// No description provided for @notifySwitchedTitle.
  ///
  /// In en, this message translates to:
  /// **'Switched account'**
  String get notifySwitchedTitle;

  /// No description provided for @notifySwitchedBody.
  ///
  /// In en, this message translates to:
  /// **'Now using {name}.'**
  String notifySwitchedBody(String name);

  /// No description provided for @notifySignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign-in needed'**
  String get notifySignInTitle;

  /// No description provided for @notifySignInBody.
  ///
  /// In en, this message translates to:
  /// **'An account must be signed in again on the Accounts page.'**
  String get notifySignInBody;

  /// No description provided for @navAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get navAbout;

  /// No description provided for @appVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get appVersionLabel;

  /// No description provided for @coreVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Core version'**
  String get coreVersionLabel;

  /// No description provided for @checkUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkUpdates;

  /// No description provided for @checkingUpdates.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get checkingUpdates;

  /// No description provided for @upToDate.
  ///
  /// In en, this message translates to:
  /// **'You have the latest version.'**
  String get upToDate;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is available.'**
  String updateAvailable(String version);

  /// No description provided for @updateRequired.
  ///
  /// In en, this message translates to:
  /// **'Please update to version {version}. This update is required.'**
  String updateRequired(String version);

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates: {error}'**
  String updateCheckFailed(String error);

  /// The update check could not reach GitHub (no connection, a timeout, or a refused TLS handshake).
  ///
  /// In en, this message translates to:
  /// **'Could not reach GitHub. Check your internet connection and try again.'**
  String get updateCheckNoNetwork;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateNow;

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading version {version}…'**
  String updateDownloading(String version);

  /// No description provided for @updateReady.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is ready to install.'**
  String updateReady(String version);

  /// No description provided for @updateInstalling.
  ///
  /// In en, this message translates to:
  /// **'Installing version {version}. The app will close and open again.'**
  String updateInstalling(String version);

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update to version {version}.'**
  String updateFailed(String version);

  /// No description provided for @updateDone.
  ///
  /// In en, this message translates to:
  /// **'Updated to version {version}.'**
  String updateDone(String version);

  /// No description provided for @updateRolledBack.
  ///
  /// In en, this message translates to:
  /// **'The update to version {version} didn\'t finish, so the app went back to the previous version.'**
  String updateRolledBack(String version);

  /// No description provided for @updateDenied.
  ///
  /// In en, this message translates to:
  /// **'The system didn\'t let the app replace its files, so version {version} wasn\'t installed. Download it and install it by hand.'**
  String updateDenied(String version);

  /// No description provided for @updateDeniedMac.
  ///
  /// In en, this message translates to:
  /// **'macOS didn\'t let the app update itself to version {version}. Allow Arman VPN in System Settings › Privacy & Security › App Management, or download the new version.'**
  String updateDeniedMac(String version);

  /// No description provided for @repoNotSet.
  ///
  /// In en, this message translates to:
  /// **'The GitHub repository is not set yet.'**
  String get repoNotSet;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get sourceCode;

  /// No description provided for @tapToConnect.
  ///
  /// In en, this message translates to:
  /// **'Click to connect'**
  String get tapToConnect;

  /// No description provided for @tapToDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Click to disconnect'**
  String get tapToDisconnect;

  /// No description provided for @startOnBoot.
  ///
  /// In en, this message translates to:
  /// **'Start on boot'**
  String get startOnBoot;

  /// No description provided for @connectOnStartup.
  ///
  /// In en, this message translates to:
  /// **'Connect on startup'**
  String get connectOnStartup;

  /// No description provided for @autostartShowsWindow.
  ///
  /// In en, this message translates to:
  /// **'Show the app\'s window'**
  String get autostartShowsWindow;

  /// No description provided for @proxyServiceActive.
  ///
  /// In en, this message translates to:
  /// **'Proxy service active'**
  String get proxyServiceActive;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @groupApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get groupApp;

  /// No description provided for @groupNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get groupNetwork;

  /// No description provided for @stateOff.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get stateOff;

  /// No description provided for @tapToConnectPhone.
  ///
  /// In en, this message translates to:
  /// **'Tap to connect'**
  String get tapToConnectPhone;

  /// No description provided for @tapToDisconnectPhone.
  ///
  /// In en, this message translates to:
  /// **'Tap to disconnect'**
  String get tapToDisconnectPhone;

  /// Under the switch on a TV, worked with a remote: its middle button is OK.
  ///
  /// In en, this message translates to:
  /// **'Press OK to connect'**
  String get tapToConnectTv;

  /// No description provided for @tapToDisconnectTv.
  ///
  /// In en, this message translates to:
  /// **'Press OK to disconnect'**
  String get tapToDisconnectTv;

  /// No description provided for @lanAddress.
  ///
  /// In en, this message translates to:
  /// **'LAN {address}'**
  String lanAddress(String address);

  /// No description provided for @recommendedLocation.
  ///
  /// In en, this message translates to:
  /// **'Recommended location'**
  String get recommendedLocation;

  /// No description provided for @dataLeftOf.
  ///
  /// In en, this message translates to:
  /// **'of {limit}'**
  String dataLeftOf(String limit);

  /// No description provided for @homeLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get homeLocation;

  /// No description provided for @connectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to'**
  String get connectedTo;

  /// No description provided for @vpnNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The VPN needs your permission. Tap the button again and allow it.'**
  String get vpnNotAllowed;

  /// No description provided for @dataUsedTitle.
  ///
  /// In en, this message translates to:
  /// **'Data used'**
  String get dataUsedTitle;

  /// No description provided for @monthlyData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get monthlyData;

  /// No description provided for @bypassApps.
  ///
  /// In en, this message translates to:
  /// **'Per-app proxy'**
  String get bypassApps;

  /// No description provided for @appClipboardImport.
  ///
  /// In en, this message translates to:
  /// **'Import from Clipboard'**
  String get appClipboardImport;

  /// No description provided for @appClipboardExport.
  ///
  /// In en, this message translates to:
  /// **'Export to Clipboard'**
  String get appClipboardExport;

  /// No description provided for @appClipboardUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t access the clipboard.'**
  String get appClipboardUnavailable;

  /// No description provided for @appClipboardNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No installed apps match the package names in the clipboard.'**
  String get appClipboardNoMatches;

  /// No description provided for @appClipboardMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get appClipboardMerge;

  /// No description provided for @appClipboardReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get appClipboardReplace;

  /// No description provided for @appClipboardImportPrompt.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Found 1 installed app.} other{Found {count} installed apps.}} Add the matches to the current selection or replace it?'**
  String appClipboardImportPrompt(int count);

  /// No description provided for @appClipboardImported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Imported 1 app.} other{Imported {count} apps.}}'**
  String appClipboardImported(int count);

  /// No description provided for @appClipboardExported.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Copied 1 package name.} other{Copied {count} package names.}}'**
  String appClipboardExported(int count);

  /// No description provided for @connectRetrying.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect. Check your internet.'**
  String get connectRetrying;

  /// No description provided for @failUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Mozilla\'s servers. Try another internet connection.'**
  String get failUnreachable;

  /// No description provided for @failUpstreamProxy.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Mozilla through your upstream proxy. Check that it\'s running.'**
  String get failUpstreamProxy;

  /// No description provided for @failInsideVpn.
  ///
  /// In en, this message translates to:
  /// **'This internet already goes through a VPN. Turn it off.'**
  String get failInsideVpn;

  /// No description provided for @failRefused.
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s server refused the connection. Try again in a few minutes.'**
  String get failRefused;

  /// No description provided for @failLocationRefused.
  ///
  /// In en, this message translates to:
  /// **'This country isn\'t open to your account. Choose another country.'**
  String get failLocationRefused;

  /// No description provided for @useRecommendedLocation.
  ///
  /// In en, this message translates to:
  /// **'Use the recommended location'**
  String get useRecommendedLocation;

  /// No description provided for @exitMismatch.
  ///
  /// In en, this message translates to:
  /// **'You chose {chosen}, but your IP is in {exit}.'**
  String exitMismatch(String exit, String chosen);

  /// No description provided for @failSignIn.
  ///
  /// In en, this message translates to:
  /// **'This account\'s sign-in has expired. Sign in again on the Accounts page.'**
  String get failSignIn;

  /// No description provided for @failQuota.
  ///
  /// In en, this message translates to:
  /// **'This month\'s data is used up. Add another account.'**
  String get failQuota;

  /// No description provided for @failNotEntitled.
  ///
  /// In en, this message translates to:
  /// **'Mozilla doesn\'t let this account use the VPN. Add another account.'**
  String get failNotEntitled;

  /// No description provided for @failRegion.
  ///
  /// In en, this message translates to:
  /// **'Mozilla doesn\'t offer its service in your country.'**
  String get failRegion;

  /// No description provided for @failServer.
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s service has a temporary problem. The app tries again by itself.'**
  String get failServer;

  /// No description provided for @failNoAccount.
  ///
  /// In en, this message translates to:
  /// **'No account is ready. Open the Accounts page.'**
  String get failNoAccount;

  /// No description provided for @failTestSite.
  ///
  /// In en, this message translates to:
  /// **'Connected to the server, but sites don\'t open. Try another country.'**
  String get failTestSite;

  /// No description provided for @failOther.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect. Try again.'**
  String get failOther;

  /// No description provided for @failNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet. Check Wi-Fi or mobile data.'**
  String get failNoInternet;

  /// The home page while the core waits for a network before connecting (state code waiting_for_network).
  ///
  /// In en, this message translates to:
  /// **'Waiting for an internet connection…'**
  String get waitingForNetwork;

  /// The home page after the proxy failed to start on its port for a reason other than another program holding it, such as a port Windows reserves (state code start_failed), with a Change port button.
  ///
  /// In en, this message translates to:
  /// **'The proxy couldn\'t start on port {port}. Choose another port.'**
  String proxyStartFailed(String port);

  /// No description provided for @connectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Connection settings'**
  String get connectionSettings;

  /// No description provided for @appModeExclude.
  ///
  /// In en, this message translates to:
  /// **'Bypass selected apps'**
  String get appModeExclude;

  /// No description provided for @appModeInclude.
  ///
  /// In en, this message translates to:
  /// **'Proxy selected apps'**
  String get appModeInclude;

  /// No description provided for @appModeExcludeHint.
  ///
  /// In en, this message translates to:
  /// **'Selected apps connect directly, not through the VPN: for example banking apps that refuse foreign addresses.'**
  String get appModeExcludeHint;

  /// No description provided for @appModeIncludeHint.
  ///
  /// In en, this message translates to:
  /// **'Only the selected apps go through the VPN; the others connect directly.'**
  String get appModeIncludeHint;

  /// No description provided for @modeAllApps.
  ///
  /// In en, this message translates to:
  /// **'All apps'**
  String get modeAllApps;

  /// No description provided for @modeAllAppsHint.
  ///
  /// In en, this message translates to:
  /// **'All apps go through the VPN'**
  String get modeAllAppsHint;

  /// No description provided for @modeSelectedApps.
  ///
  /// In en, this message translates to:
  /// **'Selected apps'**
  String get modeSelectedApps;

  /// No description provided for @modeSelectedAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Only the selected apps'**
  String get modeSelectedAppsHint;

  /// No description provided for @selectedAppsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app through the VPN} other{{count} apps through the VPN}}'**
  String selectedAppsCount(int count);

  /// No description provided for @bypassAppsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 app connects directly} other{{count} apps connect directly}}'**
  String bypassAppsCount(int count);

  /// No description provided for @allTrafficThroughVpn.
  ///
  /// In en, this message translates to:
  /// **'All of the phone\'s traffic goes through the VPN.'**
  String get allTrafficThroughVpn;

  /// No description provided for @fromRegionList.
  ///
  /// In en, this message translates to:
  /// **'Suggested: on the {region} list'**
  String fromRegionList(String region);

  /// No description provided for @modeProxy.
  ///
  /// In en, this message translates to:
  /// **'Proxy'**
  String get modeProxy;

  /// No description provided for @connectionMode.
  ///
  /// In en, this message translates to:
  /// **'Connection mode'**
  String get connectionMode;

  /// No description provided for @modeProxyHint.
  ///
  /// In en, this message translates to:
  /// **'Only apps set up to use the proxy go through it.'**
  String get modeProxyHint;

  /// No description provided for @modeSystemProxyHint.
  ///
  /// In en, this message translates to:
  /// **'Windows and most apps go through the proxy.'**
  String get modeSystemProxyHint;

  /// No description provided for @modeSystemProxyHintOther.
  ///
  /// In en, this message translates to:
  /// **'Browsers and most apps go through the proxy.'**
  String get modeSystemProxyHintOther;

  /// No description provided for @suggestedApps.
  ///
  /// In en, this message translates to:
  /// **'Suggested apps'**
  String get suggestedApps;

  /// No description provided for @showSystemApps.
  ///
  /// In en, this message translates to:
  /// **'Show system apps'**
  String get showSystemApps;

  /// No description provided for @suggestedAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{The suggested apps are already selected} =1{1 suggested app selected} other{{count} suggested apps selected}}'**
  String suggestedAdded(int count);

  /// No description provided for @autoSection.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get autoSection;

  /// No description provided for @locationsSection.
  ///
  /// In en, this message translates to:
  /// **'Locations'**
  String get locationsSection;

  /// No description provided for @dnsSummaryOk.
  ///
  /// In en, this message translates to:
  /// **'Encrypted DNS works'**
  String get dnsSummaryOk;

  /// No description provided for @dnsSummaryFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 name did not resolve} other{{count} names did not resolve}}'**
  String dnsSummaryFailed(int count);

  /// No description provided for @dnsVia.
  ///
  /// In en, this message translates to:
  /// **'via {server}'**
  String dnsVia(String server);

  /// No description provided for @dnsSummaryDiffers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your network\'s DNS answered 1 name with a filtering address. This app does not use it for them.} other{Your network\'s DNS answered {count} names with a filtering address. This app does not use it for them.}}'**
  String dnsSummaryDiffers(int count);

  /// No description provided for @dnsAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer:'**
  String get dnsAnswer;

  /// No description provided for @dnsNetworkAnswer.
  ///
  /// In en, this message translates to:
  /// **'Network DNS:'**
  String get dnsNetworkAnswer;

  /// No description provided for @dnsFiltered.
  ///
  /// In en, this message translates to:
  /// **'filtered'**
  String get dnsFiltered;

  /// No description provided for @rulesSyntaxTitle.
  ///
  /// In en, this message translates to:
  /// **'One rule per line'**
  String get rulesSyntaxTitle;

  /// No description provided for @ruleDomain.
  ///
  /// In en, this message translates to:
  /// **'The site and its subdomains'**
  String get ruleDomain;

  /// No description provided for @ruleFull.
  ///
  /// In en, this message translates to:
  /// **'Exactly this name'**
  String get ruleFull;

  /// No description provided for @ruleKeyword.
  ///
  /// In en, this message translates to:
  /// **'Names that contain the word'**
  String get ruleKeyword;

  /// No description provided for @ruleGeosite.
  ///
  /// In en, this message translates to:
  /// **'Sites of a tag in the geo files'**
  String get ruleGeosite;

  /// No description provided for @ruleGeoip.
  ///
  /// In en, this message translates to:
  /// **'Addresses of a country in the geo files'**
  String get ruleGeoip;

  /// No description provided for @ruleIp.
  ///
  /// In en, this message translates to:
  /// **'An address or a network'**
  String get ruleIp;

  /// Phone connection mode: every app on the phone goes through the VPN.
  ///
  /// In en, this message translates to:
  /// **'VPN'**
  String get modeVpn;

  /// Phone connection mode: no VPN; only apps set up to use the local proxy. Also shown before the proxy address on the home page.
  ///
  /// In en, this message translates to:
  /// **'Proxy only'**
  String get modeProxyOnly;

  /// Shown at once, in red, when the phone has neither Wi-Fi nor mobile data.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Turn on Wi-Fi or mobile data.'**
  String get noNetwork;

  /// No description provided for @blockAds.
  ///
  /// In en, this message translates to:
  /// **'Block ads'**
  String get blockAds;

  /// The home page when another program (another VPN or proxy) replaced the system proxy the app set (status system_proxy_taken).
  ///
  /// In en, this message translates to:
  /// **'Another program set the system proxy to {address}, so traffic doesn\'t go through the VPN.'**
  String systemProxyTakenBy(String address);

  /// No description provided for @systemProxyTakenOff.
  ///
  /// In en, this message translates to:
  /// **'Another program turned the system proxy off, so traffic doesn\'t go through the VPN.'**
  String get systemProxyTakenOff;

  /// No description provided for @setSystemProxyAgain.
  ///
  /// In en, this message translates to:
  /// **'Set it again'**
  String get setSystemProxyAgain;

  /// The connection mode that sends every app through the VPN with a TUN adapter (system_proxy.mode tun).
  ///
  /// In en, this message translates to:
  /// **'TUN'**
  String get modeTun;

  /// Under the TUN mode on the home page; os is osWindows, osLinux, or osMacos.
  ///
  /// In en, this message translates to:
  /// **'All {os} traffic goes through the VPN.'**
  String modeTunHint(String os);

  /// No description provided for @osWindows.
  ///
  /// In en, this message translates to:
  /// **'Windows'**
  String get osWindows;

  /// No description provided for @osLinux.
  ///
  /// In en, this message translates to:
  /// **'Linux'**
  String get osLinux;

  /// No description provided for @osMacos.
  ///
  /// In en, this message translates to:
  /// **'macOS'**
  String get osMacos;

  /// No description provided for @tunInstallWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for permission to install the TUN service…'**
  String get tunInstallWaiting;

  /// No description provided for @tunInstallCancelled.
  ///
  /// In en, this message translates to:
  /// **'TUN mode needs administrator permission once. It wasn\'t given, so the mode didn\'t change.'**
  String get tunInstallCancelled;

  /// No description provided for @tunInstallFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t install the TUN service: {error}'**
  String tunInstallFailed(String error);

  /// No description provided for @tunStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting TUN mode…'**
  String get tunStarting;

  /// No description provided for @tunFailed.
  ///
  /// In en, this message translates to:
  /// **'TUN mode couldn\'t start. Trying again…'**
  String get tunFailed;

  /// No description provided for @tunLost.
  ///
  /// In en, this message translates to:
  /// **'TUN mode stopped unexpectedly. Trying again…'**
  String get tunLost;

  /// No description provided for @tunNotRunning.
  ///
  /// In en, this message translates to:
  /// **'The TUN service isn\'t running. Trying again…'**
  String get tunNotRunning;

  /// No description provided for @tunMissing.
  ///
  /// In en, this message translates to:
  /// **'The TUN service isn\'t installed.'**
  String get tunMissing;

  /// No description provided for @tunOutdated.
  ///
  /// In en, this message translates to:
  /// **'The TUN service is older than this app. Install it again to use TUN mode.'**
  String get tunOutdated;

  /// No description provided for @tunAppOutdated.
  ///
  /// In en, this message translates to:
  /// **'The TUN service is newer than this app. Update the app to use TUN mode.'**
  String get tunAppOutdated;

  /// No description provided for @tunBusy.
  ///
  /// In en, this message translates to:
  /// **'Another copy of Arman VPN is using TUN mode.'**
  String get tunBusy;

  /// No description provided for @tunNoDriver.
  ///
  /// In en, this message translates to:
  /// **'The system\'s TUN driver isn\'t available. Restart the computer and try again.'**
  String get tunNoDriver;

  /// No description provided for @tunInstall.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get tunInstall;

  /// No description provided for @tunInstallAgain.
  ///
  /// In en, this message translates to:
  /// **'Install again'**
  String get tunInstallAgain;

  /// No description provided for @trayTunMode.
  ///
  /// In en, this message translates to:
  /// **'TUN mode (all apps)'**
  String get trayTunMode;

  /// No description provided for @removeTunService.
  ///
  /// In en, this message translates to:
  /// **'Remove the TUN service'**
  String get removeTunService;

  /// No description provided for @removeTunServiceHint.
  ///
  /// In en, this message translates to:
  /// **'Removes the system service that TUN mode uses. Choosing TUN again installs it again.'**
  String get removeTunServiceHint;

  /// No description provided for @tunServiceRemoved.
  ///
  /// In en, this message translates to:
  /// **'The TUN service was removed.'**
  String get tunServiceRemoved;

  /// macOS: the reason its administrator password prompt shows when the app installs the TUN mode's service.
  ///
  /// In en, this message translates to:
  /// **'Arman VPN wants to install the service for TUN mode.'**
  String get tunInstallPrompt;

  /// macOS: the reason its administrator password prompt shows when the app removes the TUN mode's service while the service does not run.
  ///
  /// In en, this message translates to:
  /// **'Arman VPN wants to remove the service for TUN mode.'**
  String get tunRemovePrompt;

  /// No description provided for @tunRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t remove the TUN service: {error}'**
  String tunRemoveFailed(String error);

  /// The computer's settings section for TUN mode, after Routing.
  ///
  /// In en, this message translates to:
  /// **'TUN settings'**
  String get sectionTun;

  /// No description provided for @tunPrograms.
  ///
  /// In en, this message translates to:
  /// **'Programs that bypass the VPN'**
  String get tunPrograms;

  /// No description provided for @tunProgramsHint.
  ///
  /// In en, this message translates to:
  /// **'They connect directly, not through Mozilla. Only for programs that work without a VPN.'**
  String get tunProgramsHint;

  /// No description provided for @tunProgramsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No programs yet.'**
  String get tunProgramsEmpty;

  /// No description provided for @addProgram.
  ///
  /// In en, this message translates to:
  /// **'Add program'**
  String get addProgram;

  /// The kind of file the program picker shows (on Windows, .exe files).
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programFiles;

  /// No description provided for @tunProgramAll.
  ///
  /// In en, this message translates to:
  /// **'All traffic direct'**
  String get tunProgramAll;

  /// No description provided for @tunProgramAllHint.
  ///
  /// In en, this message translates to:
  /// **'The whole program connects directly.'**
  String get tunProgramAllHint;

  /// No description provided for @tunProgramUdp.
  ///
  /// In en, this message translates to:
  /// **'Only UDP direct'**
  String get tunProgramUdp;

  /// No description provided for @tunProgramUdpHint.
  ///
  /// In en, this message translates to:
  /// **'Only its UDP connects directly; the rest goes through the VPN.'**
  String get tunProgramUdpHint;

  /// No description provided for @udpNoticeSetting.
  ///
  /// In en, this message translates to:
  /// **'Notice when UDP is blocked'**
  String get udpNoticeSetting;

  /// A card on the home page in TUN mode when a program's UDP was refused.
  ///
  /// In en, this message translates to:
  /// **'{program}\'s UDP traffic can\'t go through the VPN.'**
  String udpNoticeBody(String program);

  /// A card on the home page in TUN mode: the upstream proxy runs on this computer and its program could not be left out of the TUN.
  ///
  /// In en, this message translates to:
  /// **'The upstream proxy {address} is on this computer, but its program was not found. Add it to “Programs that bypass the VPN” (Settings, TUN), or its connections loop back into the VPN.'**
  String upstreamLoopBody(String address);

  /// The same card on macOS, where no program can skip the TUN.
  ///
  /// In en, this message translates to:
  /// **'The upstream proxy {address} is on this computer, and in TUN mode its connections loop back into the VPN. Use the system proxy mode, or a proxy on another device.'**
  String upstreamLoopBodyMac(String address);

  /// No description provided for @dontShowAgain.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again'**
  String get dontShowAgain;

  /// TUN settings, Add program: the first of three ways (then a file, then a name).
  ///
  /// In en, this message translates to:
  /// **'From running programs'**
  String get addRunningProgram;

  /// No description provided for @addProgramFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file…'**
  String get addProgramFile;

  /// No description provided for @addProgramName.
  ///
  /// In en, this message translates to:
  /// **'Type a name…'**
  String get addProgramName;

  /// No description provided for @programNameHint.
  ///
  /// In en, this message translates to:
  /// **'A program\'s file name, such as steam.exe; * stands for any text (steam* is every Steam program).'**
  String get programNameHint;

  /// No description provided for @runningProgramsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No other programs are running.'**
  String get runningProgramsEmpty;

  /// No description provided for @tabLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get tabLog;

  /// Logs page: the tab that lists the proxy's connections (GET /api/connections).
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get tabConnections;

  /// No description provided for @connectionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No connections yet.'**
  String get connectionsEmpty;

  /// No description provided for @connectionsOpen.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String connectionsOpen(int count);

  /// No description provided for @connTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get connTime;

  /// No description provided for @connRoute.
  ///
  /// In en, this message translates to:
  /// **'Rule'**
  String get connRoute;

  /// No description provided for @connDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get connDestination;

  /// How the client came: SOCKS5, HTTP, or TUN.
  ///
  /// In en, this message translates to:
  /// **'Inbound'**
  String get connInbound;

  /// TCP or UDP.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get connProtocol;

  /// No description provided for @connColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get connColumns;

  /// No description provided for @connTraffic.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get connTraffic;

  /// No description provided for @connDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get connDuration;

  /// No description provided for @connRouteVpn.
  ///
  /// In en, this message translates to:
  /// **'Proxy'**
  String get connRouteVpn;

  /// No description provided for @connRouteDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get connRouteDirect;

  /// No description provided for @connRouteBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get connRouteBlocked;

  /// Mozilla's proxy connects to ports 80, 443, 8080, and 8443 only.
  ///
  /// In en, this message translates to:
  /// **'Port refused'**
  String get connRoutePort;

  /// No description provided for @connRouteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get connRouteFailed;

  /// No description provided for @testRelay.
  ///
  /// In en, this message translates to:
  /// **'Test relay health'**
  String get testRelay;

  /// No description provided for @relayTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Relay health test'**
  String get relayTestTitle;

  /// No description provided for @relayTestHint.
  ///
  /// In en, this message translates to:
  /// **'Checks only the relay. No Mozilla request or account information is sent.'**
  String get relayTestHint;

  /// No description provided for @relayTestPassed.
  ///
  /// In en, this message translates to:
  /// **'Relay is ready'**
  String get relayTestPassed;

  /// No description provided for @relayTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Relay health could not be confirmed'**
  String get relayTestFailed;

  /// No description provided for @relayTestCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy report'**
  String get relayTestCopy;

  /// No description provided for @relayTestInterrupted.
  ///
  /// In en, this message translates to:
  /// **'The test ended before a complete result was received.'**
  String get relayTestInterrupted;

  /// Settings section: Cloudflare's WARP as the way to Mozilla.
  ///
  /// In en, this message translates to:
  /// **'WARP'**
  String get warp;

  /// What WARP does, under the switch.
  ///
  /// In en, this message translates to:
  /// **'When your network blocks Mozilla, the connection goes through Cloudflare\'s WARP.'**
  String get warpHint;

  /// This build has no WARP engine.
  ///
  /// In en, this message translates to:
  /// **'WARP is not included in this build.'**
  String get warpUnavailable;

  /// Label before the Cloudflare address WARP uses.
  ///
  /// In en, this message translates to:
  /// **'WARP server'**
  String get warpServer;

  /// Label before the exit country's flag and name.
  ///
  /// In en, this message translates to:
  /// **'Sites see'**
  String get warpSitesSee;

  /// Expandable list of the WARP engine's log lines.
  ///
  /// In en, this message translates to:
  /// **'WARP log'**
  String get warpLog;

  /// Home page, under the location: the connection goes through WARP.
  ///
  /// In en, this message translates to:
  /// **'Connected through WARP'**
  String get warpHelped;

  /// Label before this network's operator, e.g. AS44244 Irancell.
  ///
  /// In en, this message translates to:
  /// **'Your network'**
  String get warpNetwork;

  /// Button: send one request through WARP.
  ///
  /// In en, this message translates to:
  /// **'Test WARP'**
  String get warpTest;

  /// The WARP test is running.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get warpTesting;

  /// WARP page: the WARP test failed; why is said under it.
  ///
  /// In en, this message translates to:
  /// **'Did not work'**
  String get warpTestFailed;

  /// Connections list: a routing rule sent it through WARP alone.
  ///
  /// In en, this message translates to:
  /// **'WARP'**
  String get connRouteWarp;

  /// Label before where WARP itself comes out (its flag, data center, address).
  ///
  /// In en, this message translates to:
  /// **'WARP\'s own exit'**
  String get warpExit;

  /// Button: copy the WARP log.
  ///
  /// In en, this message translates to:
  /// **'Copy the log'**
  String get warpLogCopy;

  /// Button: clear the WARP log.
  ///
  /// In en, this message translates to:
  /// **'Clear the log'**
  String get warpLogClear;

  /// Title of the steps the connection takes: network, WARP, exit.
  ///
  /// In en, this message translates to:
  /// **'Connection path'**
  String get warpPath;

  /// Warning dialog title before turning WARP-only on.
  ///
  /// In en, this message translates to:
  /// **'Use WARP only?'**
  String get warpOnlyWarnTitle;

  /// Warning dialog text before turning WARP-only on.
  ///
  /// In en, this message translates to:
  /// **'Mozilla won\'t be used, and all connections will go through WARP. Are you sure?'**
  String get warpOnlyWarn;

  /// Warning dialog button that turns WARP-only on.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get warpOnlyConfirm;

  /// No description provided for @warpAdvanced.
  ///
  /// In en, this message translates to:
  /// **'WARP settings'**
  String get warpAdvanced;

  /// No description provided for @warpSni.
  ///
  /// In en, this message translates to:
  /// **'SNI'**
  String get warpSni;

  /// No description provided for @warpSniInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a domain such as chatgpt.com'**
  String get warpSniInvalid;

  /// No description provided for @warpEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Endpoint'**
  String get warpEndpoint;

  /// No description provided for @warpEndpointInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an IP and port such as 162.159.198.1:443'**
  String get warpEndpointInvalid;

  /// No description provided for @warpWay.
  ///
  /// In en, this message translates to:
  /// **'Fragment'**
  String get warpWay;

  /// No description provided for @warpSniSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested names'**
  String get warpSniSuggested;

  /// No description provided for @warpSniInUse.
  ///
  /// In en, this message translates to:
  /// **'in use now'**
  String get warpSniInUse;

  /// No description provided for @warpScan.
  ///
  /// In en, this message translates to:
  /// **'Scan mode'**
  String get warpScan;

  /// No description provided for @warpMtu.
  ///
  /// In en, this message translates to:
  /// **'MTU'**
  String get warpMtu;

  /// No description provided for @warpMtuInvalid.
  ///
  /// In en, this message translates to:
  /// **'A number from 576 to 1500'**
  String get warpMtuInvalid;

  /// No description provided for @warpFingerprint.
  ///
  /// In en, this message translates to:
  /// **'TLS fingerprint'**
  String get warpFingerprint;

  /// No description provided for @warpTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get warpTransport;

  /// No description provided for @warpNoize.
  ///
  /// In en, this message translates to:
  /// **'Obfuscation profile'**
  String get warpNoize;

  /// No description provided for @warpNoizeH3Only.
  ///
  /// In en, this message translates to:
  /// **'HTTP/3 only'**
  String get warpNoizeH3Only;

  /// No description provided for @warpServices.
  ///
  /// In en, this message translates to:
  /// **'Apps through WARP'**
  String get warpServices;

  /// No description provided for @warpServicesHint.
  ///
  /// In en, this message translates to:
  /// **'Whatever you choose or add here goes through WARP instead of Mozilla. When WARP is not connected, it goes through Mozilla.'**
  String get warpServicesHint;

  /// No description provided for @serviceTelegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get serviceTelegram;

  /// No description provided for @serviceInstagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get serviceInstagram;

  /// No description provided for @serviceWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get serviceWhatsapp;

  /// No description provided for @serviceYoutube.
  ///
  /// In en, this message translates to:
  /// **'YouTube'**
  String get serviceYoutube;

  /// No description provided for @warpRules.
  ///
  /// In en, this message translates to:
  /// **'Other sites'**
  String get warpRules;

  /// No description provided for @warpRulesHint.
  ///
  /// In en, this message translates to:
  /// **'Domains or IPs, one per line'**
  String get warpRulesHint;

  /// No description provided for @warpOtherPorts.
  ///
  /// In en, this message translates to:
  /// **'Ports Mozilla does not support'**
  String get warpOtherPorts;

  /// No description provided for @warpOtherPortsHint.
  ///
  /// In en, this message translates to:
  /// **'TCP and UDP traffic on these ports goes through WARP.'**
  String get warpOtherPortsHint;

  /// A connection through WARP failed: WARP is not up yet, or refused it.
  ///
  /// In en, this message translates to:
  /// **'WARP is finding a way through. Please wait.'**
  String get failWarp;

  /// Upstream proxy: the button that tests the proxy as the form holds it.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get upstreamProxyTest;

  /// Upstream proxy test: traffic came back through the proxy.
  ///
  /// In en, this message translates to:
  /// **'The proxy works'**
  String get upstreamProxyWorks;

  /// Upstream proxy test: nothing came back through the proxy.
  ///
  /// In en, this message translates to:
  /// **'Nothing came back through this proxy. Check the address, the port, and the login.'**
  String get upstreamProxyNoAnswer;

  /// WARP settings: the choice of how WARP is used (network.warp_enabled, warp_always, warp_only).
  ///
  /// In en, this message translates to:
  /// **'WARP mode'**
  String get warpMode;

  /// No description provided for @warpModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get warpModeAuto;

  /// No description provided for @warpModeAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Connects to Mozilla directly first, and through WARP if that fails.'**
  String get warpModeAutoHint;

  /// No description provided for @warpModeAlways.
  ///
  /// In en, this message translates to:
  /// **'Always through WARP'**
  String get warpModeAlways;

  /// No description provided for @warpModeAlwaysHint.
  ///
  /// In en, this message translates to:
  /// **'The connection to Mozilla always goes through WARP.'**
  String get warpModeAlwaysHint;

  /// No description provided for @warpModeOnly.
  ///
  /// In en, this message translates to:
  /// **'WARP only'**
  String get warpModeOnly;

  /// No description provided for @warpModeOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Mozilla is skipped and everything goes through WARP.'**
  String get warpModeOnlyHint;

  /// No description provided for @warpModeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get warpModeOff;

  /// No description provided for @warpModeOffHint.
  ///
  /// In en, this message translates to:
  /// **'WARP isn\'t used.'**
  String get warpModeOffHint;

  /// Home page, after a connect through WARP was given up (the proxy is off again).
  ///
  /// In en, this message translates to:
  /// **'WARP couldn\'t connect. Try again.'**
  String get failWarpGaveUp;

  /// Settings list, the last row of the App group: puts the connection's settings back at their defaults, after a confirmation.
  ///
  /// In en, this message translates to:
  /// **'Reset settings'**
  String get resetSettings;

  /// No description provided for @resetSettingsText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to go back to the default settings?'**
  String get resetSettingsText;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resetSettingsDone.
  ///
  /// In en, this message translates to:
  /// **'Settings reset'**
  String get resetSettingsDone;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get nyxConnect;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get nyxDisconnect;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'3D depth effects'**
  String get nyx3dDepth;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Accept & Continue'**
  String get nyxAcceptContinue;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Accept the rules to continue.'**
  String get nyxAcceptNeeded;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'I accept the rules'**
  String get nyxAcceptTerms;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox accounts and backup'**
  String get nyxAccountsBackup;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Add config'**
  String get nyxAddConfig;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Paste a subscription link, or one or more config links (vless, vmess, trojan, ss, hysteria2, tuic), one per line.'**
  String get nyxAddConfigHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Add configs'**
  String get nyxAddConfigTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'All network settings'**
  String get nyxAdvanced;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'WARP, relay, TLS fragment, upstream proxy, and more'**
  String get nyxAdvancedHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'All {count} configs'**
  String nyxAllConfigs(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get nyxAllow;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get nyxAllowed;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Animated background'**
  String get nyxAnimatedBackground;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Auto-connect on start'**
  String get nyxAutoConnect;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Auto-switch before full'**
  String get nyxAutoSwitch;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get nyxBeforeYouStart;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Blur strength'**
  String get nyxBlurStrength;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Cache cleared ({size})'**
  String nyxCacheCleared(String size);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Classic dashboard'**
  String get nyxClassicDashboard;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get nyxClearCache;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Configs'**
  String get nyxConfigs;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{count} configs added'**
  String nyxConfigsAdded(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Configs ({count})'**
  String nyxConfigsCount(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No configs yet. Add a subscription link or paste config links.'**
  String get nyxConfigsEmpty;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get nyxConnecting;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get nyxCore;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox · sing-box soon'**
  String get nyxCoreValue;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Create Firefox Account'**
  String get nyxCreateFirefoxAccount;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Based on Arman VPN (armanlife/arman-vpn-client). Free software under the GNU GPL-3.0: the source stays open.'**
  String get nyxCredits;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Custom color'**
  String get nyxCustomColor;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Custom DNS'**
  String get nyxCustomDns;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get nyxData;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get nyxDelete;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'I\'ve added NyxonFX to the Edge panel'**
  String get nyxEdgeConfirm;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Add NyxonFX to the Edge panel and confirm it to continue.'**
  String get nyxEdgeNeeded;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the settings. Open Settings › Display › Edge panels yourself.'**
  String get nyxEdgeNotOpened;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Open Edge panel settings'**
  String get nyxEdgeOpen;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Display settings opened: tap Edge panels.'**
  String get nyxEdgeOpenedDisplay;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Settings opened: go to Display › Edge panels.'**
  String get nyxEdgeOpenedSettings;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Edge panel'**
  String get nyxEdgePanel;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Edge panel shortcut'**
  String get nyxEdgePanelShortcut;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Turn on Edge panels and open the Apps panel\'s Edit.'**
  String get nyxEdgeStep1;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Find NyxonFX in the list and drag it into the panel.'**
  String get nyxEdgeStep2;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Come back here and confirm below.'**
  String get nyxEdgeStep3;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Add NyxonFX to Samsung Edge panel'**
  String get nyxEdgeTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get nyxEmail;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connecting through public configs works in the Android app. On this device your configs are saved and can be pinged; use Firefox 50GB to connect.'**
  String get nyxEngineMissingText;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Android only'**
  String get nyxEngineMissingTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public configs are run by unknown third parties: don\'t use them for anything private. On Android, a ping is a real test through the config (sing-box).'**
  String get nyxEngineNote;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Export configs (copy)'**
  String get nyxExportConfigs;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{count} config links copied'**
  String nyxExported(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get nyxFaq;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Each free Firefox (Mozilla) account comes with a monthly data allowance. Sign in with one or more accounts; NyxonFX uses one and switches to the next before it runs out.'**
  String get nyxFaq50A;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'How does the 50 GB plan work?'**
  String get nyxFaq50Q;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Open Configs, tap Add config, and paste a subscription link or config links. Test pings and pick one.'**
  String get nyxFaqConfigsA;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'How do I add configs?'**
  String get nyxFaqConfigsQ;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Try another location or config, turn on WARP in All network settings, and send us your logs (Settings › Logs) on Telegram.'**
  String get nyxFaqProblemsA;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connection problems'**
  String get nyxFaqProblemsQ;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Foxy Fast'**
  String get nyxFirefox50;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Free {limit} plan'**
  String nyxFreePlan(String limit);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get nyxGlass;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Glass opacity'**
  String get nyxGlassOpacity;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The app icon follows the theme.'**
  String get nyxIconFollowsTheme;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The app icon uses the nearest preset: {preset}.'**
  String nyxIconNearest(String preset);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get nyxImport;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Import configs'**
  String get nyxImportConfigs;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Kill switch (Always-on VPN)'**
  String get nyxKillSwitch;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'In Android\'s VPN settings, turn on Always-on VPN and Block connections without VPN for NyxonFX.'**
  String get nyxKillSwitchHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{size} left'**
  String nyxLeft(String size);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String nyxMs(int ms);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No config chosen'**
  String get nyxNoConfigYet;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No Firefox account yet. Create one or sign in below.'**
  String get nyxNoFirefoxAccount;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get nyxNotConnected;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No new configs found'**
  String get nyxNothingImported;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get nyxNotifications;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Opens Mozilla\'s page in the in-app browser'**
  String get nyxOpensInAppBrowser;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get nyxPaste;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Run in background'**
  String get nyxPermBackground;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get nyxPermNotifications;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'VPN connection'**
  String get nyxPermVpn;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get nyxPermissions;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'timeout'**
  String get nyxPingFailed;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Cyber Cyan'**
  String get nyxPresetCyberCyan;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Hot Magenta'**
  String get nyxPresetHotMagenta;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Ice Blue'**
  String get nyxPresetIceBlue;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Neon Violet'**
  String get nyxPresetNeonViolet;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Solar Gold'**
  String get nyxPresetSolarGold;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Toxic Green'**
  String get nyxPresetToxicGreen;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public Configs'**
  String get nyxPublicConfigs;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tile'**
  String get nyxQuickTile;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Turn NyxonFX on or off from the notification shade'**
  String get nyxQuickTileHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Renews in {days} days'**
  String nyxRenewsInDays(int days);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get nyxRequired;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Response time: within 24 hours'**
  String get nyxResponseTime;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No illegal use'**
  String get nyxRule1;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No data logging by NyxonFX'**
  String get nyxRule2;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fair use of free traffic'**
  String get nyxRule3;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Unofficial app, not affiliated with Mozilla'**
  String get nyxRule4;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get nyxSeeAll;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get nyxSignIn;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Enter a new email address to create your free Firefox account, then follow Mozilla\'s steps. NyxonFX activates it when you\'re signed in.'**
  String get nyxSignUpHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get nyxSourceCode;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Speed in notification'**
  String get nyxSpeedInNotification;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Per-app proxy (split tunnel)'**
  String get nyxSplitTunnel;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update: {error}'**
  String nyxSubscriptionFailed(String error);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Subscription updated: {count} new'**
  String nyxSubscriptionUpdated(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get nyxSubscriptions;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get nyxSupport;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get nyxTelegram;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Terms & Rules'**
  String get nyxTermsTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test all pings'**
  String get nyxTestAllPings;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Themes & Colors'**
  String get nyxThemes;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Pull down the notification shade, tap the pencil, and drag the NyxonFX tile in.'**
  String get nyxTileHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Unofficial client. Not affiliated with or endorsed by Mozilla.'**
  String get nyxUnofficial;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Update subscription'**
  String get nyxUpdateSubscription;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Updated {ago}'**
  String nyxUpdatedAgo(String ago);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'used of {limit}'**
  String nyxUsedOf(String limit);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Created & designed by Ramin'**
  String get nyxCreatedBy;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NyxonFX {version}'**
  String nyxVersionLine(String version);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Free VPN sources'**
  String get nyxFreeSources;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Works'**
  String get nyxStageWorks;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Import works · tunnel soon'**
  String get nyxStageImport;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get nyxStageSoon;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Free 50 GB with Firefox accounts'**
  String get nyxProvFirefox;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Subscriptions and vless/vmess/trojan links'**
  String get nyxProvPublic;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Free plan: sign up, then import its config'**
  String get nyxProvProton;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Import a .conf file or paste it'**
  String get nyxProvWireGuard;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'1. Create a free Proton VPN account in the in-app browser.\n2. On Proton\'s Downloads page, create a WireGuard configuration for a free server and download it.\n3. Import the file here and connect from the Proton home.'**
  String get nyxProtonSteps;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Create free account'**
  String get nyxProtonSignUp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Open Proton downloads'**
  String get nyxProtonDownloads;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Import WireGuard'**
  String get nyxImportProfile;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Choose a WireGuard .conf file, or paste its text.'**
  String get nyxImportProfileHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get nyxChooseFile;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a WireGuard profile'**
  String get nyxProfileInvalid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Added {name}'**
  String nyxProfileAdded(String name);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'WireGuard profiles'**
  String get nyxProfiles;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'tunnel soon'**
  String get nyxTunnelSoon;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Unlock the VIP config'**
  String get nyxVipTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The fastest config is VIP. Support NyxonFX with a star on GitHub, then enter your GitHub username to unlock it.'**
  String get nyxVipText;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Star NyxonFX on GitHub'**
  String get nyxVipStar;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'GitHub username'**
  String get nyxVipUsername;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get nyxVipVerify;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get nyxVipChecking;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Thank you! VIP unlocked.'**
  String get nyxVipUnlocked;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No star from this user yet. Star the project, then try again.'**
  String get nyxVipNotStarred;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'GitHub is busy right now. Try again in a few minutes.'**
  String get nyxVipRateLimited;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach GitHub. Check the connection and try again.'**
  String get nyxVipOffline;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Enter a valid GitHub username'**
  String get nyxVipInvalidName;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get nyxOff;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Every {minutes} min'**
  String nyxEveryMinutes(int minutes);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Clean IP scanner'**
  String get nyxCleanIp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Scans Cloudflare\'s addresses for the quickest connection on port 443 from your network. Use one as the server address of a config that runs behind Cloudflare (keeps its SNI/Host).'**
  String get nyxCleanIpHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Start scan'**
  String get nyxStartScan;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get nyxStop;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get nyxCopy;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get nyxCopied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Use in the chosen config'**
  String get nyxApplyToConfig;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Server address of {name} changed'**
  String nyxIpApplied(String name);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Choose a VLESS, VMess, Trojan, Hysteria2 or TUIC config first'**
  String get nyxIpNotApplied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Ping test'**
  String get nyxPingTest;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test URL'**
  String get nyxTestUrl;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'For the real-delay test once public configs connect; today\'s ping is a TCP connect to the server.'**
  String get nyxTestUrlHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Timeout (ms)'**
  String get nyxTimeoutMs;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Auto-update subscriptions'**
  String get nyxAutoUpdate;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Runs while NyxonFX is open or its VPN is running; Android may pause it when the app is closed.'**
  String get nyxAutoUpdateHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Anti-DPI (TLS fragment)'**
  String get nyxAntiDpi;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'IPv6'**
  String get nyxIpv6;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'IP version, in the connection settings'**
  String get nyxIpv6Hint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Reconnect on network change'**
  String get nyxReconnect;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get nyxAutomatic;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Battery optimization exemption'**
  String get nyxBattery;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get nyxTools;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connection type'**
  String get nyxConnectionType;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'VPN (whole device)'**
  String get nyxTypeVpn;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Every app goes through NyxonFX, except bypassed apps'**
  String get nyxTypeVpnHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Per-app'**
  String get nyxTypePerApp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Only the apps you choose use the VPN'**
  String get nyxTypePerAppHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Proxy only'**
  String get nyxTypeProxy;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No VPN: apps set to the local proxy use it'**
  String get nyxTypeProxyHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Bypass Iran'**
  String get nyxBypassIran;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Iranian sites and apps go directly, so they keep working while connected'**
  String get nyxBypassIranHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Bypass Iran is on · {count} apps added to the bypass list'**
  String nyxIranOn(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Back up NyxonFX settings & configs'**
  String get nyxBackup;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Backup copied as text. Keep it somewhere safe.'**
  String get nyxBackupCopied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get nyxRestore;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Paste the backup text'**
  String get nyxRestoreHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get nyxRestored;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a NyxonFX backup'**
  String get nyxRestoreInvalid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Styles'**
  String get nyxStyles;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Midnight Teal Glass'**
  String get nyxStyleMidnightTeal;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'3D Neon'**
  String get nyxStyleNeon3d;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Aurora'**
  String get nyxStyleAurora;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Obsidian Neon'**
  String get nyxStyleObsidian;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Eclipse'**
  String get nyxStyleEclipse;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Color palettes'**
  String get nyxColorPalettes;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Neon presets'**
  String get nyxNeonPresets;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Curated palettes'**
  String get nyxCuratedPalettes;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Midnight Teal'**
  String get nyxPaletteMidnightTeal;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Aurora Violet'**
  String get nyxPaletteAuroraViolet;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Obsidian Pink'**
  String get nyxPaletteObsidianMagenta;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Lime Volt'**
  String get nyxPaletteLimeVolt;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Eclipse Gold'**
  String get nyxPaletteEclipseGold;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Sunset Coral'**
  String get nyxPaletteSunsetCoral;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Crimson Pulse'**
  String get nyxPaletteCrimsonPulse;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Ocean Blue'**
  String get nyxPaletteOceanBlue;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Arctic Frost'**
  String get nyxPaletteArcticFrost;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get nyxDisplay;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'AMOLED black'**
  String get nyxAmoled;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Pure black backgrounds and darker glass; saves battery on OLED screens.'**
  String get nyxAmoledHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Dynamic color'**
  String get nyxDynamicColor;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Takes the accent from your wallpaper (Material You).'**
  String get nyxDynamicColorHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Live preview'**
  String get nyxPreview;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Protected'**
  String get nyxPreviewProtected;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'by Ramin'**
  String get nyxSplashBy;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get nyxSecConnection;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Security & privacy'**
  String get nyxSecSecurity;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Network & DNS'**
  String get nyxSecNetwork;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Anti-filter'**
  String get nyxSecAntiFilter;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Servers & configs'**
  String get nyxSecServers;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get nyxSecAppearance;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Tools & diagnostics'**
  String get nyxSecTools;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Backup & data'**
  String get nyxSecData;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'About & support'**
  String get nyxSecAbout;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String nyxSecCount(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Before you sign in'**
  String get nyxAccountNoticeTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NyxonFX is an unofficial client: it is not made or endorsed by Mozilla. Using a Firefox account through it may go against Mozilla\'s terms, and Mozilla could limit or ban the account. Use an account you can afford to lose. Your password is used only to sign in with Mozilla, and the account\'s tokens stay on this device.'**
  String get nyxAccountNoticeBody;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'I understand, continue'**
  String get nyxAccountNoticeAgree;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Account notice'**
  String get nyxAccountNotice;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connection Doctor'**
  String get nyxDoctor;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'One tap tests DNS, TCP, TLS, UDP, your relay and the tunnel, then explains what is wrong'**
  String get nyxDoctorHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Run the test'**
  String get nyxDoctorRun;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get nyxDoctorRunning;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'DNS (finding addresses)'**
  String get nyxDoctorDns;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'TCP to Mozilla'**
  String get nyxDoctorTcp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'TLS handshake'**
  String get nyxDoctorTls;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'UDP (used by HTTP/3)'**
  String get nyxDoctorUdp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Your relay'**
  String get nyxDoctorRelay;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Through the tunnel'**
  String get nyxDoctorTunnel;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No relay set'**
  String get nyxDoctorNoRelay;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get nyxDoctorNotConnected;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'What it means'**
  String get nyxDoctorVerdict;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Your internet isn\'t reaching anything. Check Wi-Fi or mobile data and airplane mode, or try another network.'**
  String get nyxCauseOffline;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Addresses can\'t be found: DNS is blocked or broken on this network. Set a DNS over HTTPS server.'**
  String get nyxCauseDns;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s servers can\'t be reached; this network is probably filtering them. Try WARP or a relay.'**
  String get nyxCauseTcp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The connection opens but the secure handshake is cut: deep packet inspection (DPI). Turn on TLS fragmentation (Anti-DPI).'**
  String get nyxCauseTls;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'UDP is blocked on this network, so HTTP/3 can\'t work. The app falls back to HTTP/2 by itself; nothing to do.'**
  String get nyxCauseUdp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Your relay isn\'t answering. Check its address or turn it off.'**
  String get nyxCauseRelay;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The network is fine but the tunnel test failed: the account may be out of data or signed out. Check Accounts or choose another server.'**
  String get nyxCauseTunnel;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Everything passed. If a site still doesn\'t open, the site itself may be down or blocking VPNs.'**
  String get nyxCauseOk;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fix it'**
  String get nyxDoctorFix;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Exit address: {ip}'**
  String nyxDoctorExit(String ip);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'IPv6 is routed into the tunnel as well, so it can\'t leak around it. The app itself stays outside the tunnel, so these tests see your own network.'**
  String get nyxDoctorIpv6Note;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Error report'**
  String get nyxErrorReport;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'A cleaned log for support: emails, addresses and keys removed'**
  String get nyxErrorReportHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Review it below. Nothing leaves your phone unless you copy, save or email it yourself.'**
  String get nyxErrorReportConsent;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get nyxReportCopy;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get nyxReportSave;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Email support'**
  String get nyxReportEmail;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Report copied'**
  String get nyxReportCopied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The report is copied: paste it into the email.'**
  String get nyxReportEmailHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Send the report to support'**
  String get nyxReportSendTo;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Telegram: {id}'**
  String nyxReportTelegram(String id);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Gmail: {address}'**
  String nyxReportGmail(String address);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Trust & privacy'**
  String get nyxTrust;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Privacy, where your data goes, file hashes, reporting a vulnerability'**
  String get nyxTrustHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get nyxTrustPrivacyTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NyxonFX has no servers of its own, no analytics and no ads. Accounts, settings and logs stay on this device; nothing is sent to the developer.'**
  String get nyxTrustPrivacy;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Where your data goes'**
  String get nyxTrustPathTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox 50GB: your apps → this phone\'s VPN → Mozilla\'s VPN servers → the internet. Signing in talks to accounts.firefox.com. With WARP on, some connections go through Cloudflare instead. A relay, if you set one, carries only sign-in and API requests, never your traffic. Updates and routing lists come from GitHub.'**
  String get nyxTrustPath;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Check the files'**
  String get nyxTrustHashesTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Each release lists the SHA-256 of every file in SHA256SUMS.txt. Compare it with the APK before installing. The code is open (GPL-3.0) and the APKs are built from it by GitHub Actions.'**
  String get nyxTrustHashes;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Report a vulnerability'**
  String get nyxTrustVulnTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Found a security problem? Email nyxonfx@gmail.com with the subject \"Security\" instead of opening a public issue, so it can be fixed before it is shared.'**
  String get nyxTrustVuln;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Releases'**
  String get nyxTrustReleases;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get nyxTrustSource;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get nyxStatDown;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get nyxStatUp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Ping'**
  String get nyxStatPing;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'IP {ip}'**
  String nyxStageIp(String ip);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'A new version is ready'**
  String get nyxRemoteUpdate;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Maintenance notice'**
  String get nyxRemoteMaintenance;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get nyxRemoteNews;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get nyxRemoteLater;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get nyxRemoteDownload;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get nyxRemoteOpen;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'App icon'**
  String get nyxAppIcon;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Auto (follows the theme)'**
  String get nyxAppIconAuto;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Some launchers take a few seconds to show the new icon, and may move it on the home screen.'**
  String get nyxAppIconHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Midnight Teal'**
  String get nyxIconTeal;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Obsidian Black'**
  String get nyxIconObsidian;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Start & reconnect'**
  String get nyxSubStartup;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'How traffic goes'**
  String get nyxSubMode;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Protection'**
  String get nyxSubProtection;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Transparency'**
  String get nyxSubTransparency;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'DNS & IP'**
  String get nyxSubDnsIp;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Routing & tunnel'**
  String get nyxSubRoutingTun;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Bypass'**
  String get nyxSubBypass;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Scanners'**
  String get nyxSubScanners;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get nyxSubLook;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Shortcuts & notifications'**
  String get nyxSubShortcuts;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get nyxSubDiagnostics;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get nyxSubMaintenance;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get nyxSubBackup;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get nyxSubReset;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get nyxPublicConnected;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fastest server (auto)'**
  String get nyxPublicAuto;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Picks a working public server and switches when it slows down.'**
  String get nyxPublicAutoHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public servers'**
  String get nyxPublicServers;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{count} tested servers in {countries} countries'**
  String nyxPublicServersCount(int count, int countries);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Find servers'**
  String get nyxPublicRefresh;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Finding and testing servers…'**
  String get nyxPublicRefreshing;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No tested servers yet. Tap Find servers; it takes a minute or two.'**
  String get nyxPublicNoPool;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public servers are run by unknown third parties, who can see where your traffic goes. Don\'t use them for banking or anything private.'**
  String get nyxPublicNotice;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect: {error}'**
  String nyxPublicStartFailed(String error);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Android didn\'t allow the VPN.'**
  String get nyxPublicVpnDenied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public configs engine'**
  String get nyxPublicEngine;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Switch when slow'**
  String get nyxPublicAutoSwitch;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Checks the server every 30 seconds and moves to another one, from the same country first, when it\'s slow or fails.'**
  String get nyxPublicAutoSwitchHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Slow above (ms)'**
  String get nyxPublicMaxDelay;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Check every (seconds)'**
  String get nyxPublicCheckEvery;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Find servers again every (minutes)'**
  String get nyxPublicRefreshEvery;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Preferred country'**
  String get nyxPublicCountry;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fastest anywhere'**
  String get nyxPublicCountryAny;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'A two-letter code, such as DE; empty for any country.'**
  String get nyxPublicCountryHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test URL'**
  String get nyxPublicTestUrl;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Servers'**
  String get nyxSubServers;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Configs & subscriptions'**
  String get nyxSubConfigs;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get nyxSignedIn;

  /// No description provided for @nyxDataSaver.
  ///
  /// In en, this message translates to:
  /// **'Data Saver'**
  String get nyxDataSaver;

  /// No description provided for @nyxDataSaverHint.
  ///
  /// In en, this message translates to:
  /// **'Iranian sites and apps skip the VPN (public configs), so they use domestic data. Off by default.'**
  String get nyxDataSaverHint;

  /// No description provided for @nyxDataSaverHeavy.
  ///
  /// In en, this message translates to:
  /// **'Also bypass heavy background apps'**
  String get nyxDataSaverHeavy;

  /// No description provided for @nyxDataSaverHeavyHint.
  ///
  /// In en, this message translates to:
  /// **'Play Store updates and photo backup go around the VPN. Applies the next time you connect.'**
  String get nyxDataSaverHeavyHint;

  /// No description provided for @nyxDataSaverOn.
  ///
  /// In en, this message translates to:
  /// **'Data Saver on'**
  String get nyxDataSaverOn;

  /// No description provided for @nyxDataSaverOff.
  ///
  /// In en, this message translates to:
  /// **'Data Saver off'**
  String get nyxDataSaverOff;

  /// No description provided for @nyxDataSaverReset.
  ///
  /// In en, this message translates to:
  /// **'Reset usage counters'**
  String get nyxDataSaverReset;

  /// No description provided for @nyxDataSaverResetDone.
  ///
  /// In en, this message translates to:
  /// **'Usage counters reset'**
  String get nyxDataSaverResetDone;

  /// No description provided for @nyxFrontHop.
  ///
  /// In en, this message translates to:
  /// **'Firefox: how to reach Mozilla'**
  String get nyxFrontHop;

  /// No description provided for @nyxFrontHopHint.
  ///
  /// In en, this message translates to:
  /// **'The path Firefox 50GB mode uses to reach Mozilla. Applies the next time Firefox mode starts.'**
  String get nyxFrontHopHint;

  /// No description provided for @nyxFrontHopRestart.
  ///
  /// In en, this message translates to:
  /// **'Saved. Turn Firefox mode off and on to apply it.'**
  String get nyxFrontHopRestart;

  /// No description provided for @nyxFrontHopSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. It applies the next time Firefox mode starts.'**
  String get nyxFrontHopSaved;

  /// No description provided for @nyxHopAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get nyxHopAuto;

  /// No description provided for @nyxHopRelay.
  ///
  /// In en, this message translates to:
  /// **'Relay (default)'**
  String get nyxHopRelay;

  /// No description provided for @nyxHopWarp.
  ///
  /// In en, this message translates to:
  /// **'WARP'**
  String get nyxHopWarp;

  /// No description provided for @nyxHopPublic.
  ///
  /// In en, this message translates to:
  /// **'Public config'**
  String get nyxHopPublic;

  /// No description provided for @nyxHopAutoHint.
  ///
  /// In en, this message translates to:
  /// **'For now the same as Relay: direct first, then the engine\'s own WARP fallback.'**
  String get nyxHopAutoHint;

  /// No description provided for @nyxHopRelayHint.
  ///
  /// In en, this message translates to:
  /// **'The engine as it is. Nothing changes.'**
  String get nyxHopRelayHint;

  /// No description provided for @nyxHopWarpHint.
  ///
  /// In en, this message translates to:
  /// **'Through Cloudflare WARP from the start. WARP may still look Iranian to Mozilla.'**
  String get nyxHopWarpHint;

  /// No description provided for @nyxHopPublicHint.
  ///
  /// In en, this message translates to:
  /// **'Through the best public config in the pool. The reliable path; refresh the pool first.'**
  String get nyxHopPublicHint;

  /// No description provided for @nyxUsageMonth.
  ///
  /// In en, this message translates to:
  /// **'This month\'s data'**
  String get nyxUsageMonth;

  /// No description provided for @nyxUsageDomestic.
  ///
  /// In en, this message translates to:
  /// **'Domestic'**
  String get nyxUsageDomestic;

  /// No description provided for @nyxUsageInternational.
  ///
  /// In en, this message translates to:
  /// **'International'**
  String get nyxUsageInternational;

  /// No description provided for @nyxUsageSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved ≈'**
  String get nyxUsageSaved;

  /// No description provided for @nyxUsageCaveat.
  ///
  /// In en, this message translates to:
  /// **'An estimate: your operator decides what it bills as domestic. Irancell bills everything as international while a VPN is on.'**
  String get nyxUsageCaveat;

  /// No description provided for @nyxSignupGuide.
  ///
  /// In en, this message translates to:
  /// **'Sign-up guide'**
  String get nyxSignupGuide;

  /// No description provided for @nyxSignupDirect.
  ///
  /// In en, this message translates to:
  /// **'No public config is ready, so this page opens directly and may be filtered. Connect first, or refresh the public pool.'**
  String get nyxSignupDirect;

  /// No description provided for @nyxGuideNoAutofill.
  ///
  /// In en, this message translates to:
  /// **'You fill every form yourself. NyxonFX never fills or creates accounts for you.'**
  String get nyxGuideNoAutofill;

  /// No description provided for @nyxGuideMozilla1.
  ///
  /// In en, this message translates to:
  /// **'Turn NyxonFX on first.'**
  String get nyxGuideMozilla1;

  /// No description provided for @nyxGuideMozilla2.
  ///
  /// In en, this message translates to:
  /// **'Open the sign-up page here.'**
  String get nyxGuideMozilla2;

  /// No description provided for @nyxGuideMozilla3.
  ///
  /// In en, this message translates to:
  /// **'Use a real email you can open (Gmail).'**
  String get nyxGuideMozilla3;

  /// No description provided for @nyxGuideMozilla4.
  ///
  /// In en, this message translates to:
  /// **'Enter the code Mozilla emails you.'**
  String get nyxGuideMozilla4;

  /// No description provided for @nyxGuideMozilla5.
  ///
  /// In en, this message translates to:
  /// **'Add the account in Accounts.'**
  String get nyxGuideMozilla5;

  /// No description provided for @nyxGuideProton1.
  ///
  /// In en, this message translates to:
  /// **'Connect first (any mode).'**
  String get nyxGuideProton1;

  /// No description provided for @nyxGuideProton2.
  ///
  /// In en, this message translates to:
  /// **'Open account.proton.me/signup.'**
  String get nyxGuideProton2;

  /// No description provided for @nyxGuideProton3.
  ///
  /// In en, this message translates to:
  /// **'Pick the Free plan.'**
  String get nyxGuideProton3;

  /// No description provided for @nyxGuideProton4.
  ///
  /// In en, this message translates to:
  /// **'Verify with the code sent to your email.'**
  String get nyxGuideProton4;

  /// No description provided for @nyxGuideProton5.
  ///
  /// In en, this message translates to:
  /// **'Downloads › WireGuard: download a config.'**
  String get nyxGuideProton5;

  /// No description provided for @nyxGuideProton6.
  ///
  /// In en, this message translates to:
  /// **'Import the .conf file here.'**
  String get nyxGuideProton6;

  /// No description provided for @nyxWgImport.
  ///
  /// In en, this message translates to:
  /// **'Import a WireGuard file (.conf)'**
  String get nyxWgImport;

  /// No description provided for @nyxWgNoFile.
  ///
  /// In en, this message translates to:
  /// **'No WireGuard file yet'**
  String get nyxWgNoFile;

  /// No description provided for @nyxWgNotInBuild.
  ///
  /// In en, this message translates to:
  /// **'This build cannot run WireGuard yet; the file is kept for when it can.'**
  String get nyxWgNotInBuild;

  /// No description provided for @nyxWgOpensInApp.
  ///
  /// In en, this message translates to:
  /// **'Sign-up pages open in the in-app browser, through a working config.'**
  String get nyxWgOpensInApp;

  /// No description provided for @nyxWgSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get nyxWgSignUp;

  /// No description provided for @nyxWgGetConfig.
  ///
  /// In en, this message translates to:
  /// **'Config'**
  String get nyxWgGetConfig;

  /// No description provided for @nyxAllSettings.
  ///
  /// In en, this message translates to:
  /// **'All settings'**
  String get nyxAllSettings;

  /// No description provided for @nyxRailDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get nyxRailDoctor;

  /// No description provided for @nyxRailShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get nyxRailShare;

  /// No description provided for @nyxRailAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto select'**
  String get nyxRailAuto;

  /// No description provided for @nyxRailProtocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get nyxRailProtocol;

  /// No description provided for @nyxRailTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get nyxRailTheme;

  /// No description provided for @nyxGroupConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get nyxGroupConnection;

  /// No description provided for @nyxGroupApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get nyxGroupApp;

  /// No description provided for @nyxGroupData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get nyxGroupData;

  /// No description provided for @nyxAutoSwitchFull.
  ///
  /// In en, this message translates to:
  /// **'Auto-switch when full'**
  String get nyxAutoSwitchFull;

  /// No description provided for @nyxTrademarks.
  ///
  /// In en, this message translates to:
  /// **'The NyxonFX name, logo and artwork are trademarks, not GPL (TRADEMARKS.md)'**
  String get nyxTrademarks;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Shield (main)'**
  String get nyxIconNX;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Full effects'**
  String get nyxFullEffects;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Live glass blur and moving backgrounds. Heavier on the phone; off is the light, fast look.'**
  String get nyxFullEffectsHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Blur and the moving background apply with Full effects on.'**
  String get nyxEffectsOnlyFull;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get nyxSecAdvanced;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Sign up / sign in to Firefox, no other VPN needed'**
  String get nyxNoVpnSignup;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Mozilla\'s page opens through a free public config inside the app. You type everything yourself.'**
  String get nyxNoVpnSignupHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Opening a path to Mozilla through a public config…'**
  String get nyxPublicPathStarting;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Finding a working public config (up to two minutes)…'**
  String get nyxPublicPathFinding;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Through a public config: no other VPN needed.'**
  String get nyxPublicPathOn;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No public config answered, so Mozilla\'s page opens directly (with TLS fragmentation).'**
  String get nyxPublicPathFailed;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Routing'**
  String get nyxSecRouting;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Always on: when Wi-Fi or mobile data changes, the VPN reconnects by itself'**
  String get nyxReconnectHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Iranian sites & apps direct'**
  String get nyxIranDirect;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Iranian sites and apps skip the VPN in both modes, so they stay fast and use domestic data'**
  String get nyxIranDirectHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Secure DNS'**
  String get nyxSecureDns;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'DNS over HTTPS and the servers the VPN asks'**
  String get nyxSecureDnsHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Diagnose'**
  String get nyxDiagnose;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'One tap: network, tunnel and server checks, the ping test and an error report'**
  String get nyxDiagnoseHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public config (delay through it)'**
  String get nyxDiagnosePublic;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get nyxBackupRestore;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Settings, configs, subscriptions and Firefox accounts'**
  String get nyxBackupRestoreHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copy subscription links'**
  String get nyxSubscriptionBackup;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{count} subscription links copied'**
  String nyxSubscriptionsCopied(int count);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get nyxShortcuts;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tile, home-screen widget and Edge panel'**
  String get nyxShortcutsHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Home-screen widget'**
  String get nyxHomeWidget;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The VPN\'s state and one-tap connect on your home screen'**
  String get nyxHomeWidgetHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Long-press your home screen, tap Widgets and drag NyxonFX in.'**
  String get nyxHomeWidgetManual;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'IPv4 / IPv6 & core'**
  String get nyxIpVersion;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The IP version and the core\'s connection settings'**
  String get nyxIpVersionHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Network settings & classic dashboard'**
  String get nyxNetworkDashboard;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Classic dashboard, Firefox servers, relay, upstream proxy and every network setting'**
  String get nyxNetworkDashboardHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get nyxServiceTest;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Services through this server'**
  String get nyxServiceTestTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Blocked here'**
  String get nyxServiceBlocked;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Unreachable'**
  String get nyxServiceFail;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get nyxServiceTesting;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test again'**
  String get nyxServiceAgain;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The service test runs through the public configs engine (Android).'**
  String get nyxServiceNoEngine;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Blocked here: the service answered but refuses this server\'s country (HTTP 403 or a region page). Unreachable: no answer within 8 seconds.'**
  String get nyxServiceNote;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Smart Activate'**
  String get nyxSmartActivate;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Testing your good configs…'**
  String get nyxSmartStepSaved;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Picking the fastest public config…'**
  String get nyxSmartStepPool;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connecting Firefox 50 GB…'**
  String get nyxSmartStepFirefox;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fetching fresh configs through mirrors…'**
  String get nyxSmartStepMirrors;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox with TLS fragmentation…'**
  String get nyxSmartStepFragment;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox with SNI split…'**
  String get nyxSmartStepSni;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox with split TLS records…'**
  String get nyxSmartStepRecord;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connected with the fastest public config'**
  String get nyxSmartDonePublic;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connected with Firefox 50 GB'**
  String get nyxSmartDoneFirefox;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Nothing connected. Turn on Iran emergency mode in Settings › Connection to try every anti-filter method.'**
  String get nyxSmartNone;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Nothing connected, even with every anti-filter method. Try again later or on another network.'**
  String get nyxSmartNoneEmergency;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Rotate exit'**
  String get nyxRotateExit;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'While a public config is connected, moves to another fast one every few minutes. It changes the exit address only, not your device\'s fingerprint.'**
  String get nyxRotateExitHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Iran emergency mode'**
  String get nyxEmergency;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'When nothing connects, Smart Activate tries in turn: fresh configs through mirrors, Firefox with TLS fragmentation, SNI split and split records, then public configs. The method that worked stays set.'**
  String get nyxEmergencyHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Share as QR'**
  String get nyxShareQr;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'This link is too long for a QR code; share or copy it instead.'**
  String get nyxShareQrTooLong;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Anyone with this link can use this public config. Scan it in NyxonFX or any v2ray client.'**
  String get nyxShareQrNote;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get nyxShareLink;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get nyxCopyLink;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get nyxLinkCopied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get nyxConfigMenu;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get nyxUsage;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Data today, connected time and Firefox 50 GB left'**
  String get nyxUsageHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Data today'**
  String get nyxUsageToday;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connected for'**
  String get nyxUsageConnected;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get nyxUsageNotConnected;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox left'**
  String get nyxUsageFirefoxLeft;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String nyxUsageOf(String total);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Public configs today'**
  String get nyxUsagePublicToday;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Firefox 50 GB today'**
  String get nyxUsageFirefoxToday;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Counted on this phone. Firefox left is the active account\'s own counter from Mozilla. A public config\'s connected time starts when the app first saw it connected.'**
  String get nyxUsageNote;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Teal'**
  String get nyxThemeTeal;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Gold'**
  String get nyxThemeGold;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Violet'**
  String get nyxThemeViolet;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Charcoal matte with electric teal. The default.'**
  String get nyxThemeTealHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Graphite with warm gold.'**
  String get nyxThemeGoldHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Near black with violet and magenta.'**
  String get nyxThemeVioletHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Six looks and your own, all light on the phone: matte cards, soft shadows, no live blur.'**
  String get nyxThemesHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Loading the page through the proxy…'**
  String get nyxSignupLoading;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The page did not open'**
  String get nyxSignupLoadFailedTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'This route may be filtered or slow. Try another config, or one of the official addresses below: they open through the same proxy.'**
  String get nyxSignupLoadFailedBody;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Retry through another config'**
  String get nyxSignupNextConfig;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get nyxSignupRetry;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Other official addresses'**
  String get nyxSignupAltLinks;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Open in the phone\'s browser'**
  String get nyxSignupSystemBrowser;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Testing the next fastest config…'**
  String get nyxSignupFindingNext;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Now through another config.'**
  String get nyxSignupNextConfigOn;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No other config answered; the page keeps its route.'**
  String get nyxSignupNoOtherConfig;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Open with TLS fragmentation (no config)'**
  String get nyxSignupFragment;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Automatic email creation'**
  String get nyxEmailAutoTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the sign-up page, or don\'t know how to make an email? Support makes one for you.'**
  String get nyxEmailAutoCardHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Hello, dear user. If you could not reach the site to sign up, or you don\'t know how to make an email address, fill in the request form and be a little patient: support will create the email and send it to you.'**
  String get nyxEmailAutoIntro;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get nyxEmailContinue;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Email creation request form'**
  String get nyxEmailFormTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'For: an email for a Firefox account'**
  String get nyxEmailForFirefox;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'For: a Proton account'**
  String get nyxEmailForProton;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Telegram ID'**
  String get nyxEmailTelegram;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Rubika ID'**
  String get nyxEmailRubika;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get nyxEmailEmail;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Your current email, for support\'s answer'**
  String get nyxEmailEmailHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fill in Telegram or Rubika (at least one).'**
  String get nyxEmailContactRule;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'5–32 letters, digits or _, starting with a letter'**
  String get nyxEmailTelegramInvalid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'3–32 letters, digits, _ or ., starting with a letter'**
  String get nyxEmailRubikaInvalid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email, like name@gmail.com'**
  String get nyxEmailEmailInvalid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get nyxEmailRequired;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Never send a password: support only needs your ID and email.'**
  String get nyxEmailNoPassword;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Security check'**
  String get nyxPuzzleTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Press and drag the missing letter into the glowing slot.'**
  String get nyxPuzzleHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Not that one. The letters were shuffled; try again.'**
  String get nyxPuzzleWrong;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get nyxPuzzleSolved;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Empty slot in the word'**
  String get nyxPuzzleSlot;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Letter {letter}, drag it to the slot'**
  String nyxPuzzleTile(String letter);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get nyxEmailSubmit;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Sending, through a config where needed…'**
  String get nyxEmailSending;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get nyxEmailSentTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Support will contact you soon via Telegram/Rubika.'**
  String get nyxEmailSentBody;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Request ID: {id}'**
  String nyxEmailRequestId(String id);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The request was not sent'**
  String get nyxEmailFailedTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Support\'s server could not be reached, directly or through a config.'**
  String get nyxEmailFailNetwork;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Too many requests from this network. Please try again in an hour.'**
  String get nyxEmailFailRate;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Support\'s server did not accept the form ({detail}).'**
  String nyxEmailFailRejected(String detail);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Requests are not open in this version yet. Send it on Telegram instead.'**
  String get nyxEmailFailNotConfigured;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copy the request and send it on Telegram @nyxonfx'**
  String get nyxEmailViaTelegram;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Request copied. Paste it in the chat.'**
  String get nyxEmailCopied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get nyxEmailDone;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Compatibility test'**
  String get nyxCompatTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'PLATFORM COMPATIBILITY MATRIX'**
  String get nyxCompatMatrix;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'CONFIG TEST'**
  String get nyxCompatButton;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'OPTIMIZED ROUTE'**
  String get nyxCompatOptimizedRoute;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'SUITABLE FOR APP'**
  String get nyxCompatSuitableFor;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Not tested yet. Tap CONFIG TEST.'**
  String get nyxCompatNotRunYet;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'VPN connected · {name}'**
  String nyxCompatVpnOn(String name);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'VPN off: routes are tested on their own'**
  String get nyxCompatVpnOff;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Last test: {when}'**
  String nyxCompatLastTest(String when);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'never'**
  String get nyxCompatNever;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get nyxCompatJustNow;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String nyxCompatMinutesAgo(int n);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String nyxCompatHoursAgo(int n);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'These results are old; access may have changed. Test again.'**
  String get nyxCompatStale;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test again'**
  String get nyxCompatRetest;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get nyxCompatQuick;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get nyxCompatFull;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Results are based on network access and the service\'s answer; they are not a lasting guarantee.'**
  String get nyxCompatDisclaimer;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Important services'**
  String get nyxCompatImportant;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Best route for each service'**
  String get nyxCompatBestRoutes;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get nyxCompatOk;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Slow or unstable'**
  String get nyxCompatSlow;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get nyxCompatFailed;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Testing'**
  String get nyxCompatTesting;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Not tested'**
  String get nyxCompatUntested;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get nyxCompatUnknown;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get nyxCompatGroupVideo;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Search & AI'**
  String get nyxCompatGroupSearchAi;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Messengers'**
  String get nyxCompatGroupMessengers;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Social networks'**
  String get nyxCompatGroupSocial;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Work & cloud tools'**
  String get nyxCompatGroupWork;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'App stores & games'**
  String get nyxCompatGroupStores;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'News & general sites'**
  String get nyxCompatGroupNews;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Your services'**
  String get nyxCompatGroupCustom;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Checking the connection and picking routes…'**
  String get nyxCompatStepChecking;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Testing route {i} of {n}: DNS, destinations, latency…'**
  String nyxCompatStepRoute(int i, int n);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Trying an alternate route for what failed…'**
  String get nyxCompatStepAlternate;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Route {n}'**
  String nyxCompatRouteN(int n);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get nyxCompatService;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Suggested route'**
  String get nyxCompatSuggested;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get nyxCompatQuality;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get nyxCompatStable;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Unstable'**
  String get nyxCompatUnstable;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Latency'**
  String get nyxCompatLatency;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Last test'**
  String get nyxCompatTestedAt;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connect to this route'**
  String get nyxCompatConnect;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'See details'**
  String get nyxCompatDetails;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Why this route: {why}'**
  String nyxCompatWhy(String why);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{state} here, {loss}% loss, {ms}'**
  String nyxCompatWhyText(String state, int loss, String ms);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No route carried this service.'**
  String get nyxCompatNoRoute;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String nyxCompatMs(int ms);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Config name / ID'**
  String get nyxCompatConfigId;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Packet loss'**
  String get nyxCompatLoss;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get nyxCompatEncryption;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Destinations tested'**
  String get nyxCompatDestinations;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'local DNS: {state}'**
  String nyxCompatLocalDns(String state);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'ok'**
  String get nyxCompatDnsOk;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'filtered (block page)'**
  String get nyxCompatDnsPoisoned;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'no answer'**
  String get nyxCompatDnsFail;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Raw config (keep it private)'**
  String get nyxCompatRawConfig;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get nyxCompatShowRaw;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get nyxCompatCopyRaw;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'TLS 1.3 with Reality'**
  String get nyxCompatEncReality;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'TLS'**
  String get nyxCompatEncTls;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'QUIC (TLS 1.3)'**
  String get nyxCompatEncQuic;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'WireGuard (Noise)'**
  String get nyxCompatEncWireGuard;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Shadowsocks AEAD ({method})'**
  String nyxCompatEncShadowsocks(String method);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'VMess\'s own encryption (no TLS)'**
  String get nyxCompatEncVmess;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No encryption of its own'**
  String get nyxCompatEncNone;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The service is slow to answer'**
  String get nyxCompatReasonTimeout;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The service\'s name could not be resolved'**
  String get nyxCompatReasonDns;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The secure connection failed'**
  String get nyxCompatReasonTls;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The connection was refused or cut'**
  String get nyxCompatReasonRefused;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The service answered with an error'**
  String get nyxCompatReasonServer;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The service refuses this route\'s country'**
  String get nyxCompatReasonRegion;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The service asked to slow down; could not judge'**
  String get nyxCompatReasonRate;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'This service cannot be checked directly'**
  String get nyxCompatReasonNotCheckable;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The destination test could not run'**
  String get nyxCompatReasonDest;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The route did not carry traffic'**
  String get nyxCompatReasonRoute;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'It answered, but slowly'**
  String get nyxCompatReasonSlow;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Some of its destinations did not answer'**
  String get nyxCompatReasonPartial;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'This build has no public-config engine'**
  String get nyxCompatReasonNoEngine;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'No public config to test yet; refresh the pool'**
  String get nyxCompatReasonNoRoutes;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Quality history'**
  String get nyxCompatHistory;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The history fills as you test.'**
  String get nyxCompatHistoryEmpty;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'line: average latency · bars: services that answered'**
  String get nyxCompatHistoryLegend;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'6 h'**
  String get nyxCompat6h;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'24 h'**
  String get nyxCompat24h;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get nyxCompat7d;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Share report'**
  String get nyxCompatShare;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Only overall results and safe technical details; no config links or addresses.'**
  String get nyxCompatShareHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Edit services'**
  String get nyxCompatEditServices;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Add a service'**
  String get nyxCompatAddService;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nyxCompatServiceName;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Address (https://…)'**
  String get nyxCompatServiceUrl;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Give a name and an https address.'**
  String get nyxCompatServiceInvalid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Low-data mode'**
  String get nyxCompatLowData;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Fewer destinations and routes: for weak internet and less battery.'**
  String get nyxCompatLowDataHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test automatically'**
  String get nyxCompatAutoTest;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Every 30 min while the app is open, and when the connection drops or slows.'**
  String get nyxCompatAutoTestHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Switch to a better route by itself'**
  String get nyxCompatAutoSwitch;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Off: a better route is offered and you confirm.'**
  String get nyxCompatAutoSwitchHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get nyxCompatAnimations;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'{route} is better for your services than the connected config.'**
  String nyxCompatBetterRoute(String route);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get nyxCompatSwitch;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Moved to {route}, the better route.'**
  String nyxCompatSwitched(String route);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Test settings'**
  String get nyxCompatSettings;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Report copied.'**
  String get nyxCompatReportCopied;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Hexagon'**
  String get nyxIconHex;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Neon'**
  String get nyxIconNeon;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Halo'**
  String get nyxIconHalo;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Silver'**
  String get nyxIconSilver;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Light'**
  String get nyxThemeLight;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Off-white and light grey with dark text and a deep violet accent. Easy to read in daylight.'**
  String get nyxThemeLightHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Dark'**
  String get nyxThemeDark;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'True black and neutral cards with ice blue. Saves battery on OLED screens.'**
  String get nyxThemeDarkHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'NX Fire Gold'**
  String get nyxThemeFireGold;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Black with fiery gold and a warm orange ember glow.'**
  String get nyxThemeFireGoldHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get nyxThemeCustom;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Your own: pick the color, light or dark, depth, corners and glow.'**
  String get nyxThemeCustomHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Custom theme'**
  String get nyxCustomTheme;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Accent color'**
  String get nyxCustomAccent;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'More colors'**
  String get nyxCustomMoreColors;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get nyxCustomDark;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get nyxCustomLight;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Background: soft charcoal to pure black'**
  String get nyxCustomDepthDark;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Background: soft grey to white'**
  String get nyxCustomDepthLight;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Card opacity'**
  String get nyxCustomCards;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Corner radius'**
  String get nyxCustomCorners;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get nyxCustomGlow;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Reset custom theme'**
  String get nyxCustomReset;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'The color was made a little {direction} so icons and outlines stay readable (3:1).'**
  String nyxCustomAdjusted(String direction);

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'darker'**
  String get nyxCustomDarker;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'lighter'**
  String get nyxCustomLighter;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get nyxCustomPreviewTitle;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'This is how text and cards look.'**
  String get nyxCustomPreviewBody;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get nyxCustomPreviewButton;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get nyxTextSize;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Bigger or smaller text across the app, on top of the phone\'s own setting.'**
  String get nyxTextSizeHint;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Default size'**
  String get nyxTextSizeReset;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get nyxPaletteGrid;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Spectrum'**
  String get nyxPaletteSpectrum;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Sliders'**
  String get nyxPaletteSliders;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Hue'**
  String get nyxPaletteHue;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get nyxPaletteSaturation;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Brightness'**
  String get nyxPaletteBrightness;

  /// NyxonFX
  ///
  /// In en, this message translates to:
  /// **'Use this color'**
  String get nyxPaletteUse;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Advanced features'**
  String get nyxAdvSection;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Optional modules, all off until you turn them on. A module that is off does nothing.'**
  String get nyxAdvSectionHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get nyxAdvRemove;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get nyxAdvTest;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get nyxAdvTesting;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get nyxAdvConnect;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Needs the public configs engine (Android app).'**
  String get nyxAdvNeedsEngine;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Available on Android only.'**
  String get nyxAdvAndroidOnly;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Add your own configs in the Configs tab first.'**
  String get nyxAdvNoConfigs;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Smart Kill Switch & Network Lock'**
  String get nyxAdvKill;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Always-on guidance, auto-reconnect, trusted networks'**
  String get nyxAdvKillHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Kill switch'**
  String get nyxAdvKillTitle;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Android blocks traffic outside a VPN only through its own setting; no app can do it alone. Open the VPN settings, tap the gear beside NyxonFX, then turn on 1) Always-on VPN and 2) Block connections without VPN (lockdown). Lockdown also blocks the internet while NyxonFX switches servers or is off.'**
  String get nyxAdvKillSteps;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Open Android\'s VPN settings'**
  String get nyxAdvKillOpen;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Auto-reconnect'**
  String get nyxAdvReconnect;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'When the tunnel drops by itself (not when you turn it off), connect again: after 15 s, then less often.'**
  String get nyxAdvReconnectHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Network Lock'**
  String get nyxAdvLockTitle;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Network Lock'**
  String get nyxAdvLock;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'On a network that is not trusted, with the VPN off: warn or connect'**
  String get nyxAdvLockHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Current network'**
  String get nyxAdvLockNow;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Trusted'**
  String get nyxAdvLockTrusted;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Not trusted'**
  String get nyxAdvLockUntrusted;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Warn me (notification)'**
  String get nyxAdvLockWarn;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Connect the VPN by itself'**
  String get nyxAdvLockConnect;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Trust mobile data'**
  String get nyxAdvLockTrustMobile;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Trust the current Wi-Fi'**
  String get nyxAdvLockAddWifi;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Android shows the Wi-Fi\'s name only with the location permission. It stays on this phone.'**
  String get nyxAdvLockLocationHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'No Wi-Fi name: connect to Wi-Fi, allow location and turn location on.'**
  String get nyxAdvLockNoSsid;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Network Lock and auto-reconnect run while NyxonFX is open or connected (Android may stop a closed app). For full protection use Always-on VPN with lockdown above.'**
  String get nyxAdvLockNote;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Untrusted network'**
  String get nyxAdvLockWarnTitle;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'{network} is not on your trusted list and the VPN is off.'**
  String nyxAdvLockWarnBody(String network);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi (name hidden)'**
  String get nyxAdvNetWifiHidden;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Mobile data'**
  String get nyxAdvNetMobile;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get nyxAdvNetNone;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Speed test & smart select'**
  String get nyxAdvSpeed;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Real download test; rank configs by latency, jitter and loss'**
  String get nyxAdvSpeedRowHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Speed test'**
  String get nyxAdvSpeedTitle;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Downloads up to 10 MB from Cloudflare\'s speed test through the connected public config (or the chosen one) and times it.'**
  String get nyxAdvSpeedHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Run speed test'**
  String get nyxAdvSpeedRun;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Latency'**
  String get nyxAdvSpeedLatency;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'The test did not finish: {error}'**
  String nyxAdvSpeedFailed(String error);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'No public config connected or chosen'**
  String get nyxAdvSpeedNothing;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'A speed test uses data (up to 10 MB). Firefox 50GB is not measured here; use Connection Doctor. Scores: median + 2 × jitter + 15 ms per lost percent; lower is better.'**
  String get nyxAdvSpeedNote;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Smart select'**
  String get nyxAdvSelectTitle;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Each of your configs (the 12 most promising) is tested several times; the score weighs latency, jitter and packet loss.'**
  String get nyxAdvSelectHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Score my configs'**
  String get nyxAdvSelectRun;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Connect to best'**
  String get nyxAdvSelectConnect;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'No config answered.'**
  String get nyxAdvSelectNone;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Chosen: {name}'**
  String nyxAdvSelectDone(String name);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Auto select'**
  String get nyxAdvAutoSelect;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'When the app starts, the best-scoring config becomes the chosen one'**
  String get nyxAdvAutoSelectHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'{median} ms · jitter {jitter} ms · loss {loss}%'**
  String nyxAdvProbeLine(int median, int jitter, int loss);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get nyxAdvProbeDead;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'One-click profiles'**
  String get nyxAdvProfiles;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Max privacy, High speed, Streaming, Gaming'**
  String get nyxAdvProfilesHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Max privacy'**
  String get nyxAdvProfilePrivacy;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Quad9 encrypted DNS, everything through the tunnel (Iranian sites too), whole device, no WARP'**
  String get nyxAdvProfilePrivacyHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'High speed'**
  String get nyxAdvProfileSpeed;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Cloudflare DNS, Iranian sites direct, WARP fallback, switch away from configs over 200 ms'**
  String get nyxAdvProfileSpeedHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get nyxAdvProfileStreaming;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Steady over fast: a config is kept through short slow spells (up to 600 ms) so videos do not stall'**
  String get nyxAdvProfileStreamingHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get nyxAdvProfileGaming;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Low delay first: configs over 150 ms are left quickly; Iranian sites direct'**
  String get nyxAdvProfileGamingHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get nyxAdvProfileActive;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Changed since'**
  String get nyxAdvProfileChanged;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'{name} applied'**
  String nyxAdvProfileApplied(String name);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'A profile only sets settings that already exist (DNS, TLS fragmentation, WARP, Iranian sites direct, connection type, the public engine\'s switching). You can change any of them afterwards; the profile then shows as changed. The Firefox engine applies them at its next connect.'**
  String get nyxAdvProfileNote;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Smart split tunneling'**
  String get nyxAdvSplit;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Gaming and Streaming presets, app groups, search'**
  String get nyxAdvSplitHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get nyxAdvSplitPresets;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Gaming mode'**
  String get nyxAdvSplitGaming;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Streaming mode'**
  String get nyxAdvSplitStreaming;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'A preset adds its apps (games; or video and music apps) to the list and makes them the only ones that use the VPN. Others go direct.'**
  String get nyxAdvSplitPresetHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'{count} apps use the VPN now'**
  String nyxAdvSplitPresetDone(int count);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'All apps use the VPN except the checked ones'**
  String get nyxAdvSplitModeBypass;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Only the checked apps use the VPN'**
  String get nyxAdvSplitModeOnly;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Apply to public configs too'**
  String get nyxAdvSplitPublic;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'The same per-app list for the public configs\' VPN, from the next connect'**
  String get nyxAdvSplitPublicHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get nyxAdvSplitSearch;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Checked apps use the VPN:'**
  String get nyxAdvSplitListOnly;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Checked apps go direct:'**
  String get nyxAdvSplitListBypass;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get nyxAdvGroupAll;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get nyxAdvGroupGames;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get nyxAdvGroupVideo;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get nyxAdvGroupAudio;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get nyxAdvGroupSocial;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get nyxAdvGroupOther;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Stealth mode'**
  String get nyxAdvStealth;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'One switch for TLS fragmentation and WARP fallback; fragmentation for public configs'**
  String get nyxAdvStealthHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Firefox 50GB'**
  String get nyxAdvStealthFirefox;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Server name (SNI) split across TCP packets on every connection'**
  String get nyxAdvStealthFrag;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'WARP as the automatic fallback when Mozilla is blocked'**
  String get nyxAdvStealthWarp;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Encrypted Client Hello stays automatic: used where the relay\'s name publishes a key; it cannot be forced'**
  String get nyxAdvStealthEch;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Public configs (sing-box)'**
  String get nyxAdvStealthPublic;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'The TLS handshake is split across TCP segments and TLS records (sing-box\'s fragment options), from the next connect'**
  String get nyxAdvStealthPublicFrag;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Left as they are'**
  String get nyxAdvStealthUnchanged;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Reality, Hysteria2, TUIC and WireGuard configs: they already hide their handshake or do not use TCP'**
  String get nyxAdvStealthUnchangedHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Stealth can make connections a little slower. Turning it off puts back your earlier TLS fragmentation and WARP settings.'**
  String get nyxAdvStealthNote;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Multi-Hop'**
  String get nyxAdvHop;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Chain two of your configs: entry → exit'**
  String get nyxAdvHopRowHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Your chains'**
  String get nyxAdvHopTitle;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Traffic goes to the entry server first, then to the exit server, then to the internet (sing-box dials the exit through the entry). The entry\'s operator does not see your destinations; the exit\'s does not see your address. Two hops are slower; automatic switching is off for a chain.'**
  String get nyxAdvHopHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'New chain'**
  String get nyxAdvHopNew;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Entry (first hop)'**
  String get nyxAdvHopEntry;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Exit (seen by websites)'**
  String get nyxAdvHopExit;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get nyxAdvHopName;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Add at least two configs first.'**
  String get nyxAdvHopNeedTwo;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'A Hysteria2 or TUIC exit needs an entry that carries UDP.'**
  String get nyxAdvHopUdpNote;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'The chain did not start.'**
  String get nyxAdvHopFailed;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Firefox 50GB chain'**
  String get nyxAdvHopFirefox;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Front hop already chains: with Public config, Mozilla is reached through a public config (two operators).'**
  String get nyxAdvHopFirefoxHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Chains are kept on this phone only. Multi-Hop hides who you are from each server; it does not make a public server trustworthy.'**
  String get nyxAdvHopNote;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Privacy report'**
  String get nyxAdvPrivacy;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Your traffic and who carries it, on this phone only'**
  String get nyxAdvPrivacyHint;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Traffic (counted on this phone)'**
  String get nyxAdvPrivacyTraffic;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'This session'**
  String get nyxAdvPrivacySession;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Public configs, through the tunnel today'**
  String get nyxAdvPrivacyPublicToday;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Public configs, direct today (Iranian sites)'**
  String get nyxAdvPrivacyDirectToday;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Public configs, through the tunnel this month'**
  String get nyxAdvPrivacyPublicMonth;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Firefox 50GB today'**
  String get nyxAdvPrivacyFirefoxToday;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Firefox 50GB, last 7 days'**
  String get nyxAdvPrivacyFirefoxWeek;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Who carries your traffic'**
  String get nyxAdvPrivacyWho;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Now: a public config ({server}), run by its unknown owner'**
  String nyxAdvPrivacyNowPublic(String server);

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Now: Firefox 50GB, Mozilla\'s VPN servers'**
  String get nyxAdvPrivacyNowFirefox;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Now: not connected'**
  String get nyxAdvPrivacyNowOff;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Firefox 50GB: Mozilla runs the servers and sees your traffic leave them (sites see Mozilla\'s address).'**
  String get nyxAdvPrivacyMozilla;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Public configs: whoever runs the server carries your traffic and can see where it goes. NyxonFX does not know them.'**
  String get nyxAdvPrivacyPublic;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'With WARP on, some connections go through Cloudflare.'**
  String get nyxAdvPrivacyWarp;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'What NyxonFX itself does'**
  String get nyxAdvPrivacyApp;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'No analytics, no ads, no NyxonFX account, no servers of its own.'**
  String get nyxAdvPrivacyNoAnalytics;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Logs, settings, accounts and these numbers stay on this phone. An error report leaves only when you share it.'**
  String get nyxAdvPrivacyLogs;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'It downloads, without any ID: its settings file and updates from GitHub, public config lists, and Mozilla\'s or Proton\'s pages when you sign in.'**
  String get nyxAdvPrivacyFetches;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'This report is built on this phone and sent nowhere.'**
  String get nyxAdvPrivacyThisReport;

  /// NyxonFX Advanced features
  ///
  /// In en, this message translates to:
  /// **'Numbers come from the app\'s own meters (Data Saver\'s meter for public configs, the core\'s counter for Firefox 50GB) and may differ from your operator\'s bill.'**
  String get nyxAdvPrivacyNote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'az',
    'bn',
    'en',
    'es',
    'fa',
    'fr',
    'hu',
    'id',
    'pt',
    'ru',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
