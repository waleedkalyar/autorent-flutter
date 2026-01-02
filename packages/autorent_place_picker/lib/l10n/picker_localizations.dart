import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'picker_localizations_ar.dart';
import 'picker_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of PickerLocalizations
/// returned by `PickerLocalizations.of(context)`.
///
/// Applications need to include `PickerLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/picker_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: PickerLocalizations.localizationsDelegates,
///   supportedLocales: PickerLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the PickerLocalizations.supportedLocales
/// property.
abstract class PickerLocalizations {
  PickerLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static PickerLocalizations? of(BuildContext context) {
    return Localizations.of<PickerLocalizations>(context, PickerLocalizations);
  }

  static const LocalizationsDelegate<PickerLocalizations> delegate = _PickerLocalizationsDelegate();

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

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocation;

  /// No description provided for @serviceUnavailableInArea.
  ///
  /// In en, this message translates to:
  /// **'Service Unavailable in Your Area'**
  String get serviceUnavailableInArea;

  /// No description provided for @serviceUnavailableMsg.
  ///
  /// In en, this message translates to:
  /// **'We\'re sorry, but our services are currently not available at the location you\'ve selected. Please choose a different location.'**
  String get serviceUnavailableMsg;

  /// No description provided for @searchLocHere.
  ///
  /// In en, this message translates to:
  /// **'Search location here...'**
  String get searchLocHere;

  /// No description provided for @searchingLocation.
  ///
  /// In en, this message translates to:
  /// **'Searching location...'**
  String get searchingLocation;

  /// No description provided for @locationSelected.
  ///
  /// In en, this message translates to:
  /// **'Location Selected'**
  String get locationSelected;

  /// No description provided for @confirmLocation.
  ///
  /// In en, this message translates to:
  /// **'Confirm Location'**
  String get confirmLocation;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;
}

class _PickerLocalizationsDelegate extends LocalizationsDelegate<PickerLocalizations> {
  const _PickerLocalizationsDelegate();

  @override
  Future<PickerLocalizations> load(Locale locale) {
    return SynchronousFuture<PickerLocalizations>(lookupPickerLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_PickerLocalizationsDelegate old) => false;
}

PickerLocalizations lookupPickerLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return PickerLocalizationsAr();
    case 'en': return PickerLocalizationsEn();
  }

  throw FlutterError(
    'PickerLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
