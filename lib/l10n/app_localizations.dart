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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get noDataFound;

  /// No description provided for @thereIsErrorOccurs.
  ///
  /// In en, this message translates to:
  /// **'There is error occurs'**
  String get thereIsErrorOccurs;

  /// No description provided for @emptyOtpRequired.
  ///
  /// In en, this message translates to:
  /// **'Empty otp required'**
  String get emptyOtpRequired;

  /// No description provided for @passValidation.
  ///
  /// In en, this message translates to:
  /// **'Pass validation'**
  String get passValidation;

  /// No description provided for @nameValidation.
  ///
  /// In en, this message translates to:
  /// **'Name validation'**
  String get nameValidation;

  /// No description provided for @adTextValidation.
  ///
  /// In en, this message translates to:
  /// **'Ad text validation'**
  String get adTextValidation;

  /// No description provided for @passRequiredValidation.
  ///
  /// In en, this message translates to:
  /// **'Pass required validation'**
  String get passRequiredValidation;

  /// No description provided for @mailValidation.
  ///
  /// In en, this message translates to:
  /// **'Mail validation'**
  String get mailValidation;

  /// No description provided for @phoneValidation.
  ///
  /// In en, this message translates to:
  /// **'Phone validation'**
  String get phoneValidation;

  /// No description provided for @phoneValidationEmpty.
  ///
  /// In en, this message translates to:
  /// **'Phone validation Empty'**
  String get phoneValidationEmpty;

  /// No description provided for @confirmValidation.
  ///
  /// In en, this message translates to:
  /// **'Confirm validation'**
  String get confirmValidation;

  /// No description provided for @fillField.
  ///
  /// In en, this message translates to:
  /// **'Fill field'**
  String get fillField;

  /// No description provided for @operationFaild.
  ///
  /// In en, this message translates to:
  /// **'Operation faild'**
  String get operationFaild;

  /// No description provided for @intenetWeakness.
  ///
  /// In en, this message translates to:
  /// **'Intenet weakness'**
  String get intenetWeakness;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get serverError;

  /// No description provided for @checkInternet.
  ///
  /// In en, this message translates to:
  /// **'Check internet'**
  String get checkInternet;

  /// No description provided for @errorExeptionNoconnection.
  ///
  /// In en, this message translates to:
  /// **'Error exeption noconnection'**
  String get errorExeptionNoconnection;

  /// No description provided for @errorexeptionNointernetdesc.
  ///
  /// In en, this message translates to:
  /// **'Errorexeption nointernetdesc'**
  String get errorexeptionNointernetdesc;

  /// No description provided for @errorexceptionNotcontain.
  ///
  /// In en, this message translates to:
  /// **'Errorexception notcontain'**
  String get errorexceptionNotcontain;

  /// No description provided for @exceptionError.
  ///
  /// In en, this message translates to:
  /// **'Exception error'**
  String get exceptionError;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @photoLibrary.
  ///
  /// In en, this message translates to:
  /// **'Photo library'**
  String get photoLibrary;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @badRequest.
  ///
  /// In en, this message translates to:
  /// **'Bad request'**
  String get badRequest;

  /// No description provided for @unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized'**
  String get unauthorized;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFound;

  /// No description provided for @validatorUrl.
  ///
  /// In en, this message translates to:
  /// **'Validator url'**
  String get validatorUrl;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @welcomeOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Welcome onboarding'**
  String get welcomeOnboarding;

  /// No description provided for @onboardingDesc.
  ///
  /// In en, this message translates to:
  /// **'Onboarding desc'**
  String get onboardingDesc;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Curated Korean Skincare Just For You'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Discover 100% authentic Korean skincare tailored to your skin\'s unique needs.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Smart Skin Quiz & Routine Match'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Take our smart quiz to find your morning and evening routines designed for your goals.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Welcome Points & Fast Delivery'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Earn 100 loyalty points upon registration and enjoy fast delivery directly to your door.'**
  String get onboardingDesc3;

  /// No description provided for @startRoundz.
  ///
  /// In en, this message translates to:
  /// **'Start roundz'**
  String get startRoundz;

  /// No description provided for @onboardingFooterText1.
  ///
  /// In en, this message translates to:
  /// **'Onboarding footer text 1'**
  String get onboardingFooterText1;

  /// No description provided for @onboardingFooterText2.
  ///
  /// In en, this message translates to:
  /// **'Onboarding footer text 2'**
  String get onboardingFooterText2;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get accountSettings;

  /// No description provided for @enterMobilePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter mobile phone number'**
  String get enterMobilePhoneNumber;

  /// No description provided for @enterMobilePhoneNumberDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number desc'**
  String get enterMobilePhoneNumberDesc;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @checkYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Check your phone number'**
  String get checkYourPhoneNumber;

  /// No description provided for @phoneFormNumberDesc.
  ///
  /// In en, this message translates to:
  /// **'Phone form number desc'**
  String get phoneFormNumberDesc;

  /// No description provided for @dataLoginDesc.
  ///
  /// In en, this message translates to:
  /// **'Data login desc'**
  String get dataLoginDesc;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @verificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification title'**
  String get verificationTitle;

  /// No description provided for @weSentSmsCodeTo.
  ///
  /// In en, this message translates to:
  /// **'We sent sms code to'**
  String get weSentSmsCodeTo;

  /// No description provided for @didnotGetCode.
  ///
  /// In en, this message translates to:
  /// **'Didn’t get code'**
  String get didnotGetCode;

  /// No description provided for @resendNewCode.
  ///
  /// In en, this message translates to:
  /// **'Resend new code'**
  String get resendNewCode;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait'**
  String get pleaseWait;

  /// No description provided for @second.
  ///
  /// In en, this message translates to:
  /// **'Second'**
  String get second;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account information'**
  String get accountInformation;

  /// No description provided for @makeSureAllInformation.
  ///
  /// In en, this message translates to:
  /// **'Make sure all information'**
  String get makeSureAllInformation;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @selectNationality.
  ///
  /// In en, this message translates to:
  /// **'Select nationality'**
  String get selectNationality;

  /// No description provided for @searchByEmirate.
  ///
  /// In en, this message translates to:
  /// **'Search by emirate'**
  String get searchByEmirate;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @emirate.
  ///
  /// In en, this message translates to:
  /// **'Emirate'**
  String get emirate;

  /// No description provided for @selectEmirate.
  ///
  /// In en, this message translates to:
  /// **'Select emirate'**
  String get selectEmirate;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @referralCode.
  ///
  /// In en, this message translates to:
  /// **'Referral code'**
  String get referralCode;

  /// No description provided for @referralCodeDesc.
  ///
  /// In en, this message translates to:
  /// **'Referral code desc'**
  String get referralCodeDesc;

  /// No description provided for @referralCodeRefused.
  ///
  /// In en, this message translates to:
  /// **'Referral code refused'**
  String get referralCodeRefused;

  /// No description provided for @referralCodeAccept1.
  ///
  /// In en, this message translates to:
  /// **'Referral code accept 1'**
  String get referralCodeAccept1;

  /// No description provided for @referralCodeAccept2.
  ///
  /// In en, this message translates to:
  /// **'Referral code accept 2'**
  String get referralCodeAccept2;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @wrongDesc.
  ///
  /// In en, this message translates to:
  /// **'Wrong desc'**
  String get wrongDesc;

  /// No description provided for @pleaseWaitLoading.
  ///
  /// In en, this message translates to:
  /// **'Please wait loading'**
  String get pleaseWaitLoading;

  /// No description provided for @loadingDesc.
  ///
  /// In en, this message translates to:
  /// **'Loading desc'**
  String get loadingDesc;

  /// No description provided for @hiReadyStart.
  ///
  /// In en, this message translates to:
  /// **'Hi ready start'**
  String get hiReadyStart;

  /// No description provided for @joinFirstCircleEase.
  ///
  /// In en, this message translates to:
  /// **'Join first circle ease'**
  String get joinFirstCircleEase;

  /// No description provided for @youGotCredit.
  ///
  /// In en, this message translates to:
  /// **'You got credit'**
  String get youGotCredit;

  /// No description provided for @yourCircleReady.
  ///
  /// In en, this message translates to:
  /// **'Your circle ready'**
  String get yourCircleReady;

  /// No description provided for @yourCircleReadyProduction.
  ///
  /// In en, this message translates to:
  /// **'Your circle ready production'**
  String get yourCircleReadyProduction;

  /// No description provided for @yourCircleReadyDesc.
  ///
  /// In en, this message translates to:
  /// **'Your circle ready desc'**
  String get yourCircleReadyDesc;

  /// No description provided for @yourCircleReadyDescProduction.
  ///
  /// In en, this message translates to:
  /// **'Your circle ready desc production'**
  String get yourCircleReadyDescProduction;

  /// No description provided for @youGotDiscount.
  ///
  /// In en, this message translates to:
  /// **'You got discount'**
  String get youGotDiscount;

  /// No description provided for @circleSetupComplete.
  ///
  /// In en, this message translates to:
  /// **'Circle setup complete'**
  String get circleSetupComplete;

  /// No description provided for @yourCircleDetailsHaveSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your circle details have saved successfully'**
  String get yourCircleDetailsHaveSavedSuccessfully;

  /// No description provided for @incomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get incomplete;

  /// No description provided for @inviteFriendsAndEarn.
  ///
  /// In en, this message translates to:
  /// **'Invite friends and earn'**
  String get inviteFriendsAndEarn;

  /// No description provided for @eachFriendSendDiscount.
  ///
  /// In en, this message translates to:
  /// **'Each friend send discount'**
  String get eachFriendSendDiscount;

  /// No description provided for @signout.
  ///
  /// In en, this message translates to:
  /// **'Signout'**
  String get signout;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure'**
  String get areYouSure;

  /// No description provided for @logOutDesc.
  ///
  /// In en, this message translates to:
  /// **'Log out desc'**
  String get logOutDesc;

  /// No description provided for @signOutCapital.
  ///
  /// In en, this message translates to:
  /// **'Sign out capital'**
  String get signOutCapital;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @howMuchDoYouWant.
  ///
  /// In en, this message translates to:
  /// **'How much do you want'**
  String get howMuchDoYouWant;

  /// No description provided for @chooseFrom4000To120000Aed.
  ///
  /// In en, this message translates to:
  /// **'Choose from 4000 to 120000 aed'**
  String get chooseFrom4000To120000Aed;

  /// No description provided for @chooseTheClosestAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose the closest amount'**
  String get chooseTheClosestAmount;

  /// No description provided for @chooseDuration.
  ///
  /// In en, this message translates to:
  /// **'Choose duration'**
  String get chooseDuration;

  /// No description provided for @whatDurationDoYouWantToJoin.
  ///
  /// In en, this message translates to:
  /// **'What duration do you want to join'**
  String get whatDurationDoYouWantToJoin;

  /// No description provided for @aedMonth.
  ///
  /// In en, this message translates to:
  /// **'Aed month'**
  String get aedMonth;

  /// No description provided for @amountNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Amount not available'**
  String get amountNotAvailable;

  /// No description provided for @yourFirstStepWithRoundz.
  ///
  /// In en, this message translates to:
  /// **'Your first step with Roundz'**
  String get yourFirstStepWithRoundz;

  /// No description provided for @stepCircleDesc.
  ///
  /// In en, this message translates to:
  /// **'Step circle desc'**
  String get stepCircleDesc;

  /// No description provided for @getStartedNow.
  ///
  /// In en, this message translates to:
  /// **'Get started now'**
  String get getStartedNow;

  /// No description provided for @chooseTheAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose the amount'**
  String get chooseTheAmount;

  /// No description provided for @selectValueFitsPlans.
  ///
  /// In en, this message translates to:
  /// **'Select value fits plans'**
  String get selectValueFitsPlans;

  /// No description provided for @chooseTheDuration.
  ///
  /// In en, this message translates to:
  /// **'Choose the duration'**
  String get chooseTheDuration;

  /// No description provided for @pickPeriodWorksBestYou.
  ///
  /// In en, this message translates to:
  /// **'Pick period works best you'**
  String get pickPeriodWorksBestYou;

  /// No description provided for @chooseYourTurn.
  ///
  /// In en, this message translates to:
  /// **'Choose your turn'**
  String get chooseYourTurn;

  /// No description provided for @decideWhenWantReceivePayout.
  ///
  /// In en, this message translates to:
  /// **'Decide when want receive payout'**
  String get decideWhenWantReceivePayout;

  /// No description provided for @confirmAndInviteFriends.
  ///
  /// In en, this message translates to:
  /// **'Confirm and invite friends'**
  String get confirmAndInviteFriends;

  /// No description provided for @reserveYourSpotLaunchApplication.
  ///
  /// In en, this message translates to:
  /// **'Reserve your spot launch application'**
  String get reserveYourSpotLaunchApplication;

  /// No description provided for @circleSummary.
  ///
  /// In en, this message translates to:
  /// **'Circle summary'**
  String get circleSummary;

  /// No description provided for @trackYourRoundzDetails.
  ///
  /// In en, this message translates to:
  /// **'Track your roundz details'**
  String get trackYourRoundzDetails;

  /// No description provided for @moreThanUsersChecking.
  ///
  /// In en, this message translates to:
  /// **'More than users checking'**
  String get moreThanUsersChecking;

  /// No description provided for @enterInviteCodeGetDiscount.
  ///
  /// In en, this message translates to:
  /// **'Enter invite code get discount'**
  String get enterInviteCodeGetDiscount;

  /// No description provided for @enterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter code'**
  String get enterCode;

  /// No description provided for @circleDetails.
  ///
  /// In en, this message translates to:
  /// **'Circle details'**
  String get circleDetails;

  /// No description provided for @circlePaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'Circle payment details'**
  String get circlePaymentDetails;

  /// No description provided for @totalCircle.
  ///
  /// In en, this message translates to:
  /// **'Total circle'**
  String get totalCircle;

  /// No description provided for @cashback.
  ///
  /// In en, this message translates to:
  /// **'Cashback'**
  String get cashback;

  /// No description provided for @monthlyInstallment.
  ///
  /// In en, this message translates to:
  /// **'Monthly installment'**
  String get monthlyInstallment;

  /// No description provided for @totalPayout.
  ///
  /// In en, this message translates to:
  /// **'Total payout'**
  String get totalPayout;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @yourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn'**
  String get yourTurn;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// No description provided for @chooseYourSlot.
  ///
  /// In en, this message translates to:
  /// **'Choose your slot'**
  String get chooseYourSlot;

  /// No description provided for @chooseYourTurnToReceiveMonthlyPayment.
  ///
  /// In en, this message translates to:
  /// **'Choose your turn to receive monthly payment'**
  String get chooseYourTurnToReceiveMonthlyPayment;

  /// No description provided for @firstSlots.
  ///
  /// In en, this message translates to:
  /// **'First slots'**
  String get firstSlots;

  /// No description provided for @middleSlots.
  ///
  /// In en, this message translates to:
  /// **'Middle slots'**
  String get middleSlots;

  /// No description provided for @lastSlots.
  ///
  /// In en, this message translates to:
  /// **'Last slots'**
  String get lastSlots;

  /// No description provided for @purposeAssociation.
  ///
  /// In en, this message translates to:
  /// **'Purpose association'**
  String get purposeAssociation;

  /// No description provided for @cycleInformation.
  ///
  /// In en, this message translates to:
  /// **'Cycle information'**
  String get cycleInformation;

  /// No description provided for @financialGoals.
  ///
  /// In en, this message translates to:
  /// **'Financial goals'**
  String get financialGoals;

  /// No description provided for @healthGoals.
  ///
  /// In en, this message translates to:
  /// **'Health goals'**
  String get healthGoals;

  /// No description provided for @educationalGoals.
  ///
  /// In en, this message translates to:
  /// **'Educational goals'**
  String get educationalGoals;

  /// No description provided for @lifestyleGoals.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle goals'**
  String get lifestyleGoals;

  /// No description provided for @buyHouse.
  ///
  /// In en, this message translates to:
  /// **'Buy house'**
  String get buyHouse;

  /// No description provided for @buyNewCar.
  ///
  /// In en, this message translates to:
  /// **'Buy new car'**
  String get buyNewCar;

  /// No description provided for @payOffDebts.
  ///
  /// In en, this message translates to:
  /// **'Pay off debts'**
  String get payOffDebts;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get saving;

  /// No description provided for @investment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get investment;

  /// No description provided for @marriage.
  ///
  /// In en, this message translates to:
  /// **'Marriage'**
  String get marriage;

  /// No description provided for @specialAccasion.
  ///
  /// In en, this message translates to:
  /// **'Special occasion'**
  String get specialAccasion;

  /// No description provided for @furnishHome.
  ///
  /// In en, this message translates to:
  /// **'Furnish home'**
  String get furnishHome;

  /// No description provided for @renovation.
  ///
  /// In en, this message translates to:
  /// **'Renovation'**
  String get renovation;

  /// No description provided for @universityTuition.
  ///
  /// In en, this message translates to:
  /// **'University tuition'**
  String get universityTuition;

  /// No description provided for @schoolFees.
  ///
  /// In en, this message translates to:
  /// **'School fees'**
  String get schoolFees;

  /// No description provided for @courses.
  ///
  /// In en, this message translates to:
  /// **'Courses'**
  String get courses;

  /// No description provided for @healthInsurance.
  ///
  /// In en, this message translates to:
  /// **'Health insurance'**
  String get healthInsurance;

  /// No description provided for @healthcare.
  ///
  /// In en, this message translates to:
  /// **'Healthcare'**
  String get healthcare;

  /// No description provided for @hajjUmrah.
  ///
  /// In en, this message translates to:
  /// **'Hajj umrah'**
  String get hajjUmrah;

  /// No description provided for @travel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get travel;

  /// No description provided for @buyElectronics.
  ///
  /// In en, this message translates to:
  /// **'Buy electronics'**
  String get buyElectronics;

  /// No description provided for @dailyExpenses.
  ///
  /// In en, this message translates to:
  /// **'Daily expenses'**
  String get dailyExpenses;

  /// No description provided for @joinedCircleBefore.
  ///
  /// In en, this message translates to:
  /// **'Joined circle before'**
  String get joinedCircleBefore;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @howManyCirclesYouJoined.
  ///
  /// In en, this message translates to:
  /// **'How many circles you joined'**
  String get howManyCirclesYouJoined;

  /// No description provided for @oneCirclePerYear.
  ///
  /// In en, this message translates to:
  /// **'One circle per year'**
  String get oneCirclePerYear;

  /// No description provided for @twoCirclePerYear.
  ///
  /// In en, this message translates to:
  /// **'Two circle per year'**
  String get twoCirclePerYear;

  /// No description provided for @moreThanTwoCirclesPerYear.
  ///
  /// In en, this message translates to:
  /// **'More than two circles per year'**
  String get moreThanTwoCirclesPerYear;

  /// No description provided for @notParticipatingCurrently.
  ///
  /// In en, this message translates to:
  /// **'Not participating currently'**
  String get notParticipatingCurrently;

  /// No description provided for @confirmJoin.
  ///
  /// In en, this message translates to:
  /// **'Confirm join'**
  String get confirmJoin;

  /// No description provided for @creditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get creditCard;

  /// No description provided for @bankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get bankTransfer;

  /// No description provided for @payLater.
  ///
  /// In en, this message translates to:
  /// **'Pay later'**
  String get payLater;

  /// No description provided for @familyGoals.
  ///
  /// In en, this message translates to:
  /// **'Family goals'**
  String get familyGoals;

  /// No description provided for @preferredPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Preferred payment method'**
  String get preferredPaymentMethod;

  /// No description provided for @youGotDiscountMsg1.
  ///
  /// In en, this message translates to:
  /// **'You got discount msg 1'**
  String get youGotDiscountMsg1;

  /// No description provided for @youGotDiscountMsg2.
  ///
  /// In en, this message translates to:
  /// **'You got discount msg 2'**
  String get youGotDiscountMsg2;

  /// No description provided for @goalsValidation.
  ///
  /// In en, this message translates to:
  /// **'Goals validation'**
  String get goalsValidation;

  /// No description provided for @inviteEarnUpToAED400.
  ///
  /// In en, this message translates to:
  /// **'Invite earn up to aed 400'**
  String get inviteEarnUpToAED400;

  /// No description provided for @getAED40ForEachFriendYouInvite1.
  ///
  /// In en, this message translates to:
  /// **'Get aed 40 for each friend you invite 1'**
  String get getAED40ForEachFriendYouInvite1;

  /// No description provided for @getAED40ForEachFriendYouInvite2.
  ///
  /// In en, this message translates to:
  /// **'Get aed 40 for each friend you invite 2'**
  String get getAED40ForEachFriendYouInvite2;

  /// No description provided for @getAED40ForEachFriendYouInvite3.
  ///
  /// In en, this message translates to:
  /// **'Get aed 40 for each friend you invite 3'**
  String get getAED40ForEachFriendYouInvite3;

  /// No description provided for @totalEarned.
  ///
  /// In en, this message translates to:
  /// **'Total earned'**
  String get totalEarned;

  /// No description provided for @referFriendsStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step1 title'**
  String get referFriendsStep1Title;

  /// No description provided for @referFriendsStep1Desc.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step1 desc'**
  String get referFriendsStep1Desc;

  /// No description provided for @referFriendsStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step2 title'**
  String get referFriendsStep2Title;

  /// No description provided for @referFriendsStep2Desc1.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step2 desc 1'**
  String get referFriendsStep2Desc1;

  /// No description provided for @referFriendsStep2Desc2.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step2 desc 2'**
  String get referFriendsStep2Desc2;

  /// No description provided for @referFriendsStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step3 title'**
  String get referFriendsStep3Title;

  /// No description provided for @referFriendsStep3Desc1.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step3 desc 1'**
  String get referFriendsStep3Desc1;

  /// No description provided for @referFriendsStep3Desc2.
  ///
  /// In en, this message translates to:
  /// **'Refer friends step3 desc 2'**
  String get referFriendsStep3Desc2;

  /// No description provided for @shareYourInvite.
  ///
  /// In en, this message translates to:
  /// **'Share your invite'**
  String get shareYourInvite;

  /// No description provided for @copyTheCode.
  ///
  /// In en, this message translates to:
  /// **'Copy the code'**
  String get copyTheCode;

  /// No description provided for @copiedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Copied successfully'**
  String get copiedSuccessfully;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @shareInvitationMsg1.
  ///
  /// In en, this message translates to:
  /// **'Share invitation msg 1'**
  String get shareInvitationMsg1;

  /// No description provided for @shareInvitationMsg2.
  ///
  /// In en, this message translates to:
  /// **'Share invitation msg 2'**
  String get shareInvitationMsg2;

  /// No description provided for @shareInvitationMsg3.
  ///
  /// In en, this message translates to:
  /// **'Share invitation msg 3'**
  String get shareInvitationMsg3;

  /// No description provided for @shareInvitationMsg4.
  ///
  /// In en, this message translates to:
  /// **'Share invitation msg 4'**
  String get shareInvitationMsg4;

  /// No description provided for @shareInvitationMsg5.
  ///
  /// In en, this message translates to:
  /// **'Share invitation msg 5'**
  String get shareInvitationMsg5;

  /// No description provided for @minimumAmountFundMsg.
  ///
  /// In en, this message translates to:
  /// **'Minimum amount fund msg'**
  String get minimumAmountFundMsg;

  /// No description provided for @maximumAmountFundMsg.
  ///
  /// In en, this message translates to:
  /// **'Maximum amount fund msg'**
  String get maximumAmountFundMsg;

  /// No description provided for @emailValidationMsg.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get emailValidationMsg;

  /// No description provided for @noInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet title'**
  String get noInternetTitle;

  /// No description provided for @noInternetDesc.
  ///
  /// In en, this message translates to:
  /// **'No internet desc'**
  String get noInternetDesc;

  /// No description provided for @upgraderTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrader title'**
  String get upgraderTitle;

  /// No description provided for @upgraderDesc.
  ///
  /// In en, this message translates to:
  /// **'Upgrader desc'**
  String get upgraderDesc;

  /// No description provided for @upgraderTitleBtn.
  ///
  /// In en, this message translates to:
  /// **'Upgrader title btn'**
  String get upgraderTitleBtn;

  /// No description provided for @agree.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get agree;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsOfUse;

  /// No description provided for @byAcceptingThe.
  ///
  /// In en, this message translates to:
  /// **'By accepting the'**
  String get byAcceptingThe;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get termsAndConditions;

  /// No description provided for @youAllowYourDataTerms.
  ///
  /// In en, this message translates to:
  /// **'You allow your data terms'**
  String get youAllowYourDataTerms;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @friendDiscount.
  ///
  /// In en, this message translates to:
  /// **'Friend discount'**
  String get friendDiscount;

  /// No description provided for @logOutOnHomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Log out on home desc'**
  String get logOutOnHomeDesc;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @comingSoonProduction.
  ///
  /// In en, this message translates to:
  /// **'Coming soon production'**
  String get comingSoonProduction;

  /// No description provided for @howCanWeHelpYouToday.
  ///
  /// In en, this message translates to:
  /// **'How can we help you today'**
  String get howCanWeHelpYouToday;

  /// No description provided for @mostCommonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Most common questions'**
  String get mostCommonQuestions;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get frequentlyAskedQuestions;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @aboutTheApp.
  ///
  /// In en, this message translates to:
  /// **'About the app'**
  String get aboutTheApp;

  /// No description provided for @aboutRoundz.
  ///
  /// In en, this message translates to:
  /// **'About roundz'**
  String get aboutRoundz;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get helpCenter;

  /// No description provided for @getInTouch.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get getInTouch;

  /// No description provided for @chooseTheBestWayToContactUs.
  ///
  /// In en, this message translates to:
  /// **'Choose the best way to contact us'**
  String get chooseTheBestWayToContactUs;

  /// No description provided for @wadimaYourDigitalAssistant.
  ///
  /// In en, this message translates to:
  /// **'Wadima your digital assistant'**
  String get wadimaYourDigitalAssistant;

  /// No description provided for @howCanIHelpYouToday.
  ///
  /// In en, this message translates to:
  /// **'How can i help you today'**
  String get howCanIHelpYouToday;

  /// No description provided for @reachUsViaWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Reach us via whatsApp'**
  String get reachUsViaWhatsApp;

  /// No description provided for @contactUsByEmail.
  ///
  /// In en, this message translates to:
  /// **'Contact us by email'**
  String get contactUsByEmail;

  /// No description provided for @forFastestResponse.
  ///
  /// In en, this message translates to:
  /// **'For fastest response'**
  String get forFastestResponse;

  /// No description provided for @contactUss.
  ///
  /// In en, this message translates to:
  /// **'Contact uss'**
  String get contactUss;

  /// No description provided for @comingSooon.
  ///
  /// In en, this message translates to:
  /// **'Coming sooon'**
  String get comingSooon;

  /// No description provided for @doYouNeedMoreHelp.
  ///
  /// In en, this message translates to:
  /// **'Do you need more help'**
  String get doYouNeedMoreHelp;

  /// No description provided for @helpful.
  ///
  /// In en, this message translates to:
  /// **'Helpful'**
  String get helpful;

  /// No description provided for @notHelpful.
  ///
  /// In en, this message translates to:
  /// **'Not helpful'**
  String get notHelpful;

  /// No description provided for @helpfulMsg.
  ///
  /// In en, this message translates to:
  /// **'Helpful msg'**
  String get helpfulMsg;

  /// No description provided for @notHelpfulMsg.
  ///
  /// In en, this message translates to:
  /// **'Not helpful msg'**
  String get notHelpfulMsg;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help support'**
  String get helpSupport;

  /// No description provided for @issueDescription.
  ///
  /// In en, this message translates to:
  /// **'Issue description'**
  String get issueDescription;

  /// No description provided for @writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here'**
  String get writeYourMessageHere;

  /// No description provided for @pleaseContactUsByEmail.
  ///
  /// In en, this message translates to:
  /// **'Please contact us by email'**
  String get pleaseContactUsByEmail;

  /// No description provided for @sendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get sendRequest;

  /// No description provided for @weUsuallyReplyWithInAnHour.
  ///
  /// In en, this message translates to:
  /// **'We usually reply with in an hour'**
  String get weUsuallyReplyWithInAnHour;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @sendSuccess.
  ///
  /// In en, this message translates to:
  /// **'Send success'**
  String get sendSuccess;

  /// No description provided for @onBoardingHeader.
  ///
  /// In en, this message translates to:
  /// **'On boarding header'**
  String get onBoardingHeader;

  /// No description provided for @onBoardingHeaderProduction.
  ///
  /// In en, this message translates to:
  /// **'On boarding header production'**
  String get onBoardingHeaderProduction;

  /// No description provided for @onBoardingHeader2.
  ///
  /// In en, this message translates to:
  /// **'On boarding header2'**
  String get onBoardingHeader2;

  /// No description provided for @onBoardingHeader2Production.
  ///
  /// In en, this message translates to:
  /// **'On boarding header2 production'**
  String get onBoardingHeader2Production;

  /// No description provided for @selectSlotsInfo.
  ///
  /// In en, this message translates to:
  /// **'Select slots info'**
  String get selectSlotsInfo;

  /// No description provided for @referralCodeDiscount.
  ///
  /// In en, this message translates to:
  /// **'Referral code discount'**
  String get referralCodeDiscount;

  /// No description provided for @activeDiscount.
  ///
  /// In en, this message translates to:
  /// **'Active discount'**
  String get activeDiscount;

  /// No description provided for @amountDiscountSummary.
  ///
  /// In en, this message translates to:
  /// **'Amount discount summary'**
  String get amountDiscountSummary;

  /// No description provided for @preRegistrationDiscount.
  ///
  /// In en, this message translates to:
  /// **'Pre registration discount'**
  String get preRegistrationDiscount;

  /// No description provided for @preRegistrationDiscountSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre registration discount sub title'**
  String get preRegistrationDiscountSubTitle;

  /// No description provided for @expectedPayment.
  ///
  /// In en, this message translates to:
  /// **'Expected payment'**
  String get expectedPayment;

  /// No description provided for @payoutAmount.
  ///
  /// In en, this message translates to:
  /// **'Payout amount'**
  String get payoutAmount;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Settings desc'**
  String get settingsDesc;

  /// No description provided for @myCircle.
  ///
  /// In en, this message translates to:
  /// **'My circle'**
  String get myCircle;

  /// No description provided for @myCircleDesc.
  ///
  /// In en, this message translates to:
  /// **'My circle desc'**
  String get myCircleDesc;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General settings'**
  String get generalSettings;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get personalDetails;

  /// No description provided for @personalDetailsDesc.
  ///
  /// In en, this message translates to:
  /// **'Personal details desc'**
  String get personalDetailsDesc;

  /// No description provided for @languageAndPreferences.
  ///
  /// In en, this message translates to:
  /// **'Language and preferences'**
  String get languageAndPreferences;

  /// No description provided for @languageAndPreferencesDesc.
  ///
  /// In en, this message translates to:
  /// **'Language and preferences desc'**
  String get languageAndPreferencesDesc;

  /// No description provided for @helpAndNotes.
  ///
  /// In en, this message translates to:
  /// **'Help and notes'**
  String get helpAndNotes;

  /// No description provided for @supportAndHelp.
  ///
  /// In en, this message translates to:
  /// **'Support and help'**
  String get supportAndHelp;

  /// No description provided for @supportAndHelpDesc.
  ///
  /// In en, this message translates to:
  /// **'Support and help desc'**
  String get supportAndHelpDesc;

  /// No description provided for @contactUssDesc.
  ///
  /// In en, this message translates to:
  /// **'Contact uss desc'**
  String get contactUssDesc;

  /// No description provided for @joinOurCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join our community'**
  String get joinOurCommunity;

  /// No description provided for @followUsOnTwitter.
  ///
  /// In en, this message translates to:
  /// **'Follow us on twitter'**
  String get followUsOnTwitter;

  /// No description provided for @followUsOnInstagram.
  ///
  /// In en, this message translates to:
  /// **'Follow us on instagram'**
  String get followUsOnInstagram;

  /// No description provided for @followUsOnThreads.
  ///
  /// In en, this message translates to:
  /// **'Follow us on threads'**
  String get followUsOnThreads;

  /// No description provided for @followUsOnFacebook.
  ///
  /// In en, this message translates to:
  /// **'Follow us on facebook'**
  String get followUsOnFacebook;

  /// No description provided for @followUsOnLinkedin.
  ///
  /// In en, this message translates to:
  /// **'Follow us on linkedin'**
  String get followUsOnLinkedin;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get aboutUs;

  /// No description provided for @aboutUsDesc.
  ///
  /// In en, this message translates to:
  /// **'About us desc'**
  String get aboutUsDesc;

  /// No description provided for @versionNumber.
  ///
  /// In en, this message translates to:
  /// **'Version number'**
  String get versionNumber;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get dangerZone;

  /// No description provided for @dangerZoneDesc.
  ///
  /// In en, this message translates to:
  /// **'Danger zone desc'**
  String get dangerZoneDesc;

  /// No description provided for @deleteRoundzAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account'**
  String get deleteRoundzAccount;

  /// No description provided for @deleteRoundzAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account title'**
  String get deleteRoundzAccountTitle;

  /// No description provided for @deleteRoundzAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account desc'**
  String get deleteRoundzAccountDesc;

  /// No description provided for @deleteRoundzAccountBeforeContinue.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account before continue'**
  String get deleteRoundzAccountBeforeContinue;

  /// No description provided for @deleteRoundzAccount1.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account 1'**
  String get deleteRoundzAccount1;

  /// No description provided for @deleteRoundzAccount2.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account 2'**
  String get deleteRoundzAccount2;

  /// No description provided for @deleteRoundzAccount3.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account 3'**
  String get deleteRoundzAccount3;

  /// No description provided for @deleteRoundzAccount4.
  ///
  /// In en, this message translates to:
  /// **'Delete roundz account 4'**
  String get deleteRoundzAccount4;

  /// No description provided for @understandAccountDeletionIsPermanent.
  ///
  /// In en, this message translates to:
  /// **'Understand account deletion is permanent'**
  String get understandAccountDeletionIsPermanent;

  /// No description provided for @areYouSureYouWantToDeleteYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get areYouSureYouWantToDeleteYourAccount;

  /// No description provided for @yesContinue.
  ///
  /// In en, this message translates to:
  /// **'Yes continue'**
  String get yesContinue;

  /// No description provided for @weAreSorryToSeeYouGo.
  ///
  /// In en, this message translates to:
  /// **'We are sorry to see you go'**
  String get weAreSorryToSeeYouGo;

  /// No description provided for @toHelpUsImproveOurServices.
  ///
  /// In en, this message translates to:
  /// **'To help us improve our services'**
  String get toHelpUsImproveOurServices;

  /// No description provided for @closeAccount.
  ///
  /// In en, this message translates to:
  /// **'Close account'**
  String get closeAccount;

  /// No description provided for @quickSecurityCheck.
  ///
  /// In en, this message translates to:
  /// **'Quick security check'**
  String get quickSecurityCheck;

  /// No description provided for @thisHelpUsProtectYourAccount.
  ///
  /// In en, this message translates to:
  /// **'This help us protect your account'**
  String get thisHelpUsProtectYourAccount;

  /// No description provided for @getAText.
  ///
  /// In en, this message translates to:
  /// **'Get a text'**
  String get getAText;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @byContinuingYouConfirmAuthorizedToUseThisNumber.
  ///
  /// In en, this message translates to:
  /// **'By continuing you confirm authorized to use this number'**
  String get byContinuingYouConfirmAuthorizedToUseThisNumber;

  /// No description provided for @soThisIsIt.
  ///
  /// In en, this message translates to:
  /// **'So this is it'**
  String get soThisIsIt;

  /// No description provided for @yourAccountHasBeenSuccessfullyDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account has been successfully deleted'**
  String get yourAccountHasBeenSuccessfullyDeleted;

  /// No description provided for @thankYouSoMuchForOurWonderfulTimeTogether.
  ///
  /// In en, this message translates to:
  /// **'Thank you so much for our wonderful time together'**
  String get thankYouSoMuchForOurWonderfulTimeTogether;

  /// No description provided for @youCanNowSafelyQuitTheApp.
  ///
  /// In en, this message translates to:
  /// **'You can now safely quit the app'**
  String get youCanNowSafelyQuitTheApp;

  /// No description provided for @noteValidation.
  ///
  /// In en, this message translates to:
  /// **'Note validation'**
  String get noteValidation;

  /// No description provided for @needChangesNow.
  ///
  /// In en, this message translates to:
  /// **'Need changes now'**
  String get needChangesNow;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @circleStatus.
  ///
  /// In en, this message translates to:
  /// **'Circle status'**
  String get circleStatus;

  /// No description provided for @circleStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Circle status desc'**
  String get circleStatusDesc;

  /// No description provided for @circleRegistered.
  ///
  /// In en, this message translates to:
  /// **'Circle registered'**
  String get circleRegistered;

  /// No description provided for @noFinancialCommitmentBeforeLaunch.
  ///
  /// In en, this message translates to:
  /// **'No financial commitment before launch'**
  String get noFinancialCommitmentBeforeLaunch;

  /// No description provided for @circleRegisteredDesc.
  ///
  /// In en, this message translates to:
  /// **'Circle registered desc'**
  String get circleRegisteredDesc;

  /// No description provided for @discountActivated.
  ///
  /// In en, this message translates to:
  /// **'Discount activated'**
  String get discountActivated;

  /// No description provided for @discountActivatedDesc.
  ///
  /// In en, this message translates to:
  /// **'Discount activated desc'**
  String get discountActivatedDesc;

  /// No description provided for @waitingForPlatformLaunch.
  ///
  /// In en, this message translates to:
  /// **'Waiting for platform launch'**
  String get waitingForPlatformLaunch;

  /// No description provided for @waitingForPlatformLaunchDesc.
  ///
  /// In en, this message translates to:
  /// **'Waiting for platform launch desc'**
  String get waitingForPlatformLaunchDesc;

  /// No description provided for @waitingForPlatformLaunchDescProduction.
  ///
  /// In en, this message translates to:
  /// **'Waiting for platform launch desc production'**
  String get waitingForPlatformLaunchDescProduction;

  /// No description provided for @confirmAndStartYourFirstCircle.
  ///
  /// In en, this message translates to:
  /// **'Confirm and start your first circle'**
  String get confirmAndStartYourFirstCircle;

  /// No description provided for @confirmAndStartYourFirstCircleDesc.
  ///
  /// In en, this message translates to:
  /// **'Confirm and start your first circle desc'**
  String get confirmAndStartYourFirstCircleDesc;

  /// No description provided for @reviewCircleDetails.
  ///
  /// In en, this message translates to:
  /// **'Review circle details'**
  String get reviewCircleDetails;

  /// No description provided for @payoutAmountText.
  ///
  /// In en, this message translates to:
  /// **'Payout amount text'**
  String get payoutAmountText;

  /// No description provided for @welcomeDiscountForYourFirstSavingsGroup.
  ///
  /// In en, this message translates to:
  /// **'Welcome discount for your first savings group'**
  String get welcomeDiscountForYourFirstSavingsGroup;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @payoutDate.
  ///
  /// In en, this message translates to:
  /// **'Payout date'**
  String get payoutDate;

  /// No description provided for @notSetYet.
  ///
  /// In en, this message translates to:
  /// **'Not set yet'**
  String get notSetYet;

  /// No description provided for @weWillNotifyYouAsSoonAsTheAppStarts.
  ///
  /// In en, this message translates to:
  /// **'We will notify you as soon as the app starts'**
  String get weWillNotifyYouAsSoonAsTheAppStarts;

  /// No description provided for @weWillNotifyYouAsSoonAsTheAppStartsProduction.
  ///
  /// In en, this message translates to:
  /// **'We will notify you as soon as the app starts production'**
  String get weWillNotifyYouAsSoonAsTheAppStartsProduction;

  /// No description provided for @myCircleTitle.
  ///
  /// In en, this message translates to:
  /// **'My circle title'**
  String get myCircleTitle;

  /// No description provided for @myCircleDescc.
  ///
  /// In en, this message translates to:
  /// **'My circle descc'**
  String get myCircleDescc;

  /// No description provided for @circleSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Circle summary desc'**
  String get circleSummaryDesc;

  /// No description provided for @firstTurn.
  ///
  /// In en, this message translates to:
  /// **'First turn'**
  String get firstTurn;

  /// No description provided for @lastTurn.
  ///
  /// In en, this message translates to:
  /// **'Last turn'**
  String get lastTurn;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @writeYourNoteHereOptional.
  ///
  /// In en, this message translates to:
  /// **'Write your note here optional'**
  String get writeYourNoteHereOptional;

  /// No description provided for @reasonIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Reason is required'**
  String get reasonIsRequired;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInformation;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @pleaseContactSupportIfWantUpdateInformationCannotBeEdited.
  ///
  /// In en, this message translates to:
  /// **'Please contact support if want update information cannot be edited'**
  String get pleaseContactSupportIfWantUpdateInformationCannotBeEdited;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @appLanguageDesc.
  ///
  /// In en, this message translates to:
  /// **'App language desc'**
  String get appLanguageDesc;

  /// No description provided for @notificationsSettings.
  ///
  /// In en, this message translates to:
  /// **'Notifications settings'**
  String get notificationsSettings;

  /// No description provided for @inAppNotifications.
  ///
  /// In en, this message translates to:
  /// **'In app notifications'**
  String get inAppNotifications;

  /// No description provided for @inAppNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'In app notifications desc'**
  String get inAppNotificationsDesc;

  /// No description provided for @yesContinueWithDeletion.
  ///
  /// In en, this message translates to:
  /// **'Yes continue with deletion'**
  String get yesContinueWithDeletion;

  /// No description provided for @continueAccountDeletion.
  ///
  /// In en, this message translates to:
  /// **'Continue account deletion'**
  String get continueAccountDeletion;

  /// No description provided for @sendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get sendVerificationCode;

  /// No description provided for @confirmDeletion.
  ///
  /// In en, this message translates to:
  /// **'Confirm deletion'**
  String get confirmDeletion;

  /// No description provided for @amountMustBeMultipleOf1000Msg.
  ///
  /// In en, this message translates to:
  /// **'Amount must be multiple of 1000 msg'**
  String get amountMustBeMultipleOf1000Msg;

  /// No description provided for @whyIsDataAccuracyImportant.
  ///
  /// In en, this message translates to:
  /// **'Why is data accuracy important'**
  String get whyIsDataAccuracyImportant;

  /// No description provided for @realDetailsExactlyAsTheyAppearOnYourNational.
  ///
  /// In en, this message translates to:
  /// **'Real details exactly as they appear on your national'**
  String get realDetailsExactlyAsTheyAppearOnYourNational;

  /// No description provided for @realDetailsExactlyAsTheyAppearOnYourNational1.
  ///
  /// In en, this message translates to:
  /// **'Real details exactly as they appear on your national 1'**
  String get realDetailsExactlyAsTheyAppearOnYourNational1;

  /// No description provided for @realDetailsExactlyAsTheyAppearOnYourNational2.
  ///
  /// In en, this message translates to:
  /// **'Real details exactly as they appear on your national 2'**
  String get realDetailsExactlyAsTheyAppearOnYourNational2;

  /// No description provided for @realDetailsExactlyAsTheyAppearOnYourNational3.
  ///
  /// In en, this message translates to:
  /// **'Real details exactly as they appear on your national 3'**
  String get realDetailsExactlyAsTheyAppearOnYourNational3;

  /// No description provided for @dashboardSettingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Dashboard settings account'**
  String get dashboardSettingsAccount;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help'**
  String get needHelp;

  /// No description provided for @needHelpDesc.
  ///
  /// In en, this message translates to:
  /// **'Need help desc'**
  String get needHelpDesc;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get contactSupport;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @exceptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Exception title'**
  String get exceptionTitle;

  /// No description provided for @exceptionDesc.
  ///
  /// In en, this message translates to:
  /// **'Exception desc'**
  String get exceptionDesc;

  /// No description provided for @accountAccessRestricted.
  ///
  /// In en, this message translates to:
  /// **'Account access restricted'**
  String get accountAccessRestricted;

  /// No description provided for @accountAccessRestrictedDesc.
  ///
  /// In en, this message translates to:
  /// **'Account access restricted desc'**
  String get accountAccessRestrictedDesc;

  /// No description provided for @netReceiptAfterDeductingTheCircleInstallment.
  ///
  /// In en, this message translates to:
  /// **'Net receipt after deducting the circle installment'**
  String get netReceiptAfterDeductingTheCircleInstallment;

  /// No description provided for @sendInviteCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Send invite card title'**
  String get sendInviteCardTitle;

  /// No description provided for @sendInviteCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Send invite card desc'**
  String get sendInviteCardDesc;

  /// No description provided for @sendInvite.
  ///
  /// In en, this message translates to:
  /// **'Send invite'**
  String get sendInvite;

  /// No description provided for @myRewards.
  ///
  /// In en, this message translates to:
  /// **'My rewards'**
  String get myRewards;

  /// No description provided for @myRewardsDesc.
  ///
  /// In en, this message translates to:
  /// **'My rewards desc'**
  String get myRewardsDesc;

  /// No description provided for @leaveTheCircle.
  ///
  /// In en, this message translates to:
  /// **'Leave the circle'**
  String get leaveTheCircle;

  /// No description provided for @sorryYouLeftTheCircle.
  ///
  /// In en, this message translates to:
  /// **'Sorry you left the circle'**
  String get sorryYouLeftTheCircle;

  /// No description provided for @exitCircleConfirmedDesc.
  ///
  /// In en, this message translates to:
  /// **'Exit circle confirmed desc'**
  String get exitCircleConfirmedDesc;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goToHome;

  /// No description provided for @joinNewCircle.
  ///
  /// In en, this message translates to:
  /// **'Join new circle'**
  String get joinNewCircle;

  /// No description provided for @youAreNotInAnyCircle.
  ///
  /// In en, this message translates to:
  /// **'You are not in any circle'**
  String get youAreNotInAnyCircle;

  /// No description provided for @noCircleTitle.
  ///
  /// In en, this message translates to:
  /// **'No circle title'**
  String get noCircleTitle;

  /// No description provided for @noCircleDesc.
  ///
  /// In en, this message translates to:
  /// **'No circle desc'**
  String get noCircleDesc;

  /// No description provided for @uaeLaunchRibbonText.
  ///
  /// In en, this message translates to:
  /// **'Uae launch ribbon text'**
  String get uaeLaunchRibbonText;

  /// No description provided for @uaeLaunchTitle.
  ///
  /// In en, this message translates to:
  /// **'Uae launch title'**
  String get uaeLaunchTitle;

  /// No description provided for @uaeLaunchDesc.
  ///
  /// In en, this message translates to:
  /// **'Uae launch desc'**
  String get uaeLaunchDesc;

  /// No description provided for @uaeLaunchJoinWaitlist.
  ///
  /// In en, this message translates to:
  /// **'Uae launch join waitlist'**
  String get uaeLaunchJoinWaitlist;

  /// No description provided for @uaeLaunchCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Uae launch check status'**
  String get uaeLaunchCheckStatus;

  /// No description provided for @uaeLaunchDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Uae launch disclaimer'**
  String get uaeLaunchDisclaimer;

  /// No description provided for @noActiveCirclesYet.
  ///
  /// In en, this message translates to:
  /// **'No active circles yet'**
  String get noActiveCirclesYet;

  /// No description provided for @platformInDevelopmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform in development title'**
  String get platformInDevelopmentTitle;

  /// No description provided for @platformInDevelopmentDesc.
  ///
  /// In en, this message translates to:
  /// **'Platform in development desc'**
  String get platformInDevelopmentDesc;

  /// No description provided for @platformInDevelopmentFollowAccount.
  ///
  /// In en, this message translates to:
  /// **'Platform in development follow account'**
  String get platformInDevelopmentFollowAccount;

  /// No description provided for @platformInDevelopmentDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Platform in development disclaimer'**
  String get platformInDevelopmentDisclaimer;

  /// No description provided for @authAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get authAccount;

  /// No description provided for @authWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to KCODE'**
  String get authWelcomeTitle;

  /// No description provided for @authWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how to sign in or create an account.'**
  String get authWelcomeSubtitle;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignIn;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get authSignUp;

  /// No description provided for @authSignUpSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get authSignUpSubmit;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get authEmailHint;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'••••••••'**
  String get authPasswordHint;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authRememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get authRememberMe;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authVerificationNote.
  ///
  /// In en, this message translates to:
  /// **'We will send a verification code to your email'**
  String get authVerificationNote;

  /// No description provided for @authOrContinueWith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get authOrContinueWith;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authRegisterWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Google'**
  String get authRegisterWithGoogle;

  /// No description provided for @authOrGuestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Or continue as a guest without creating an account'**
  String get authOrGuestSubtitle;

  /// No description provided for @authContinueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get authContinueAsGuest;

  /// No description provided for @authNeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get authNeedHelp;

  /// No description provided for @authContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get authContactUs;

  /// No description provided for @authFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get authFullNameLabel;

  /// No description provided for @authFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sara Ahmed'**
  String get authFullNameHint;

  /// No description provided for @authPhoneOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number (Optional)'**
  String get authPhoneOptionalLabel;

  /// No description provided for @authPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'9XXX XXXX'**
  String get authPhoneHint;

  /// No description provided for @authSkinTypeOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Skin Type (Optional)'**
  String get authSkinTypeOptionalLabel;

  /// No description provided for @authSkinTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your skin type to personalize routine...'**
  String get authSkinTypeHint;

  /// No description provided for @skinTypeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get skinTypeNormal;

  /// No description provided for @skinTypeDry.
  ///
  /// In en, this message translates to:
  /// **'Dry'**
  String get skinTypeDry;

  /// No description provided for @skinTypeOily.
  ///
  /// In en, this message translates to:
  /// **'Oily'**
  String get skinTypeOily;

  /// No description provided for @skinTypeCombination.
  ///
  /// In en, this message translates to:
  /// **'Combination'**
  String get skinTypeCombination;

  /// No description provided for @skinTypeSensitive.
  ///
  /// In en, this message translates to:
  /// **'Sensitive'**
  String get skinTypeSensitive;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get navCategories;

  /// No description provided for @navWishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get navWishlist;

  /// No description provided for @navCart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get navCart;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navProfile;

  /// No description provided for @homeAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'Free shipping on orders over 20 OMR | 100% Original Products'**
  String get homeAnnouncement;

  /// No description provided for @homeSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search for product, brand or skin type...'**
  String get homeSearchPlaceholder;

  /// No description provided for @homeHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Discover Your Perfect Skincare Routine'**
  String get homeHeroTitle;

  /// No description provided for @homeHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Answer a few simple questions and we will match the best products for your skin'**
  String get homeHeroSubtitle;

  /// No description provided for @homeStartQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start Skin Analysis'**
  String get homeStartQuiz;

  /// No description provided for @homeShopNow.
  ///
  /// In en, this message translates to:
  /// **'Browse All Products'**
  String get homeShopNow;

  /// No description provided for @homeBestSellers.
  ///
  /// In en, this message translates to:
  /// **'Best Sellers'**
  String get homeBestSellers;

  /// No description provided for @homeBestSellersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Most popular products loved by our customers'**
  String get homeBestSellersSubtitle;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get homeViewAll;

  /// No description provided for @homeViewAllProducts.
  ///
  /// In en, this message translates to:
  /// **'View All Products'**
  String get homeViewAllProducts;

  /// No description provided for @homeAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get homeAddToCart;

  /// No description provided for @homeShopByCategory.
  ///
  /// In en, this message translates to:
  /// **'Shop by Category'**
  String get homeShopByCategory;

  /// No description provided for @homeShopByCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what fits your daily skin needs'**
  String get homeShopByCategorySubtitle;

  /// No description provided for @homeSpecialOffer.
  ///
  /// In en, this message translates to:
  /// **'Special Offers & Discounts'**
  String get homeSpecialOffer;

  /// No description provided for @homeSpecialOfferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Up to 30% off on Korean skincare sets'**
  String get homeSpecialOfferSubtitle;

  /// No description provided for @homeShopOffers.
  ///
  /// In en, this message translates to:
  /// **'Shop Offers'**
  String get homeShopOffers;

  /// No description provided for @homeTopBrands.
  ///
  /// In en, this message translates to:
  /// **'Top Brands'**
  String get homeTopBrands;

  /// No description provided for @homeTopBrandsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The best verified Korean and global brands'**
  String get homeTopBrandsSubtitle;

  /// No description provided for @homeWhyChooseUs.
  ///
  /// In en, this message translates to:
  /// **'Why KCODE?'**
  String get homeWhyChooseUs;

  /// No description provided for @homeOriginalProducts.
  ///
  /// In en, this message translates to:
  /// **'100% Original Products'**
  String get homeOriginalProducts;

  /// No description provided for @homeOriginalProductsDesc.
  ///
  /// In en, this message translates to:
  /// **'Imported directly from certified manufacturers'**
  String get homeOriginalProductsDesc;

  /// No description provided for @homeFastDelivery.
  ///
  /// In en, this message translates to:
  /// **'Fast & Safe Delivery'**
  String get homeFastDelivery;

  /// No description provided for @homeFastDeliveryDesc.
  ///
  /// In en, this message translates to:
  /// **'Delivery across all regions within 24-48 hours'**
  String get homeFastDeliveryDesc;

  /// No description provided for @homeFreeConsultation.
  ///
  /// In en, this message translates to:
  /// **'Free Consultations'**
  String get homeFreeConsultation;

  /// No description provided for @homeFreeConsultationDesc.
  ///
  /// In en, this message translates to:
  /// **'Specialized team to guide your routine'**
  String get homeFreeConsultationDesc;

  /// No description provided for @homeSecurePayment.
  ///
  /// In en, this message translates to:
  /// **'Secure & Diverse Payment'**
  String get homeSecurePayment;

  /// No description provided for @homeSecurePaymentDesc.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery and credit cards'**
  String get homeSecurePaymentDesc;

  /// No description provided for @homeCustomerSatisfaction.
  ///
  /// In en, this message translates to:
  /// **'Customer Satisfaction'**
  String get homeCustomerSatisfaction;

  /// No description provided for @homeCustomerSatisfactionRate.
  ///
  /// In en, this message translates to:
  /// **'98%'**
  String get homeCustomerSatisfactionRate;

  /// No description provided for @homeCustomerSatisfactionDesc.
  ///
  /// In en, this message translates to:
  /// **'Customer satisfaction rate after 2 weeks'**
  String get homeCustomerSatisfactionDesc;

  /// No description provided for @homeFaqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get homeFaqTitle;

  /// No description provided for @homeFaqSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything you need to know about our products and services'**
  String get homeFaqSubtitle;

  /// No description provided for @homeFaq1Q.
  ///
  /// In en, this message translates to:
  /// **'How do I know which products suit my skin type?'**
  String get homeFaq1Q;

  /// No description provided for @homeFaq1A.
  ///
  /// In en, this message translates to:
  /// **'You can take our quick skin test on the app to get tailored recommendations, or contact our team for free advice.'**
  String get homeFaq1A;

  /// No description provided for @homeFaq2Q.
  ///
  /// In en, this message translates to:
  /// **'Are all products 100% original and guaranteed?'**
  String get homeFaq2Q;

  /// No description provided for @homeFaq2A.
  ///
  /// In en, this message translates to:
  /// **'Yes absolutely, all our products are directly imported from South Korea and official distributors.'**
  String get homeFaq2A;

  /// No description provided for @homeFaq3Q.
  ///
  /// In en, this message translates to:
  /// **'How long does shipping and delivery take?'**
  String get homeFaq3Q;

  /// No description provided for @homeFaq3A.
  ///
  /// In en, this message translates to:
  /// **'Orders are delivered within 24 to 48 hours.'**
  String get homeFaq3A;

  /// No description provided for @homeFaq4Q.
  ///
  /// In en, this message translates to:
  /// **'What is the return and exchange policy?'**
  String get homeFaq4Q;

  /// No description provided for @homeFaq4A.
  ///
  /// In en, this message translates to:
  /// **'We offer hassle-free return or exchange for unopened products within 14 days of receipt.'**
  String get homeFaq4A;

  /// No description provided for @homeSubscribeNewsletter.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Our Newsletter'**
  String get homeSubscribeNewsletter;

  /// No description provided for @homeNewsletterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get 10% off your first order and the latest beauty tips'**
  String get homeNewsletterSubtitle;

  /// No description provided for @homeEmailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get homeEmailPlaceholder;

  /// No description provided for @homeSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get homeSubscribe;

  /// No description provided for @homeFooterAbout.
  ///
  /// In en, this message translates to:
  /// **'KCODE is your trusted destination for Korean skincare and natural beauty.'**
  String get homeFooterAbout;

  /// No description provided for @homeAllRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'All rights reserved © KCODE 2026'**
  String get homeAllRightsReserved;

  /// No description provided for @currencyOmr.
  ///
  /// In en, this message translates to:
  /// **'OMR'**
  String get currencyOmr;

  /// No description provided for @categoryCleansers.
  ///
  /// In en, this message translates to:
  /// **'Cleansers'**
  String get categoryCleansers;

  /// No description provided for @categoryToners.
  ///
  /// In en, this message translates to:
  /// **'Toners'**
  String get categoryToners;

  /// No description provided for @categorySerums.
  ///
  /// In en, this message translates to:
  /// **'Serums'**
  String get categorySerums;

  /// No description provided for @categoryMoisturizers.
  ///
  /// In en, this message translates to:
  /// **'Moisturizers'**
  String get categoryMoisturizers;

  /// No description provided for @categorySunscreens.
  ///
  /// In en, this message translates to:
  /// **'Sunscreens'**
  String get categorySunscreens;

  /// No description provided for @categoryMasks.
  ///
  /// In en, this message translates to:
  /// **'Masks'**
  String get categoryMasks;

  /// No description provided for @categoryEyeCare.
  ///
  /// In en, this message translates to:
  /// **'Eye Care'**
  String get categoryEyeCare;

  /// No description provided for @categoryExfoliators.
  ///
  /// In en, this message translates to:
  /// **'Exfoliators'**
  String get categoryExfoliators;

  /// No description provided for @otpVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get otpVerificationTitle;

  /// No description provided for @otpVerificationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit verification code sent to'**
  String get otpVerificationSubtitle;

  /// No description provided for @otpVerifySubmit.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get otpVerifySubmit;

  /// No description provided for @otpDidntReceive.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive code?'**
  String get otpDidntReceive;

  /// No description provided for @otpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get otpResend;

  /// No description provided for @otpResendSuccess.
  ///
  /// In en, this message translates to:
  /// **'Verification code resent successfully'**
  String get otpResendSuccess;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully'**
  String get loginSuccess;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully, please verify with OTP'**
  String get registerSuccess;

  /// No description provided for @passwordValidationMsg.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters and include an uppercase letter'**
  String get passwordValidationMsg;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @nameValidationMsg.
  ///
  /// In en, this message translates to:
  /// **'Please enter full name (at least 3 characters)'**
  String get nameValidationMsg;

  /// No description provided for @phoneValidationMsg.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get phoneValidationMsg;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingStart;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get profileTitle;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEdit;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get profileLogout;

  /// No description provided for @profileLogoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get profileLogoutConfirmTitle;

  /// No description provided for @profileLogoutConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your account?'**
  String get profileLogoutConfirmDesc;

  /// No description provided for @profileLogoutCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profileLogoutCancel;

  /// No description provided for @profileChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get profileChangePhoto;

  /// No description provided for @profileChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get profileChooseFromGallery;

  /// No description provided for @profileTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get profileTakePhoto;

  /// No description provided for @profilePoints.
  ///
  /// In en, this message translates to:
  /// **'KCODE Points'**
  String get profilePoints;

  /// No description provided for @profilePointsDesc.
  ///
  /// In en, this message translates to:
  /// **'Redeem your points for exclusive discounts'**
  String get profilePointsDesc;

  /// No description provided for @profileSkinType.
  ///
  /// In en, this message translates to:
  /// **'Skin Type'**
  String get profileSkinType;

  /// No description provided for @profileBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get profileBirthDate;

  /// No description provided for @profilePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get profilePhone;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get profileEmail;

  /// No description provided for @profileNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get profileNotSpecified;

  /// No description provided for @profileSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileSavedSuccessfully;

  /// No description provided for @profilePhotoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated successfully'**
  String get profilePhotoUpdated;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get profileSave;

  /// No description provided for @seeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get seeMore;

  /// No description provided for @seeLess.
  ///
  /// In en, this message translates to:
  /// **'See less'**
  String get seeLess;

  /// No description provided for @productsFilter.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get productsFilter;

  /// No description provided for @productsSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get productsSort;

  /// No description provided for @productsApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get productsApply;

  /// No description provided for @productsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get productsReset;

  /// No description provided for @productsPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get productsPriceRange;

  /// No description provided for @productsMinPrice.
  ///
  /// In en, this message translates to:
  /// **'Min Price'**
  String get productsMinPrice;

  /// No description provided for @productsMaxPrice.
  ///
  /// In en, this message translates to:
  /// **'Max Price'**
  String get productsMaxPrice;

  /// No description provided for @productsRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get productsRating;

  /// No description provided for @productsBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get productsBrand;

  /// No description provided for @productsAllBrands.
  ///
  /// In en, this message translates to:
  /// **'All Brands'**
  String get productsAllBrands;

  /// No description provided for @productsAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get productsAny;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewest;

  /// No description provided for @sortPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Price: Low to High'**
  String get sortPriceLow;

  /// No description provided for @sortPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: High to Low'**
  String get sortPriceHigh;

  /// No description provided for @sortTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top Rated'**
  String get sortTopRated;

  /// No description provided for @productsDiscoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover the care you\'re looking for, by product type and skin need.'**
  String get productsDiscoverSubtitle;

  /// No description provided for @productsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @productsFilterDrawerTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter Products'**
  String get productsFilterDrawerTitle;

  /// No description provided for @productsFilterProductType.
  ///
  /// In en, this message translates to:
  /// **'Product Type'**
  String get productsFilterProductType;

  /// No description provided for @productsFilterSkinType.
  ///
  /// In en, this message translates to:
  /// **'Skin Type'**
  String get productsFilterSkinType;

  /// No description provided for @productsFilterSensitivity.
  ///
  /// In en, this message translates to:
  /// **'Skin Sensitivity'**
  String get productsFilterSensitivity;

  /// No description provided for @productsFilterSensitiveOnly.
  ///
  /// In en, this message translates to:
  /// **'Suitable for sensitive skin'**
  String get productsFilterSensitiveOnly;

  /// No description provided for @productsFilterBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get productsFilterBrand;

  /// No description provided for @productsClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get productsClearFilters;

  /// No description provided for @productsShowResults.
  ///
  /// In en, this message translates to:
  /// **'Show Results'**
  String get productsShowResults;

  /// No description provided for @productsClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get productsClearAll;

  /// No description provided for @productsFilterPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Price (OMR)'**
  String get productsFilterPriceTitle;

  /// No description provided for @productsFilterPriceUnder80.
  ///
  /// In en, this message translates to:
  /// **'Under 80 OMR'**
  String get productsFilterPriceUnder80;

  /// No description provided for @productsFilterPrice80To120.
  ///
  /// In en, this message translates to:
  /// **'80 - 120 OMR'**
  String get productsFilterPrice80To120;

  /// No description provided for @productsFilterPrice120To150.
  ///
  /// In en, this message translates to:
  /// **'120 - 150 OMR'**
  String get productsFilterPrice120To150;

  /// No description provided for @productsFilterPriceAbove150.
  ///
  /// In en, this message translates to:
  /// **'Above 150 OMR'**
  String get productsFilterPriceAbove150;

  /// No description provided for @productsFilterPriceFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get productsFilterPriceFrom;

  /// No description provided for @productsFilterPriceTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get productsFilterPriceTo;

  /// No description provided for @productsFilterPriceApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get productsFilterPriceApply;

  /// No description provided for @homeCuratedRoutinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Carefully Selected Routines'**
  String get homeCuratedRoutinesTitle;

  /// No description provided for @homeCuratedRoutinesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We reviewed every product\'s formula, ingredients, usage, and skin suitability, then grouped the most complementary products into clear routines.'**
  String get homeCuratedRoutinesSubtitle;

  /// No description provided for @homeMenRoutinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Men\'s Routines'**
  String get homeMenRoutinesTitle;

  /// No description provided for @homeMenRoutinesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the care closest to your face\'s needs, with lightweight products and simple steps.'**
  String get homeMenRoutinesSubtitle;

  /// No description provided for @homeExploreRoutine.
  ///
  /// In en, this message translates to:
  /// **'Explore Routine'**
  String get homeExploreRoutine;

  /// No description provided for @homeBrowseAllRoutines.
  ///
  /// In en, this message translates to:
  /// **'Browse All Routines'**
  String get homeBrowseAllRoutines;

  /// No description provided for @homeSkinTypesLabel.
  ///
  /// In en, this message translates to:
  /// **'Skin types:'**
  String get homeSkinTypesLabel;

  /// No description provided for @homeMorningLabel.
  ///
  /// In en, this message translates to:
  /// **'Morning:'**
  String get homeMorningLabel;

  /// No description provided for @homeEveningLabel.
  ///
  /// In en, this message translates to:
  /// **'Evening:'**
  String get homeEveningLabel;

  /// No description provided for @routineStepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Routine Steps'**
  String get routineStepsLabel;

  /// No description provided for @routineBenefitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Key Benefits'**
  String get routineBenefitsLabel;

  /// No description provided for @pdpInStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get pdpInStock;

  /// No description provided for @pdpOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get pdpOutOfStock;

  /// No description provided for @pdpSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get pdpSize;

  /// No description provided for @pdpTexture.
  ///
  /// In en, this message translates to:
  /// **'Texture'**
  String get pdpTexture;

  /// No description provided for @pdpFragrance.
  ///
  /// In en, this message translates to:
  /// **'Fragrance'**
  String get pdpFragrance;

  /// No description provided for @pdpOrigin.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get pdpOrigin;

  /// No description provided for @pdpBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get pdpBarcode;

  /// No description provided for @pdpSku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get pdpSku;

  /// No description provided for @pdpSuitableForSkin.
  ///
  /// In en, this message translates to:
  /// **'Suitable Skin Types'**
  String get pdpSuitableForSkin;

  /// No description provided for @pdpConcerns.
  ///
  /// In en, this message translates to:
  /// **'Targeted Concerns'**
  String get pdpConcerns;

  /// No description provided for @pdpWhyKcode.
  ///
  /// In en, this message translates to:
  /// **'Why KCODE Recommends It'**
  String get pdpWhyKcode;

  /// No description provided for @pdpKeyBenefits.
  ///
  /// In en, this message translates to:
  /// **'Key Formula Benefits'**
  String get pdpKeyBenefits;

  /// No description provided for @pdpSensitiveGuidance.
  ///
  /// In en, this message translates to:
  /// **'Sensitive Skin Guidance'**
  String get pdpSensitiveGuidance;

  /// No description provided for @pdpHowToUse.
  ///
  /// In en, this message translates to:
  /// **'How to Use'**
  String get pdpHowToUse;

  /// No description provided for @pdpIngredients.
  ///
  /// In en, this message translates to:
  /// **'Full Ingredients'**
  String get pdpIngredients;

  /// No description provided for @pdpSpecifications.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get pdpSpecifications;

  /// No description provided for @pdpFaqs.
  ///
  /// In en, this message translates to:
  /// **'Product FAQs'**
  String get pdpFaqs;

  /// No description provided for @pdpReviews.
  ///
  /// In en, this message translates to:
  /// **'Customer Reviews'**
  String get pdpReviews;

  /// No description provided for @pdpNoReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet for this product.'**
  String get pdpNoReviewsYet;

  /// No description provided for @pdpComplementaryRoutine.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Routine'**
  String get pdpComplementaryRoutine;

  /// No description provided for @pdpSimilarProducts.
  ///
  /// In en, this message translates to:
  /// **'Similar Products'**
  String get pdpSimilarProducts;

  /// No description provided for @pdpAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get pdpAddToCart;

  /// No description provided for @pdpAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'Added to cart'**
  String get pdpAddedToCart;

  /// No description provided for @pdpSoldCount.
  ///
  /// In en, this message translates to:
  /// **'{count} sold'**
  String pdpSoldCount(Object count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
