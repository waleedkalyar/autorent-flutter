import 'package:autorent/l10n/app_localizations.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension Validation on String {
  bool isValidEmail() => RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(this);

  bool isValidPhoneNumber() => RegExp(
          r'(^[\+]?[(]?[0-9]{3}[)]?[-\s\.]?[0-9]{3}[-\s\.]?[0-9]{4,6}$)')
      .hasMatch(
          "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$this");

  bool isValidPhoneNumberWithCode() =>
      RegExp(r'(^[\+]?[(]?[0-9]{3}[)]?[-\s\.]?[0-9]{3}[-\s\.]?[0-9]{4,6}$)')
          .hasMatch(this);

  bool isValidHttpUrl() {
    final uri = Uri.tryParse(this);
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  bool isValidPhoneLength() {
    var length =
        PreferenceManager.getInstance().getCurrentCountry().phoneLength ?? 0;
    // var code = "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}";
    // print("phone length -> $length code length -> ${code.length} total => ${(length+code.length)} phone length -> ${this.length}");
    return this.length == length;
  }
}

extension DateTimeExt on DateTime {
  to12HoursTime() {
    // var format = DateFormat("kk:mm a");
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    return DateFormat.jm(locale).format(this);
  }

  String toDisplayDateNotification() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    if (toDayOfYear() == DateTime.now().toDayOfYear()) {
       return locale.startsWith('ar') ? "اليوم" : "Today";
    } else if (toDayOfYear() ==
        DateTime.now().subtract(const Duration(days: 1)).toDayOfYear()) {
      return "${locale.startsWith('ar') ? 'أمس' : 'Yesterday'}, ${DateFormat("MMM dd,yyyy", locale).format(this)}";
    } else {
      return DateFormat("MMM dd,yyyy", locale).format(this);
    }
  }

  toFullDateTimeDisplay() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    return DateFormat("yyyy-MMM-dd hh:mm a", locale).format(this);
  }

  toServerUploadTime() => DateFormat("yyyy-MM-dd hh:mm").format(this);

  toDayOfYear() => difference(DateTime(year, 1, 1)).inDays;

  toTime12MonthNameDate() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    return DateFormat("hh:mm a - MMM dd", locale).format(this);
  }

  toMonthNameDayNameDate() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    return DateFormat("EEE, MMM dd", locale).format(this);
  }

  toDayMonthNameYearDate() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    return DateFormat("dd MMM yyyy",locale).format(this);
  }

  String toDateTimeYear() {
    return DateFormat("dd-MM-yyyy").format(this);
  }

  String toHhMmA() {
    return DateFormat("hh:mm a").format(this);
  }
}

extension DateTimeStringExt on String {
  String toDayNameMonthNameDate() {
    DateTime date = DateTime.parse(this);
    return DateFormat("EEE, MMM dd").format(date);
  }

  String toDateTimeYear() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;
    try{
      DateFormat format = DateFormat("hh:mm a MM/dd/yyyy");
      DateTime parsedDate = format.parse(this);
      return DateFormat("dd-MM-yyyy",locale).format(parsedDate);
    }catch(e){
      DateTime date = DateTime.parse(this);
      return DateFormat("dd-MM-yyyy",locale).format(date);
    }

  }

  String toServerUploadTime(String currentFormat, String? outputFormat) => DateFormat(outputFormat ?? "yyyy-MM-dd hh:mm").format(DateFormat(currentFormat).parse(this));


  String toDateTimeYearWithExtra(Duration duration) {
    DateTime date = DateTime.parse(this);
   date = date.add(duration);
    return DateFormat("dd-MM-yyyy").format(date);
  }

  String toHhMmA() {
    String locale = PreferenceManager.getInstance().getCurrentLocale().languageCode;

    try{
      DateFormat format = DateFormat("hh:mm a MM/dd/yyyy");
      DateTime parsedDate = format.parse(this);
      return DateFormat("hh:mm a",locale).format(parsedDate);
    }catch(e) {
      DateTime date = DateTime.parse(this);
      return DateFormat("k:mm a", locale).format(date);
    }
  }

  int toDuration(String secondDate) {
    DateTime date1 = DateTime.parse(this);
    DateTime date2 = DateTime.parse(secondDate);
    int duration = date2.toDayOfYear() - date1.toDayOfYear();
    return duration;
  }

  String toDurationWithText(String secondDate, BuildContext context) {
    DateTime date1 = DateTime.parse(this);
    DateTime date2 = DateTime.parse(secondDate);
    var difference = date2.difference(date1);

    int duration = difference.inDays + 1;
    if (duration <= 0) {
      return "1 ${AppLocalizations.of(context)?.day}";
    }
    if (duration > 1) {
      return "$duration ${AppLocalizations.of(context)?.days}";
    } else {
      return "$duration ${AppLocalizations.of(context)?.day}";
    }
  }
}

extension Amounts on num {
  String to2DecimalString() => toStringAsFixed(2);

  PriceMode durationToPriceMode() {
    if (this < 7) {
      return PriceMode.DAILY;
    } else if (this >= 7 && this < 30) {
      return PriceMode.WEEKLY;
    } else {
      return PriceMode.MONTHLY;
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }

  String get toSpaceFromDash => length > 0 ? replaceAll("-", " ") : '';

  String get toCapitalized =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';

  String get toTitleCase => replaceAll(RegExp(' +'), ' ')
      .split(' ')
      .map((str) => str.toCapitalized)
      .join(' ');

  String get toTitleAvatar =>
      split(" ").map((s) => s.isNotEmpty ? s[0].toUpperCase() : "").join('');



}

extension StringNullableExtensions on String?{
  bool isNullOrEmpty() => this == null || this!.isEmpty;
}


