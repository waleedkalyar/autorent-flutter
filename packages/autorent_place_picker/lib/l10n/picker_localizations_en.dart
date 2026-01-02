// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'picker_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class PickerLocalizationsEn extends PickerLocalizations {
  PickerLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get selectLocation => 'Select Location';

  @override
  String get serviceUnavailableInArea => 'Service Unavailable in Your Area';

  @override
  String get serviceUnavailableMsg => 'We\'re sorry, but our services are currently not available at the location you\'ve selected. Please choose a different location.';

  @override
  String get searchLocHere => 'Search location here...';

  @override
  String get searchingLocation => 'Searching location...';

  @override
  String get locationSelected => 'Location Selected';

  @override
  String get confirmLocation => 'Confirm Location';

  @override
  String get ok => 'Ok';
}
