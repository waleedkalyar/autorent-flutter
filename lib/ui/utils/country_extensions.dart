import 'package:autorent/generated/assets.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

extension Country on String {
  iso2ToCountryFlag() {
    if (this == "AE") {
      return Assets.iconsUaeFlag;
    } else if (this == "BH") {
      return Assets.iconsBahrainFlag;
    } else if (this == "OM") {
      return Assets.iconsOmanFlag;
    } else if (this == "SA") {
      return Assets.iconsKsaFlag;
    }
  }

  iso2ToLanguageName() {
    const languageNames = {
      'en': 'English',
      'ar': 'العربية',
      'fr': 'French',
      'es': 'Spanish',
      'de': 'German',
      'it': 'Italian',
      'hi': 'Hindi',
      'zh': 'Chinese',
      'ja': 'Japanese',
      'ru': 'Russian',
      // Add more as needed
    };

    final name = languageNames[toLowerCase()];
    return name ?? this;
  }

  iso2ToLanguageIconPath() {
    const languageIcons = {
      'en': Assets.iconsIcEnglish,
      'ar': Assets.iconsIcArabic,
    };

    final icon = languageIcons[toLowerCase()];
    return icon ?? this;
  }

  String toDisplayAfterVatAppliedAmount() {
    CountryModel country = PreferenceManager.getInstance().getCurrentCountry();
    final num amount = num.tryParse(this) ?? 0;
    num vatAmount = 0.0;
    if (country.isDisplayAfterVat) {
      num vatPercent = country.taxRate ?? 0;
      vatAmount = (vatPercent * amount) / 100;
    }

    //debugPrint("taxrate ${country.taxRate} amount $amount vatAmount $vatAmount  total -> ${(amount+vatAmount)}");

    return "${(amount + vatAmount)}";
  }

  toCurrencyWithPosition() {
    CountryModel country = PreferenceManager.getInstance().getCurrentCountry();
    final num amount = num.tryParse(this) ?? 0;

    //debugPrint("taxrate ${country.taxRate} amount $amount vatAmount $vatAmount");

    final formattedAmount = NumberFormat('#,##0.00').format((amount));

    if (country.currencyPosition == "AFTER") {
      return "$formattedAmount ${country.currency}";
    } else {
      return "${country.currency} $formattedAmount";
    }
  }

  toCurrencyWithPositionParams(String currency, String position) {
    final num amount = num.tryParse(this) ?? 0;

    final formattedAmount = NumberFormat('#,##0.00').format(amount);

    if (position == "AFTER") {
      return "$formattedAmount $currency";
    } else {
      return "$currency $formattedAmount";
    }
  }

  CountryModel countryFromId() {
    return PreferenceManager.getInstance()
        .getAllCountries()
        .firstWhere((country) => country.id.toString() == this);
  }
}

extension CountryExt2 on CountryModel {
  toCurrencyWithPosition(amount) {
    if (currencyPosition == "AFTER") {
      return "$amount $currency";
    } else {
      return "$currency $amount";
    }
  }
}
