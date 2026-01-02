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
    Locale('en')
  ];

  /// No description provided for @special.
  ///
  /// In en, this message translates to:
  /// **'Special'**
  String get special;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **' Offers'**
  String get offers;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @our.
  ///
  /// In en, this message translates to:
  /// **'Our'**
  String get our;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @aFleetThatMeet.
  ///
  /// In en, this message translates to:
  /// **'A fleet that meets'**
  String get aFleetThatMeet;

  /// No description provided for @yourNeeds.
  ///
  /// In en, this message translates to:
  /// **'Your needs'**
  String get yourNeeds;

  /// No description provided for @yourDream.
  ///
  /// In en, this message translates to:
  /// **'Your dream'**
  String get yourDream;

  /// No description provided for @cars.
  ///
  /// In en, this message translates to:
  /// **'Cars'**
  String get cars;

  /// No description provided for @exploreMoreVehicles.
  ///
  /// In en, this message translates to:
  /// **'Explore More Vehicles'**
  String get exploreMoreVehicles;

  /// No description provided for @car.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get car;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @individualLease.
  ///
  /// In en, this message translates to:
  /// **'Individual\nLease'**
  String get individualLease;

  /// No description provided for @corporateLease.
  ///
  /// In en, this message translates to:
  /// **'Corporate\nLease'**
  String get corporateLease;

  /// No description provided for @roadsideAssistance.
  ///
  /// In en, this message translates to:
  /// **'Roadside\nAssistance'**
  String get roadsideAssistance;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookings;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @enquireNow.
  ///
  /// In en, this message translates to:
  /// **'Enquire Now'**
  String get enquireNow;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @specialOffers.
  ///
  /// In en, this message translates to:
  /// **'Special Offers'**
  String get specialOffers;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @callUsNow.
  ///
  /// In en, this message translates to:
  /// **'Call Us Now'**
  String get callUsNow;

  /// No description provided for @callNowBtn.
  ///
  /// In en, this message translates to:
  /// **'Call Now'**
  String get callNowBtn;

  /// No description provided for @callDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Click the button to call Autorent Car Rental Service. Our team will assist you with your enquiry right away.'**
  String get callDialogMessage;

  /// No description provided for @callUs.
  ///
  /// In en, this message translates to:
  /// **'Call Us'**
  String get callUs;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @rateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate Us'**
  String get rateUs;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get email;

  /// No description provided for @notVerified.
  ///
  /// In en, this message translates to:
  /// **'not verified'**
  String get notVerified;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @pleaseLoginMsg.
  ///
  /// In en, this message translates to:
  /// **'Please login to avail our services'**
  String get pleaseLoginMsg;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signInYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign In to your account'**
  String get signInYourAccount;

  /// No description provided for @startJourneyAutorent.
  ///
  /// In en, this message translates to:
  /// **'Start your journey with autorent!'**
  String get startJourneyAutorent;

  /// No description provided for @email_cap.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email_cap;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enter_register_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter your registered email'**
  String get enter_register_email;

  /// No description provided for @enter_login_password.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get enter_login_password;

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

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get dontHaveAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing In'**
  String get signingIn;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Your Password?'**
  String get forgotYourPassword;

  /// No description provided for @forgotPasswordMsg.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry! just enter your registered email below and submit. We will send password reset link on your email address.'**
  String get forgotPasswordMsg;

  /// No description provided for @forgotErrorMsg.
  ///
  /// In en, this message translates to:
  /// **'Please enter your valid registered email'**
  String get forgotErrorMsg;

  /// No description provided for @sendingOtp.
  ///
  /// In en, this message translates to:
  /// **'Sending OTP'**
  String get sendingOtp;

  /// No description provided for @sendOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Send OTP Code'**
  String get sendOtpCode;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @phoneNo.
  ///
  /// In en, this message translates to:
  /// **'Phone No.'**
  String get phoneNo;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @searchCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Search Country Code'**
  String get searchCountryCode;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @iAgreeTo.
  ///
  /// In en, this message translates to:
  /// **'I agree to '**
  String get iAgreeTo;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @ofAutorent.
  ///
  /// In en, this message translates to:
  /// **'of Autorent.'**
  String get ofAutorent;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @enter_first_name.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get enter_first_name;

  /// No description provided for @enter_last_name.
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get enter_last_name;

  /// No description provided for @enter_valid_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email'**
  String get enter_valid_email;

  /// No description provided for @minPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Please enter password of minimum 8 characters'**
  String get minPasswordError;

  /// No description provided for @passwordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Password does not matched'**
  String get passwordNotMatch;

  /// No description provided for @pleaseAgreeTerms.
  ///
  /// In en, this message translates to:
  /// **'Please agree to terms and conditions'**
  String get pleaseAgreeTerms;

  /// No description provided for @signingUp.
  ///
  /// In en, this message translates to:
  /// **'Signing Up'**
  String get signingUp;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @country_cap.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country_cap;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @yourMessage.
  ///
  /// In en, this message translates to:
  /// **'Your Message'**
  String get yourMessage;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @enterNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get enterNameError;

  /// No description provided for @enterValidEmailError.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email'**
  String get enterValidEmailError;

  /// No description provided for @enterValidPhoneError.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid phone'**
  String get enterValidPhoneError;

  /// No description provided for @enterAddressError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address'**
  String get enterAddressError;

  /// No description provided for @enterSubjectError.
  ///
  /// In en, this message translates to:
  /// **'Please enter subject'**
  String get enterSubjectError;

  /// No description provided for @submittingForm.
  ///
  /// In en, this message translates to:
  /// **'Submitting Form'**
  String get submittingForm;

  /// No description provided for @enterMessageError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your message'**
  String get enterMessageError;

  /// No description provided for @formSubmitSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Form Submitted Successfully!'**
  String get formSubmitSuccessfully;

  /// No description provided for @contactFormMsg.
  ///
  /// In en, this message translates to:
  /// **'Our agent will contact you soon on your provided email and phone numbers.'**
  String get contactFormMsg;

  /// No description provided for @thankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get thankYou;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get sendMessage;

  /// No description provided for @yourFeedbackValuableUs.
  ///
  /// In en, this message translates to:
  /// **'Your Feedback is Valuable to Us'**
  String get yourFeedbackValuableUs;

  /// No description provided for @yourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Your Feedback'**
  String get yourFeedback;

  /// No description provided for @enterFeedbackError.
  ///
  /// In en, this message translates to:
  /// **'Please write your feedback'**
  String get enterFeedbackError;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait...'**
  String get pleaseWait;

  /// No description provided for @feedbackMsg.
  ///
  /// In en, this message translates to:
  /// **'Your feedback has been received! Thank you for helping us improve.'**
  String get feedbackMsg;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send Feedback'**
  String get sendFeedback;

  /// No description provided for @confirmSignOut.
  ///
  /// In en, this message translates to:
  /// **'Confirm Sign Out'**
  String get confirmSignOut;

  /// No description provided for @signOutMsg.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out? You may lose any unsaved changes or progress. Please make sure to save your work before proceeding.'**
  String get signOutMsg;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @profileDetails.
  ///
  /// In en, this message translates to:
  /// **'Profile Details'**
  String get profileDetails;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// No description provided for @residentialInformation.
  ///
  /// In en, this message translates to:
  /// **'Resident Information'**
  String get residentialInformation;

  /// No description provided for @drivingInformation.
  ///
  /// In en, this message translates to:
  /// **'Driving Information'**
  String get drivingInformation;

  /// No description provided for @passportInformation.
  ///
  /// In en, this message translates to:
  /// **'Passport Information'**
  String get passportInformation;

  /// No description provided for @completeYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your Profile'**
  String get completeYourProfile;

  /// No description provided for @profileCompleted.
  ///
  /// In en, this message translates to:
  /// **'Profile Completed'**
  String get profileCompleted;

  /// No description provided for @completeProfileMsg.
  ///
  /// In en, this message translates to:
  /// **'By completing your profile, It will be easier for you to approve your car rental booking requests.'**
  String get completeProfileMsg;

  /// No description provided for @profileCompletedMsg.
  ///
  /// In en, this message translates to:
  /// **'Congratulations, Your profile is complete. You can now rent a car.'**
  String get profileCompletedMsg;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password Updated!'**
  String get passwordUpdated;

  /// No description provided for @updatePersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Update Personal Information'**
  String get updatePersonalInformation;

  /// No description provided for @fistNameEmptyError.
  ///
  /// In en, this message translates to:
  /// **'First Name should not be empty'**
  String get fistNameEmptyError;

  /// No description provided for @lastNameEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Last Name should not be empty'**
  String get lastNameEmptyError;

  /// No description provided for @phoneEmptyValidError.
  ///
  /// In en, this message translates to:
  /// **'Phone should not be empty and must be valid'**
  String get phoneEmptyValidError;

  /// No description provided for @updateInformation.
  ///
  /// In en, this message translates to:
  /// **'Update Information'**
  String get updateInformation;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @residentialIdNumber.
  ///
  /// In en, this message translates to:
  /// **'Resident ID Number'**
  String get residentialIdNumber;

  /// No description provided for @idNo.
  ///
  /// In en, this message translates to:
  /// **'ID No.'**
  String get idNo;

  /// No description provided for @residentialCountry.
  ///
  /// In en, this message translates to:
  /// **'Resident Country'**
  String get residentialCountry;

  /// No description provided for @n_a.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get n_a;

  /// No description provided for @residentialExpiry.
  ///
  /// In en, this message translates to:
  /// **'Resident Expiry'**
  String get residentialExpiry;

  /// No description provided for @expiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get expiryDate;

  /// No description provided for @residentialDocument.
  ///
  /// In en, this message translates to:
  /// **'Resident Document'**
  String get residentialDocument;

  /// No description provided for @docDownloadSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Document download successfully'**
  String get docDownloadSuccessfully;

  /// No description provided for @somethingWrongTryLater.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, please try again later'**
  String get somethingWrongTryLater;

  /// No description provided for @drivingLicenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Driving Licence Number'**
  String get drivingLicenceNumber;

  /// No description provided for @licenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Licence Number.'**
  String get licenceNumber;

  /// No description provided for @licenceCountry.
  ///
  /// In en, this message translates to:
  /// **'Licence Country'**
  String get licenceCountry;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get selectCountry;

  /// No description provided for @licenceExpiry.
  ///
  /// In en, this message translates to:
  /// **'Licence Expiry'**
  String get licenceExpiry;

  /// No description provided for @licenceDocument.
  ///
  /// In en, this message translates to:
  /// **'Licence Document'**
  String get licenceDocument;

  /// No description provided for @passportNumber.
  ///
  /// In en, this message translates to:
  /// **'Passport Number'**
  String get passportNumber;

  /// No description provided for @passportNo.
  ///
  /// In en, this message translates to:
  /// **'Passport No.'**
  String get passportNo;

  /// No description provided for @passportCountry.
  ///
  /// In en, this message translates to:
  /// **'Passport Country'**
  String get passportCountry;

  /// No description provided for @passportExpiry.
  ///
  /// In en, this message translates to:
  /// **'Passport Expiry'**
  String get passportExpiry;

  /// No description provided for @passportDocument.
  ///
  /// In en, this message translates to:
  /// **'Passport Document'**
  String get passportDocument;

  /// No description provided for @documentView.
  ///
  /// In en, this message translates to:
  /// **'Document View'**
  String get documentView;

  /// No description provided for @localInformation.
  ///
  /// In en, this message translates to:
  /// **'Local Information'**
  String get localInformation;

  /// No description provided for @searchCountry.
  ///
  /// In en, this message translates to:
  /// **'Search Country'**
  String get searchCountry;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @postalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get postalCode;

  /// No description provided for @visaType.
  ///
  /// In en, this message translates to:
  /// **'Visa Type'**
  String get visaType;

  /// No description provided for @visitVisa.
  ///
  /// In en, this message translates to:
  /// **'Visit Visa'**
  String get visitVisa;

  /// No description provided for @residentialVisa.
  ///
  /// In en, this message translates to:
  /// **'Resident Visa'**
  String get residentialVisa;

  /// No description provided for @uploadIdFront.
  ///
  /// In en, this message translates to:
  /// **'Upload ID Front'**
  String get uploadIdFront;

  /// No description provided for @idFront.
  ///
  /// In en, this message translates to:
  /// **'ID Front'**
  String get idFront;

  /// No description provided for @uploadIdBack.
  ///
  /// In en, this message translates to:
  /// **'Upload ID Back'**
  String get uploadIdBack;

  /// No description provided for @idBack.
  ///
  /// In en, this message translates to:
  /// **'ID Back'**
  String get idBack;

  /// No description provided for @uploadPassportDoc.
  ///
  /// In en, this message translates to:
  /// **'Upload Passport Document'**
  String get uploadPassportDoc;

  /// No description provided for @passportFileSelected.
  ///
  /// In en, this message translates to:
  /// **'Passport file Selected'**
  String get passportFileSelected;

  /// No description provided for @driverInformation.
  ///
  /// In en, this message translates to:
  /// **'Driver Information'**
  String get driverInformation;

  /// No description provided for @uploadLicenceFront.
  ///
  /// In en, this message translates to:
  /// **'Upload Licence Front'**
  String get uploadLicenceFront;

  /// No description provided for @licenceFront.
  ///
  /// In en, this message translates to:
  /// **'Licence Front'**
  String get licenceFront;

  /// No description provided for @uploadLicenceBack.
  ///
  /// In en, this message translates to:
  /// **'Upload Licence Back'**
  String get uploadLicenceBack;

  /// No description provided for @licenceBack.
  ///
  /// In en, this message translates to:
  /// **'Licence Back'**
  String get licenceBack;

  /// No description provided for @rentalRequirements.
  ///
  /// In en, this message translates to:
  /// **'Rental Requirements'**
  String get rentalRequirements;

  /// No description provided for @validDrivingLicence.
  ///
  /// In en, this message translates to:
  /// **'I have a valid UAE Driving License (For Residents) or International Driving License (For Tourists)'**
  String get validDrivingLicence;

  /// No description provided for @validIdPassportStamp.
  ///
  /// In en, this message translates to:
  /// **'I have an Resident ID or Valid Passport with the visa entry stamp'**
  String get validIdPassportStamp;

  /// No description provided for @validCreditCard.
  ///
  /// In en, this message translates to:
  /// **'I have a valid Credit Card'**
  String get validCreditCard;

  /// No description provided for @driverAge21.
  ///
  /// In en, this message translates to:
  /// **'Driver\'s age is above 21 years'**
  String get driverAge21;

  /// No description provided for @signupNewsLetter.
  ///
  /// In en, this message translates to:
  /// **'Sign up to the Autorent email newsletter and we\'ll keep you informed of our latest offers.'**
  String get signupNewsLetter;

  /// No description provided for @acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept the terms & conditions.'**
  String get acceptTerms;

  /// No description provided for @countryError.
  ///
  /// In en, this message translates to:
  /// **'Please select Country'**
  String get countryError;

  /// No description provided for @stateError.
  ///
  /// In en, this message translates to:
  /// **'Please enter state'**
  String get stateError;

  /// No description provided for @cityError.
  ///
  /// In en, this message translates to:
  /// **'Please enter city'**
  String get cityError;

  /// No description provided for @postalCodeError.
  ///
  /// In en, this message translates to:
  /// **'Please enter postal code'**
  String get postalCodeError;

  /// No description provided for @residentialCarError.
  ///
  /// In en, this message translates to:
  /// **'Please enter resident card number'**
  String get residentialCarError;

  /// No description provided for @selectResidentCountryError.
  ///
  /// In en, this message translates to:
  /// **'Please select resident country'**
  String get selectResidentCountryError;

  /// No description provided for @idDocFrontError.
  ///
  /// In en, this message translates to:
  /// **'Please Upload ID Document Front Side'**
  String get idDocFrontError;

  /// No description provided for @idDocBackError.
  ///
  /// In en, this message translates to:
  /// **'Please Upload ID Document Back Side'**
  String get idDocBackError;

  /// No description provided for @passportNoError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your passport number'**
  String get passportNoError;

  /// No description provided for @selectPassportError.
  ///
  /// In en, this message translates to:
  /// **'Please select passport country'**
  String get selectPassportError;

  /// No description provided for @selectDateError.
  ///
  /// In en, this message translates to:
  /// **'Please select date'**
  String get selectDateError;

  /// No description provided for @passportDocError.
  ///
  /// In en, this message translates to:
  /// **'Please Upload Passport Document'**
  String get passportDocError;

  /// No description provided for @enterDrivingLicenceNoError.
  ///
  /// In en, this message translates to:
  /// **'Please enter driving licence number'**
  String get enterDrivingLicenceNoError;

  /// No description provided for @enterCountryError.
  ///
  /// In en, this message translates to:
  /// **'Please select country'**
  String get enterCountryError;

  /// No description provided for @licenceDocFrontError.
  ///
  /// In en, this message translates to:
  /// **'Please upload front side of your licence document'**
  String get licenceDocFrontError;

  /// No description provided for @licenceDocBackError.
  ///
  /// In en, this message translates to:
  /// **'Please upload back side of your licence document'**
  String get licenceDocBackError;

  /// No description provided for @validLicenceError.
  ///
  /// In en, this message translates to:
  /// **'Please ensure that you have valid licence by checking the above option'**
  String get validLicenceError;

  /// No description provided for @validPassportError.
  ///
  /// In en, this message translates to:
  /// **'Please ensure that you have valid passport/ID by checking the above option'**
  String get validPassportError;

  /// No description provided for @driverAgerError.
  ///
  /// In en, this message translates to:
  /// **'Please ensure that you have age of 21 or above by checking the above option'**
  String get driverAgerError;

  /// No description provided for @acceptTermsProfileError.
  ///
  /// In en, this message translates to:
  /// **'Accept terms and conditions to update your information'**
  String get acceptTermsProfileError;

  /// No description provided for @updatingDetails.
  ///
  /// In en, this message translates to:
  /// **'Updating details'**
  String get updatingDetails;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile details updated successfully'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @residentialIdDocument.
  ///
  /// In en, this message translates to:
  /// **'Resident ID Document'**
  String get residentialIdDocument;

  /// No description provided for @selectSource.
  ///
  /// In en, this message translates to:
  /// **'Select Source'**
  String get selectSource;

  /// No description provided for @captureFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Capture from Camera'**
  String get captureFromCamera;

  /// No description provided for @selectFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Select from Gallery'**
  String get selectFromGallery;

  /// No description provided for @pickFromFile.
  ///
  /// In en, this message translates to:
  /// **'Pick from Files'**
  String get pickFromFile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Details'**
  String get editProfile;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @carsAvailable.
  ///
  /// In en, this message translates to:
  /// **'Cars Available'**
  String get carsAvailable;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @carBody.
  ///
  /// In en, this message translates to:
  /// **'Car Body'**
  String get carBody;

  /// No description provided for @carCategory.
  ///
  /// In en, this message translates to:
  /// **'Car Category'**
  String get carCategory;

  /// No description provided for @carBrand.
  ///
  /// In en, this message translates to:
  /// **'Car Brand'**
  String get carBrand;

  /// No description provided for @carTransmission.
  ///
  /// In en, this message translates to:
  /// **'Car Transmission'**
  String get carTransmission;

  /// No description provided for @carDoors.
  ///
  /// In en, this message translates to:
  /// **'Car Doors'**
  String get carDoors;

  /// No description provided for @fuelType.
  ///
  /// In en, this message translates to:
  /// **'Fuel Type'**
  String get fuelType;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get priceRange;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @priceRangeMode.
  ///
  /// In en, this message translates to:
  /// **'Price Range Mode'**
  String get priceRangeMode;

  /// No description provided for @rentalDetails.
  ///
  /// In en, this message translates to:
  /// **'Rental Details'**
  String get rentalDetails;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @continue_cap.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_cap;

  /// No description provided for @uploadYourDocs.
  ///
  /// In en, this message translates to:
  /// **'Upload your Documents'**
  String get uploadYourDocs;

  /// No description provided for @uploadYourDocsMsg.
  ///
  /// In en, this message translates to:
  /// **'Please upload your documents first to proceed with car rental booking.'**
  String get uploadYourDocsMsg;

  /// No description provided for @uploadDocs.
  ///
  /// In en, this message translates to:
  /// **'Upload Documents'**
  String get uploadDocs;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get day;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @verifyYour.
  ///
  /// In en, this message translates to:
  /// **'Verify your'**
  String get verifyYour;

  /// No description provided for @pleaseVerifyYour.
  ///
  /// In en, this message translates to:
  /// **'Please verify your'**
  String get pleaseVerifyYour;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'email address'**
  String get emailAddress;

  /// No description provided for @toContinueWithAction.
  ///
  /// In en, this message translates to:
  /// **'to continue with this action.'**
  String get toContinueWithAction;

  /// No description provided for @verifyNow.
  ///
  /// In en, this message translates to:
  /// **'Verify Now'**
  String get verifyNow;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @extraServices.
  ///
  /// In en, this message translates to:
  /// **'Extra Services'**
  String get extraServices;

  /// No description provided for @carRentalTermsConditions.
  ///
  /// In en, this message translates to:
  /// **'Car rental terms and conditions.'**
  String get carRentalTermsConditions;

  /// No description provided for @legalInformation.
  ///
  /// In en, this message translates to:
  /// **'Legal Information'**
  String get legalInformation;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @autorentPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Autorent privacy policy'**
  String get autorentPrivacyPolicy;

  /// No description provided for @pickUpLocation.
  ///
  /// In en, this message translates to:
  /// **'Pick-up Location'**
  String get pickUpLocation;

  /// No description provided for @selectPickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Pick Up Location'**
  String get selectPickupLocation;

  /// No description provided for @dropOffLocation.
  ///
  /// In en, this message translates to:
  /// **'Drop-off Location'**
  String get dropOffLocation;

  /// No description provided for @selectDropOffLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Drop Off Location'**
  String get selectDropOffLocation;

  /// No description provided for @pickupDate.
  ///
  /// In en, this message translates to:
  /// **'Pick-up Date'**
  String get pickupDate;

  /// No description provided for @dropOffDate.
  ///
  /// In en, this message translates to:
  /// **'Drop-off Date'**
  String get dropOffDate;

  /// No description provided for @selectDateAndTime.
  ///
  /// In en, this message translates to:
  /// **'Select Date & Time'**
  String get selectDateAndTime;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pick-up'**
  String get pickup;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop-off'**
  String get dropOff;

  /// No description provided for @pleaseSelectOneDay.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one day'**
  String get pleaseSelectOneDay;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @pickupTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get pickupTitle;

  /// No description provided for @dropOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get dropOffTitle;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @rentalACar.
  ///
  /// In en, this message translates to:
  /// **'Rent a Car'**
  String get rentalACar;

  /// No description provided for @slotAndDuration.
  ///
  /// In en, this message translates to:
  /// **'Slot & Duration'**
  String get slotAndDuration;

  /// No description provided for @discountVoucher.
  ///
  /// In en, this message translates to:
  /// **'Discounts/Voucher'**
  String get discountVoucher;

  /// No description provided for @validTill.
  ///
  /// In en, this message translates to:
  /// **'valid till'**
  String get validTill;

  /// No description provided for @percentSymbol.
  ///
  /// In en, this message translates to:
  /// **'%'**
  String get percentSymbol;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get off;

  /// No description provided for @removeCouponCode.
  ///
  /// In en, this message translates to:
  /// **'Remove Coupon Code?'**
  String get removeCouponCode;

  /// No description provided for @areYouSureToRemoveCoupon.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this discount coupon.'**
  String get areYouSureToRemoveCoupon;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @discountVoucherWithSpaces.
  ///
  /// In en, this message translates to:
  /// **'Discounts / Vouchers'**
  String get discountVoucherWithSpaces;

  /// No description provided for @havePromoCode.
  ///
  /// In en, this message translates to:
  /// **'Have a Promo Code?'**
  String get havePromoCode;

  /// No description provided for @noCouponCodeMsg.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any available voucher to avail!'**
  String get noCouponCodeMsg;

  /// No description provided for @applied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get applied;

  /// No description provided for @redeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get redeem;

  /// No description provided for @validatingCoupon.
  ///
  /// In en, this message translates to:
  /// **'Validating Coupon'**
  String get validatingCoupon;

  /// No description provided for @couponShouldNotEmpty.
  ///
  /// In en, this message translates to:
  /// **'Coupon should not be empty'**
  String get couponShouldNotEmpty;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentMethod;

  /// No description provided for @payOnly.
  ///
  /// In en, this message translates to:
  /// **'Pay only'**
  String get payOnly;

  /// No description provided for @percentAndGetRentalNow.
  ///
  /// In en, this message translates to:
  /// **'% and get your rental now.'**
  String get percentAndGetRentalNow;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @durationDays.
  ///
  /// In en, this message translates to:
  /// **'Duration(days)'**
  String get durationDays;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'SubTotal'**
  String get subtotal;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @enterPickupLocationError.
  ///
  /// In en, this message translates to:
  /// **'Please select pickup location first'**
  String get enterPickupLocationError;

  /// No description provided for @enterDropoffLocationError.
  ///
  /// In en, this message translates to:
  /// **'Please select drop-off location first'**
  String get enterDropoffLocationError;

  /// No description provided for @selectPaymentMethodError.
  ///
  /// In en, this message translates to:
  /// **'Please select payment method first'**
  String get selectPaymentMethodError;

  /// No description provided for @minPayRequirement.
  ///
  /// In en, this message translates to:
  /// **'Minimum Payment Requirement'**
  String get minPayRequirement;

  /// No description provided for @toProceedMinPayment10.
  ///
  /// In en, this message translates to:
  /// **'To proceed, your payment must be at least 10'**
  String get toProceedMinPayment10;

  /// No description provided for @minPaymentMsg.
  ///
  /// In en, this message translates to:
  /// **'Transactions below this amount cannot be processed. Please adjust the amount or select a different payment method to continue.'**
  String get minPaymentMsg;

  /// No description provided for @iUnderstand.
  ///
  /// In en, this message translates to:
  /// **'I Understand'**
  String get iUnderstand;

  /// No description provided for @confirmCarRentalBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm Your Car Rental Booking'**
  String get confirmCarRentalBooking;

  /// No description provided for @confirmRentalMsg.
  ///
  /// In en, this message translates to:
  /// **'Please ensure you have the required amount available to pay when you collect or receive the car for rental.'**
  String get confirmRentalMsg;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm Booking'**
  String get confirmBooking;

  /// No description provided for @submittingBooking.
  ///
  /// In en, this message translates to:
  /// **'Submitting booking'**
  String get submittingBooking;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong! Please try again later'**
  String get somethingWentWrong;

  /// No description provided for @noteYouHave.
  ///
  /// In en, this message translates to:
  /// **'Note: You have'**
  String get noteYouHave;

  /// No description provided for @validCouponsTill.
  ///
  /// In en, this message translates to:
  /// **'valid coupons available till'**
  String get validCouponsTill;

  /// No description provided for @enterCouponCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Coupon Code'**
  String get enterCouponCode;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @andGetRentalNow.
  ///
  /// In en, this message translates to:
  /// **'and get your rental now.'**
  String get andGetRentalNow;

  /// No description provided for @ofExtraAndConfirm.
  ///
  /// In en, this message translates to:
  /// **'of you extra and confirm.'**
  String get ofExtraAndConfirm;

  /// No description provided for @myBookings.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get myBookings;

  /// No description provided for @authenticateYourSelf.
  ///
  /// In en, this message translates to:
  /// **'Authenticate Yourself'**
  String get authenticateYourSelf;

  /// No description provided for @authenticateMsg.
  ///
  /// In en, this message translates to:
  /// **'please sign in first to check your bookings. In case you don\'t have account just take a moment to sign up and create your new account on autorent.'**
  String get authenticateMsg;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No Orders found!'**
  String get noOrdersFound;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @bookingId.
  ///
  /// In en, this message translates to:
  /// **'Booking ID'**
  String get bookingId;

  /// No description provided for @addExtraTime.
  ///
  /// In en, this message translates to:
  /// **'Add Extra Time'**
  String get addExtraTime;

  /// No description provided for @extensions.
  ///
  /// In en, this message translates to:
  /// **'extensions'**
  String get extensions;

  /// No description provided for @extension.
  ///
  /// In en, this message translates to:
  /// **'extension'**
  String get extension;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet!'**
  String get noNotificationsYet;

  /// No description provided for @bookingDetails.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetails;

  /// No description provided for @noteAllTimesLocal.
  ///
  /// In en, this message translates to:
  /// **'Note: All times are local time'**
  String get noteAllTimesLocal;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'Oops! No data found'**
  String get noDataFound;

  /// No description provided for @extensions_cap.
  ///
  /// In en, this message translates to:
  /// **'Extensions'**
  String get extensions_cap;

  /// No description provided for @newDropOff.
  ///
  /// In en, this message translates to:
  /// **'New Drop Off'**
  String get newDropOff;

  /// No description provided for @paymentState.
  ///
  /// In en, this message translates to:
  /// **'Payment State'**
  String get paymentState;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @transactionIdCopied.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID copied to clipboard.'**
  String get transactionIdCopied;

  /// No description provided for @bookingIdCopied.
  ///
  /// In en, this message translates to:
  /// **'Booking ID copied to clipboard.'**
  String get bookingIdCopied;

  /// No description provided for @transactionId.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID'**
  String get transactionId;

  /// No description provided for @rentalCharges.
  ///
  /// In en, this message translates to:
  /// **'Rental Charges'**
  String get rentalCharges;

  /// No description provided for @extraServicesCharges.
  ///
  /// In en, this message translates to:
  /// **'Extra Services Charges'**
  String get extraServicesCharges;

  /// No description provided for @orderInvoice.
  ///
  /// In en, this message translates to:
  /// **'Order Invoice'**
  String get orderInvoice;

  /// No description provided for @orderInvoiceMsg.
  ///
  /// In en, this message translates to:
  /// **'Your order invoice is ready. You can check it and pay out if any pending payments you have. Press the below button to check your invoice'**
  String get orderInvoiceMsg;

  /// No description provided for @checkInvoice.
  ///
  /// In en, this message translates to:
  /// **'Check Invoice'**
  String get checkInvoice;

  /// No description provided for @collectionRequest.
  ///
  /// In en, this message translates to:
  /// **'Collection Request'**
  String get collectionRequest;

  /// No description provided for @collectionRequested.
  ///
  /// In en, this message translates to:
  /// **'Collection Requested'**
  String get collectionRequested;

  /// No description provided for @collectionAlreadyRequestedMsg.
  ///
  /// In en, this message translates to:
  /// **'You have already requested for collection. Please wait for the agent to collect the vehicle or drop your vehicle at the location you have selected'**
  String get collectionAlreadyRequestedMsg;

  /// No description provided for @requestForCollectionMsg.
  ///
  /// In en, this message translates to:
  /// **'Your booking time is close to end, you can request for collection of vehicle. Our agent will be there to collect the vehicle. It may charge you extra for collection.'**
  String get requestForCollectionMsg;

  /// No description provided for @requestForCollection.
  ///
  /// In en, this message translates to:
  /// **'Request for Collection'**
  String get requestForCollection;

  /// No description provided for @orderDocuments.
  ///
  /// In en, this message translates to:
  /// **'Order Documents'**
  String get orderDocuments;

  /// No description provided for @orderDocsMsg.
  ///
  /// In en, this message translates to:
  /// **'You order documents are available here. You can download them from here.'**
  String get orderDocsMsg;

  /// No description provided for @noInvoiceData.
  ///
  /// In en, this message translates to:
  /// **'No invoice data available'**
  String get noInvoiceData;

  /// No description provided for @invoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get invoice;

  /// No description provided for @vehicleInformation.
  ///
  /// In en, this message translates to:
  /// **'VEHICLE INFORMATION'**
  String get vehicleInformation;

  /// No description provided for @makeModel.
  ///
  /// In en, this message translates to:
  /// **'Make/Model'**
  String get makeModel;

  /// No description provided for @baseAmount.
  ///
  /// In en, this message translates to:
  /// **'Base Amount'**
  String get baseAmount;

  /// No description provided for @chargesBreakdown.
  ///
  /// In en, this message translates to:
  /// **'CHARGES BREAKDOWN'**
  String get chargesBreakdown;

  /// No description provided for @vehicleRental.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Rental'**
  String get vehicleRental;

  /// No description provided for @additionalCharges.
  ///
  /// In en, this message translates to:
  /// **'Additional Charge'**
  String get additionalCharges;

  /// No description provided for @extraCharge.
  ///
  /// In en, this message translates to:
  /// **'Extra Charge'**
  String get extraCharge;

  /// No description provided for @subTotal.
  ///
  /// In en, this message translates to:
  /// **'Sub Total'**
  String get subTotal;

  /// No description provided for @government.
  ///
  /// In en, this message translates to:
  /// **'Government'**
  String get government;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @alreadyPaid.
  ///
  /// In en, this message translates to:
  /// **'Already Paid'**
  String get alreadyPaid;

  /// No description provided for @totalDue.
  ///
  /// In en, this message translates to:
  /// **'TOTAL DUE'**
  String get totalDue;

  /// No description provided for @userInformation.
  ///
  /// In en, this message translates to:
  /// **'USER INFORMATION'**
  String get userInformation;

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get notProvided;

  /// No description provided for @orderExtensions.
  ///
  /// In en, this message translates to:
  /// **'Order Extensions'**
  String get orderExtensions;

  /// No description provided for @noDataSpecified.
  ///
  /// In en, this message translates to:
  /// **'No dates specified'**
  String get noDataSpecified;

  /// No description provided for @totalExtensions.
  ///
  /// In en, this message translates to:
  /// **'Total Extensions'**
  String get totalExtensions;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @mail.
  ///
  /// In en, this message translates to:
  /// **'Mail'**
  String get mail;

  /// No description provided for @invoiceDate.
  ///
  /// In en, this message translates to:
  /// **'INVOICE DATE'**
  String get invoiceDate;

  /// No description provided for @invoiceNoHash.
  ///
  /// In en, this message translates to:
  /// **'INVOICE #'**
  String get invoiceNoHash;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @carRentalConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your car rental is confirmed!'**
  String get carRentalConfirmed;

  /// No description provided for @thankYouMsg.
  ///
  /// In en, this message translates to:
  /// **'Your rental booking has been successfully completed. Check your rental in booking menu.'**
  String get thankYouMsg;

  /// No description provided for @viewMyBookings.
  ///
  /// In en, this message translates to:
  /// **'View My Bookings'**
  String get viewMyBookings;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @verifyOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP Code'**
  String get verifyOtpCode;

  /// No description provided for @otpResetPasswordMsg.
  ///
  /// In en, this message translates to:
  /// **'Check your email for the OTP code we sent you. Enter the code below to continue resetting your password.'**
  String get otpResetPasswordMsg;

  /// No description provided for @otpVerifyEmailMsg.
  ///
  /// In en, this message translates to:
  /// **'Check your email for the OTP code we sent you. Enter the code below to verify your email address.'**
  String get otpVerifyEmailMsg;

  /// No description provided for @enterOtpCode.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP Code'**
  String get enterOtpCode;

  /// No description provided for @enterValidOtpError.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid OTP first'**
  String get enterValidOtpError;

  /// No description provided for @verifyingOtp.
  ///
  /// In en, this message translates to:
  /// **'Verifying OTP'**
  String get verifyingOtp;

  /// No description provided for @phoneNumberVerified.
  ///
  /// In en, this message translates to:
  /// **'Phone Number Verified'**
  String get phoneNumberVerified;

  /// No description provided for @emailVerified.
  ///
  /// In en, this message translates to:
  /// **'Email Verified'**
  String get emailVerified;

  /// No description provided for @congratsYour.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! your'**
  String get congratsYour;

  /// No description provided for @isVerifiedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'is verified successfully!'**
  String get isVerifiedSuccessfully;

  /// No description provided for @verifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get verifyCode;

  /// No description provided for @resendingOtp.
  ///
  /// In en, this message translates to:
  /// **'Resending OTP'**
  String get resendingOtp;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @youCanResendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in'**
  String get youCanResendCodeIn;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @carLease.
  ///
  /// In en, this message translates to:
  /// **'Car Lease'**
  String get carLease;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @selectNationality.
  ///
  /// In en, this message translates to:
  /// **'Select Nationality'**
  String get selectNationality;

  /// No description provided for @enterState.
  ///
  /// In en, this message translates to:
  /// **'Enter State'**
  String get enterState;

  /// No description provided for @vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicle;

  /// No description provided for @specificRequirements.
  ///
  /// In en, this message translates to:
  /// **'Specific Requirements'**
  String get specificRequirements;

  /// No description provided for @enterSpecificMessageError.
  ///
  /// In en, this message translates to:
  /// **'Please write your specifications message'**
  String get enterSpecificMessageError;

  /// No description provided for @selectVehicleError.
  ///
  /// In en, this message translates to:
  /// **'Please select vehicle'**
  String get selectVehicleError;

  /// No description provided for @selectStateError.
  ///
  /// In en, this message translates to:
  /// **'Please select state'**
  String get selectStateError;

  /// No description provided for @selectCountryError.
  ///
  /// In en, this message translates to:
  /// **'Please select country'**
  String get selectCountryError;

  /// No description provided for @formSubmittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Form Submitted Successfully!'**
  String get formSubmittedSuccessfully;

  /// No description provided for @carLeaseRequestReceived.
  ///
  /// In en, this message translates to:
  /// **'Your Car lease request has been received!.'**
  String get carLeaseRequestReceived;

  /// No description provided for @corporateLeaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Corporate Lease'**
  String get corporateLeaseTitle;

  /// No description provided for @sendUsYourEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Send Us Your Enquiry'**
  String get sendUsYourEnquiry;

  /// No description provided for @companyName.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get companyName;

  /// No description provided for @requirement.
  ///
  /// In en, this message translates to:
  /// **'Requirement'**
  String get requirement;

  /// No description provided for @vehicleInterestedIn.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Interested In'**
  String get vehicleInterestedIn;

  /// No description provided for @numberOfVehicles.
  ///
  /// In en, this message translates to:
  /// **'Number of Vehicles'**
  String get numberOfVehicles;

  /// No description provided for @noVehicles.
  ///
  /// In en, this message translates to:
  /// **'No. Vehicles'**
  String get noVehicles;

  /// No description provided for @vehicleCategory.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Category'**
  String get vehicleCategory;

  /// No description provided for @enterCompanyNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter company name'**
  String get enterCompanyNameError;

  /// No description provided for @enterVehicleError.
  ///
  /// In en, this message translates to:
  /// **'Please enter vehicle'**
  String get enterVehicleError;

  /// No description provided for @enterNumberError.
  ///
  /// In en, this message translates to:
  /// **'Please enter number'**
  String get enterNumberError;

  /// No description provided for @selectCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one Vehicle category.'**
  String get selectCategoryError;

  /// No description provided for @writeSpecMsgError.
  ///
  /// In en, this message translates to:
  /// **'Please write your specifications message'**
  String get writeSpecMsgError;

  /// No description provided for @corporateLeaseRequestReceived.
  ///
  /// In en, this message translates to:
  /// **'Your Corporate lease request has been received!.'**
  String get corporateLeaseRequestReceived;

  /// No description provided for @roadsideAssistanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Roadside Assistance'**
  String get roadsideAssistanceTitle;

  /// No description provided for @enterDriverDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter Driver Details'**
  String get enterDriverDetails;

  /// No description provided for @aboutYourBreakdown.
  ///
  /// In en, this message translates to:
  /// **'About Your Breakdown'**
  String get aboutYourBreakdown;

  /// No description provided for @bookingReferenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Booking Reference Number'**
  String get bookingReferenceNumber;

  /// No description provided for @breakdownLocation.
  ///
  /// In en, this message translates to:
  /// **'Breakdown Location'**
  String get breakdownLocation;

  /// No description provided for @causeForBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Cause For Breakdown'**
  String get causeForBreakdown;

  /// No description provided for @selectBookRefError.
  ///
  /// In en, this message translates to:
  /// **'Please select Booking Reference number'**
  String get selectBookRefError;

  /// No description provided for @enterBreakdownLocError.
  ///
  /// In en, this message translates to:
  /// **'Please enter breakdown location'**
  String get enterBreakdownLocError;

  /// No description provided for @enterSpecificationMsgError.
  ///
  /// In en, this message translates to:
  /// **'Please write your specifications message'**
  String get enterSpecificationMsgError;

  /// No description provided for @yourRoadsideReqReceived.
  ///
  /// In en, this message translates to:
  /// **'Your Roadside assistance request has been received!.'**
  String get yourRoadsideReqReceived;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @loadingData.
  ///
  /// In en, this message translates to:
  /// **'Loading data'**
  String get loadingData;

  /// No description provided for @sendAnEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Send an Enquiry'**
  String get sendAnEnquiry;

  /// No description provided for @whatYouSay.
  ///
  /// In en, this message translates to:
  /// **'What you Say?'**
  String get whatYouSay;

  /// No description provided for @sendEnquiryTitleMsg.
  ///
  /// In en, this message translates to:
  /// **'Your satisfaction is our priority, and we invite you to share your own experience to help us continually improve.'**
  String get sendEnquiryTitleMsg;

  /// No description provided for @companyNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Company Name (Optional)'**
  String get companyNameOptional;

  /// No description provided for @hiIWantToEnquire.
  ///
  /// In en, this message translates to:
  /// **'Hi, I want to enquire'**
  String get hiIWantToEnquire;

  /// No description provided for @submittingEnquiry.
  ///
  /// In en, this message translates to:
  /// **'Submitting Enquiry'**
  String get submittingEnquiry;

  /// No description provided for @enquirySubmittedMsg.
  ///
  /// In en, this message translates to:
  /// **'Your Enquiry has been received. We will get back to you soon!'**
  String get enquirySubmittedMsg;

  /// No description provided for @sendEnquiryFor.
  ///
  /// In en, this message translates to:
  /// **'Send Enquiry for'**
  String get sendEnquiryFor;

  /// No description provided for @selectToPay.
  ///
  /// In en, this message translates to:
  /// **'Select To Pay'**
  String get selectToPay;

  /// No description provided for @payByCardAndBookNow.
  ///
  /// In en, this message translates to:
  /// **'Pay by Card and Book Now'**
  String get payByCardAndBookNow;

  /// No description provided for @noCardAttachedApplePay.
  ///
  /// In en, this message translates to:
  /// **'No Card is attached for apple pay'**
  String get noCardAttachedApplePay;

  /// No description provided for @changePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Change Payment Method'**
  String get changePaymentMethod;

  /// No description provided for @profileOptions.
  ///
  /// In en, this message translates to:
  /// **'Profile Options'**
  String get profileOptions;

  /// No description provided for @deleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete My Account'**
  String get deleteMyAccount;

  /// No description provided for @deleteYorAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Your Account'**
  String get deleteYorAccount;

  /// No description provided for @deleteMyAccountMsg.
  ///
  /// In en, this message translates to:
  /// **'Your account and all associated data will be permanently deleted.\nPlease note: Account deletion is processed over a 30-day period. If you log in during this time, the deletion request will be automatically canceled.\nAll active orders will also be canceled as part of this process. If you\'re sure, tap the Delete button to proceed. You can always create a new account later.'**
  String get deleteMyAccountMsg;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deletingYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account'**
  String get deletingYourAccount;

  /// No description provided for @selectReason.
  ///
  /// In en, this message translates to:
  /// **'Select reason'**
  String get selectReason;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @remindMeLater.
  ///
  /// In en, this message translates to:
  /// **'Remind Me Later'**
  String get remindMeLater;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get updateAvailable;

  /// No description provided for @updateLocalMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of the app is available with important improvements and new features. Please update now for the best experience.'**
  String get updateLocalMessage;

  /// No description provided for @range_validation_msg.
  ///
  /// In en, this message translates to:
  /// **'This range is not available for this car'**
  String get range_validation_msg;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment Received'**
  String get paymentReceived;

  /// No description provided for @paymentReceivedMessage.
  ///
  /// In en, this message translates to:
  /// **'ThankYou! your invoice payment is received. Please check your email for more details.'**
  String get paymentReceivedMessage;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get payNow;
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
      'that was used.');
}
