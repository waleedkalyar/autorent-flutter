// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'picker_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class PickerLocalizationsAr extends PickerLocalizations {
  PickerLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get selectLocation => 'اختر الموقع';

  @override
  String get serviceUnavailableInArea => 'الخدمة غير متوفرة في منطقتك';

  @override
  String get serviceUnavailableMsg => 'نأسف، خدماتنا غير متوفرة حاليًا في الموقع الذي اخترته. يرجى اختيار موقع مختلف.';

  @override
  String get searchLocHere => 'ابحث عن الموقع هنا...';

  @override
  String get searchingLocation => 'جارٍ البحث عن الموقع...';

  @override
  String get locationSelected => 'تم اختيار الموقع';

  @override
  String get confirmLocation => 'تأكيد الموقع';

  @override
  String get ok => 'حسنًا';
}
