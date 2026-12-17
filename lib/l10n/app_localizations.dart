import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @bannerTitleLine1.
  ///
  /// In en, this message translates to:
  /// **'One Market.'**
  String get bannerTitleLine1;

  /// No description provided for @bannerTitleLine2.
  ///
  /// In en, this message translates to:
  /// **'Three Portals.'**
  String get bannerTitleLine2;

  /// No description provided for @bannerTitleLine3.
  ///
  /// In en, this message translates to:
  /// **'Infinite Possibilities.'**
  String get bannerTitleLine3;

  /// No description provided for @bannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Seamless access to all our platforms at your fingertips.'**
  String get bannerSubtitle;

  /// No description provided for @userIdLabel.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get userIdLabel;

  /// No description provided for @userIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your user id'**
  String get userIdHint;

  /// No description provided for @userIdRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your User ID'**
  String get userIdRequiredError;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @passwordMinLengthError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get passwordMinLengthError;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login Successful'**
  String get loginSuccess;

  /// No description provided for @newToMcd.
  ///
  /// In en, this message translates to:
  /// **'New to MCD?'**
  String get newToMcd;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get registerNow;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get needHelp;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @pkiAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Pki Authentication'**
  String get pkiAuthentication;

  /// No description provided for @pkiAuth.
  ///
  /// In en, this message translates to:
  /// **'PKI'**
  String get pkiAuth;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No worries. Enter your User ID and we\'ll send you instructions to reset your password.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @resetInstructionsNote.
  ///
  /// In en, this message translates to:
  /// **'We will send password reset instructions to your registered email address.'**
  String get resetInstructionsNote;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLink;

  /// No description provided for @resetInstructionsSent.
  ///
  /// In en, this message translates to:
  /// **'Reset instructions sent'**
  String get resetInstructionsSent;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @copyrightNotice.
  ///
  /// In en, this message translates to:
  /// **'© 2024 Muscat Clearing & Depository (S.A.O.C).\nAll rights reserved.'**
  String get copyrightNotice;

  /// No description provided for @registrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Registration Screen'**
  String get registrationTitle;

  /// No description provided for @instrumentName.
  ///
  /// In en, this message translates to:
  /// **'Instrument name'**
  String get instrumentName;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @enterUsername.
  ///
  /// In en, this message translates to:
  /// **'Enter username'**
  String get enterUsername;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enterEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter email address'**
  String get enterEmailAddress;

  /// No description provided for @formalLetter.
  ///
  /// In en, this message translates to:
  /// **'Formal Letter'**
  String get formalLetter;

  /// No description provided for @attachLetter.
  ///
  /// In en, this message translates to:
  /// **'Attach Letter'**
  String get attachLetter;

  /// No description provided for @reqNameAr.
  ///
  /// In en, this message translates to:
  /// **'Rep. Name in Arabic'**
  String get reqNameAr;

  /// No description provided for @reqNameArHint.
  ///
  /// In en, this message translates to:
  /// **'Enter Name in Arabic'**
  String get reqNameArHint;

  /// No description provided for @reqNameEn.
  ///
  /// In en, this message translates to:
  /// **'Rep. Name in English'**
  String get reqNameEn;

  /// No description provided for @reqNameEnHint.
  ///
  /// In en, this message translates to:
  /// **'Enter Name in English'**
  String get reqNameEnHint;

  /// No description provided for @commercialRegister.
  ///
  /// In en, this message translates to:
  /// **'Commercial Register'**
  String get commercialRegister;

  /// No description provided for @attachRegister.
  ///
  /// In en, this message translates to:
  /// **'Attach Register'**
  String get attachRegister;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @idCard.
  ///
  /// In en, this message translates to:
  /// **'Id Card'**
  String get idCard;

  /// No description provided for @idNo.
  ///
  /// In en, this message translates to:
  /// **'Id No'**
  String get idNo;

  /// No description provided for @idCardHint.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get idCardHint;

  /// No description provided for @idNoHint.
  ///
  /// In en, this message translates to:
  /// **'Enter Id No'**
  String get idNoHint;

  /// No description provided for @idType.
  ///
  /// In en, this message translates to:
  /// **'Id type'**
  String get idType;

  /// No description provided for @idTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Select ID type'**
  String get idTypeHint;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @alreadyHaveAnAcc.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAcc;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an Account'**
  String get createAccount;

  /// No description provided for @registerDescription.
  ///
  /// In en, this message translates to:
  /// **'Fill in the details below to register with MCD.'**
  String get registerDescription;

  /// No description provided for @pkiTitle.
  ///
  /// In en, this message translates to:
  /// **'PKI Authentication'**
  String get pkiTitle;

  /// No description provided for @pkiSubtitleLine1.
  ///
  /// In en, this message translates to:
  /// **'Access to the selected service requires authentication.'**
  String get pkiSubtitleLine1;

  /// No description provided for @pkiSubtitleLine2.
  ///
  /// In en, this message translates to:
  /// **'Please proceed by selecting one of the following options:'**
  String get pkiSubtitleLine2;

  /// No description provided for @registerIdCard.
  ///
  /// In en, this message translates to:
  /// **'Register with ID Card'**
  String get registerIdCard;

  /// No description provided for @registerIdDescription.
  ///
  /// In en, this message translates to:
  /// **'To use this login method you need civil ID, card and ID card reader.'**
  String get registerIdDescription;

  /// No description provided for @registerMbl.
  ///
  /// In en, this message translates to:
  /// **'Register with Mobile Identity'**
  String get registerMbl;

  /// No description provided for @registerMblDescription.
  ///
  /// In en, this message translates to:
  /// **'To use this login method you need PKI enabled SIM card.'**
  String get registerMblDescription;

  /// No description provided for @pkiRegister.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get pkiRegister;

  /// No description provided for @pkiSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get pkiSubmit;

  /// No description provided for @pkiPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Your phone number'**
  String get pkiPhoneHint;

  /// No description provided for @pkiMethodNote.
  ///
  /// In en, this message translates to:
  /// **'You can select the method that is easier and more convenient for you.'**
  String get pkiMethodNote;

  /// No description provided for @pkiBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get pkiBack;

  /// No description provided for @pkiContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get pkiContinue;

  /// No description provided for @ar.
  ///
  /// In en, this message translates to:
  /// **'AR'**
  String get ar;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'Arjun Reddy'**
  String get userName;

  /// No description provided for @totalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get totalBalance;

  /// No description provided for @balanceTrend.
  ///
  /// In en, this message translates to:
  /// **'▲ 2.4% this month'**
  String get balanceTrend;

  /// No description provided for @savingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Savings •••• 4821'**
  String get savingsAccount;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @request.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// No description provided for @payBills.
  ///
  /// In en, this message translates to:
  /// **'Pay Bills'**
  String get payBills;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @amazonShopping.
  ///
  /// In en, this message translates to:
  /// **'Amazon Shopping'**
  String get amazonShopping;

  /// No description provided for @todayTime.
  ///
  /// In en, this message translates to:
  /// **'Today, 11:20 AM'**
  String get todayTime;

  /// No description provided for @salaryCredit.
  ///
  /// In en, this message translates to:
  /// **'Salary Credit'**
  String get salaryCredit;

  /// No description provided for @dec1Time.
  ///
  /// In en, this message translates to:
  /// **'Dec 1, 9:00 AM'**
  String get dec1Time;

  /// No description provided for @netflixSubscription.
  ///
  /// In en, this message translates to:
  /// **'Netflix Subscription'**
  String get netflixSubscription;

  /// No description provided for @nov29Time.
  ///
  /// In en, this message translates to:
  /// **'Nov 29, 6:45 PM'**
  String get nov29Time;

  /// No description provided for @electricityBill.
  ///
  /// In en, this message translates to:
  /// **'Electricity Bill'**
  String get electricityBill;

  /// No description provided for @nov27Time.
  ///
  /// In en, this message translates to:
  /// **'Nov 27, 2:10 PM'**
  String get nov27Time;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get navCards;

  /// No description provided for @navAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navAnalytics;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
