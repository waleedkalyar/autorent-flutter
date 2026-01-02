import 'dart:convert';

import '../../../lib.dart';
import 'account_delete.dart';

CountryModel CountryModelFromJson(String str) =>
    CountryModel.fromJson(json.decode(str));

String CountryModelToJson(CountryModel data) => json.encode(data.toJson());

class CountryModel {
  CountryModel({
    int? id,
    String? iso2,
    String? iso3,
    String? name,
    String? phoneCode,
    int? phoneLength,
    String? currency,
    int? conversion,
    String? currencyName,
    String? currencyPosition,
    String? footerContent,
    SocialLinks? socialLinks,
    String? email,
    String? whatsappNumber,
    String? whatsappText,
    String? shareText,
    String? isOperational,
    String? supportEmail,
    String? phoneNumber,
    String? privacyPolicyLink,
    String? termsConditionLink,
    String? phoneVerify,
    String? rentalCarLink,
    CountryMedia? media,
    List<PayMethodModel>? paymentMethods,
    String? taxStatus,
    int? taxRate,
    String? taxLabel,
    String? bookingNote,
    int? salePriceActive,
    int? displayAfterVat,
    List<Language>? languages,
    int? dailyPriceActive,
    int? weeklyPriceActive,
    int? monthlyPriceActive,
    AccountDelete? accountDelete,
  }) {
    _id = id;
    _iso2 = iso2;
    _iso3 = iso3;
    _name = name;
    _phoneCode = phoneCode;
    _phoneLength = phoneLength;
    _currency = currency;
    _conversion = conversion;
    _currencyName = currencyName;
    _currencyPosition = currencyPosition;
    _footerContent = footerContent;
    _socialLinks = socialLinks;
    _email = email;
    _whatsappNumber = whatsappNumber;
    _whatsappText = whatsappText;
    _shareText = shareText;
    _isOperational = isOperational;
    _supportEmail = supportEmail;
    _phoneNumber = phoneNumber;
    _phoneVerify = phoneVerify;
    _privacyPolicyLink = privacyPolicyLink;
    _termsConditionLink = termsConditionLink;
    _rentalCarLink = rentalCarLink;
    _media = media;
    _paymentMethods = paymentMethods;
    _taxStatus = taxStatus;
    _taxRate = taxRate;
    _taxLabel = taxLabel;
    _bookingNote = bookingNote;
    _salePriceActive = salePriceActive;
    _displayAfterVat = displayAfterVat;
    _languages = languages;
    _dailyPriceActive = dailyPriceActive;
    _weeklyPriceActive = weeklyPriceActive;
    _monthlyPriceActive = monthlyPriceActive;
    _accountDelete = accountDelete;
  }

  CountryModel.fromJson(dynamic json) {
    _id = json['id'];
    _iso2 = json['iso2'];
    _iso3 = json['iso3'];
    _name = json['name'];
    _phoneCode = json['phonecode'];
    _phoneLength = json['phonelength'];
    _currency = json['currency'];
    _conversion = json['conversion'];
    _currencyName = json['currency_name'];
    _currencyPosition = json['currency_position'];
    _footerContent = json['footer_content'];
    _socialLinks = json['social_links'] != null
        ? SocialLinks.fromJson(json['social_links'])
        : null;
    _email = json['email'];
    _whatsappNumber = json['whatsapp_number'];
    _whatsappText = json['whatsapp_text'];
    _shareText = json['share_text'];
    // print("share text -> $_shareText");
    _isOperational = json['is_operational'];
    _supportEmail = json['support_email'];
    _phoneNumber = json['phone_number'];
    _phoneVerify = json['phone_verify'];
    _privacyPolicyLink = json['privacy_policy_link'];
    _termsConditionLink = json['terms_condition_link'];
    _rentalCarLink = json['rental_car_link'];

    _taxStatus = json['tax_status'];
    _taxRate = json['tax_rate'];
    _taxLabel = json['tax_label'];
    _bookingNote = json['booking_note'];

    _salePriceActive = json['sale_price_active'];

    _displayAfterVat = json['display_after_vat'];

    if (json['languages'] != null) {
      _languages = [];
      json['languages'].forEach((v) {
        _languages?.add(Language.fromJson(v));
      });
    }

    _dailyPriceActive = json['daily_price_active'];
    _weeklyPriceActive = json['weekly_price_active'];
    _monthlyPriceActive = json['monthly_price_active'];

    _accountDelete =  json['account_delete'] != null ? AccountDelete.fromJson(json['account_delete']): null;

    _media =
        json['media'] != null ? CountryMedia.fromJson(json['media']) : null;
    if (json['payment_methods'] != null) {
      for (var e in (json['payment_methods'] as List<dynamic>)) {
        _paymentMethods ??= [];
        // print(e);
        // print(PayMethodModel.fromJson(e).toJson());
        _paymentMethods?.add(PayMethodModel.fromJson(e));
      }
    }

    //print("payment methods -> ${_paymentMethods?.length}");

    // _paymentMethods?.addAll((json['payment_methods'] as List).map((e) {
    //
    //   return PayMethodModel.fromJson(e);
    // }).toList());
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CountryModel) return false;
    return other.name ==
        name; // Assuming 'name' uniquely identifies the country
  }

  @override
  int get hashCode => name.hashCode; // Ensure consistency with equality`

  static var empty = CountryModel();

  int? _id;
  String? _iso2;
  String? _iso3;
  String? _name;
  String? _phoneCode;
  int? _phoneLength;
  String? _currency;
  int? _conversion;
  String? _currencyName;
  String? _currencyPosition;
  String? _footerContent;
  SocialLinks? _socialLinks;
  String? _email;
  String? _whatsappNumber;
  String? _whatsappText;
  String? _shareText;
  String? _isOperational;
  String? _supportEmail;
  String? _phoneNumber;
  String? _phoneVerify;
  String? _privacyPolicyLink;
  String? _termsConditionLink;
  String? _rentalCarLink;
  int? _salePriceActive;
  int? _displayAfterVat;
  CountryMedia? _media;

  List<PayMethodModel>? _paymentMethods;
  String? _taxStatus;
  int? _taxRate;
  String? _taxLabel;
  String? _bookingNote;
  List<Language>? _languages;
  int? _dailyPriceActive;
  int? _weeklyPriceActive;
  int? _monthlyPriceActive;
  AccountDelete? _accountDelete;

  CountryModel copyWith({
    int? id,
    String? iso2,
    String? iso3,
    String? name,
    String? phonecode,
    int? phonelength,
    String? currency,
    int? conversion,
    String? currencyName,
    String? currencyPosition,
    String? footerContent,
    SocialLinks? socialLinks,
    String? email,
    String? whatsappNumber,
    String? whatsappText,
    String? isOperational,
    String? supportEmail,
    String? phoneNumber,
    String? privacyPolicyLink,
    String? termsConditionLink,
    CountryMedia? media,
  }) =>
      CountryModel(
        id: id ?? _id,
        iso2: iso2 ?? _iso2,
        iso3: iso3 ?? _iso3,
        name: name ?? _name,
        phoneCode: phonecode ?? _phoneCode,
        phoneLength: phonelength ?? _phoneLength,
        currency: currency ?? _currency,
        conversion: conversion ?? _conversion,
        currencyName: currencyName ?? _currencyName,
        currencyPosition: currencyPosition ?? _currencyPosition,
        footerContent: footerContent ?? _footerContent,
        socialLinks: socialLinks ?? _socialLinks,
        email: email ?? _email,
        whatsappNumber: whatsappNumber ?? _whatsappNumber,
        whatsappText: whatsappText ?? _whatsappText,
        isOperational: isOperational ?? _isOperational,
        supportEmail: supportEmail ?? _supportEmail,
        phoneNumber: phoneNumber ?? _phoneNumber,
        privacyPolicyLink: privacyPolicyLink ?? _privacyPolicyLink,
        termsConditionLink: termsConditionLink ?? _termsConditionLink,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get iso2 => _iso2;

  String? get iso3 => _iso3;

  String? get name => _name;

  String? get phoneCode => _phoneCode;

  int? get phoneLength => _phoneLength;

  String? get currency => _currency;

  int? get conversion => _conversion;

  String? get currencyName => _currencyName;

  String? get currencyPosition => _currencyPosition;

  String? get footerContent => _footerContent;

  SocialLinks? get socialLinks => _socialLinks;

  String? get email => _email;

  String? get whatsappNumber => _whatsappNumber;

  String? get whatsappText => _whatsappText;

  String? get shareText => _shareText;

  String? get isOperational => _isOperational;

  String? get supportEmail => _supportEmail;

  String? get phoneNumber => _phoneNumber;

  String? get phoneVerify => _phoneVerify;

  bool get isPhoneVerifyEnabled => _phoneVerify == "Y" ? true : false;

  bool get isSalePriceActive => _salePriceActive == 1 ? true : false;

  String? get privacyPolicyLink => _privacyPolicyLink;

  String? get termsConditionLink => _termsConditionLink;

  //String? get rentalCarLink => _rentalCarLink;

  CountryMedia? get media => _media;

  List<PayMethodModel> get paymentMethods => _paymentMethods ?? [];

  String? get taxStatus => _taxStatus;

  int? get taxRate => _taxRate;

  String? get taxLabel => _taxLabel;

  String? get bookingNote => _bookingNote;

  bool get isDisplayAfterVat => _displayAfterVat == 1 ? true : false;

  List<Language> get languages => _languages ?? [];

  bool get isDailyPriceActive => _dailyPriceActive == 1 ? true : false;

  bool get isWeeklyPriceActive => _weeklyPriceActive == 1 ? true : false;

  bool get isMonthlyPriceActive => _monthlyPriceActive == 1 ? true : false;

  AccountDelete? get accountDelete => _accountDelete;

  bool get isOnlyOnePriceActive {
    int activeCount = [
      isDailyPriceActive,
      isWeeklyPriceActive,
      isMonthlyPriceActive,
    ].where((e) => e).length;
    return activeCount == 1;
  }

  int get activePricesCount{
    return [
      isDailyPriceActive,
      isWeeklyPriceActive,
      isMonthlyPriceActive,
    ].where((e) => e).length;
  }

  PriceMode get priceModeOfOnlyOnePriceActive {
    if (isDailyPriceActive) {
      return PriceMode.DAILY;
    } else if (isWeeklyPriceActive) {
      return PriceMode.WEEKLY;
    } else if (isMonthlyPriceActive) {
      return PriceMode.MONTHLY;
    } else {
      return PriceMode.DAILY;
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['iso2'] = _iso2;
    map['iso3'] = _iso3;
    map['name'] = _name;
    map['phonecode'] = _phoneCode;
    map['phonelength'] = _phoneLength;
    map['currency'] = _currency;
    map['conversion'] = _conversion;
    map['currency_name'] = _currencyName;
    map['currency_position'] = _currencyPosition;
    map['footer_content'] = _footerContent;
    if (_socialLinks != null) {
      map['social_links'] = _socialLinks?.toJson();
    }
    map['email'] = _email;
    map['whatsapp_number'] = _whatsappNumber;
    map['whatsapp_text'] = _whatsappText;
    map['share_text'] = _shareText;
    map['is_operational'] = _isOperational;
    map['support_email'] = _supportEmail;
    map['phone_number'] = _phoneNumber;
    map['phone_verify'] = _phoneVerify;
    map['privacy_policy_link'] = _privacyPolicyLink;
    map['terms_condition_link'] = _termsConditionLink;
    map['rental_car_link'] = _rentalCarLink;
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    map['tax_status'] = _taxStatus;
    map['tax_rate'] = _taxRate;
    map['tax_label'] = _taxLabel;
    map['booking_note'] = _bookingNote;
    map['sale_price_active'] = _salePriceActive;
    map['display_after_vat'] = _displayAfterVat;
    map['languages'] = _languages?.map((e) => e.toJson()).toList();
    map['daily_price_active'] = _dailyPriceActive;
    map['weekly_price_active'] = _weeklyPriceActive;
    map['monthly_price_active'] = _monthlyPriceActive;
    map['account_delete'] = _accountDelete?.toJson();
    return map;
  }
}

CountryMedia countryMediaFromJson(String str) =>
    CountryMedia.fromJson(json.decode(str));

String countryMediaToJson(CountryMedia data) => json.encode(data.toJson());

class Language {
  Language({
    int? id,
    String? title,
    String? slug,
  }) {
    _id = id;
    _title = title;
    _slug = slug;
  }

  Language.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _slug = json['slug'];
  }

  int? _id;
  String? _title;
  String? _slug;

  int? get id => _id;

  String? get title => _title;

  String? get slug => _slug;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['slug'] = _slug;
    return map;
  }
}

class CountryMedia {
  CountryMedia({
    String? title,
    String? alt,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
  }

  CountryMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _path;

  CountryMedia copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      CountryMedia(
        title: title ?? _title,
        alt: alt ?? _alt,
        path: path ?? _path,
      );

  String? get title => _title;

  String? get alt => _alt;

  String? get path => _path;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['alt'] = _alt;
    map['path'] = _path;
    return map;
  }
}

SocialLinks socialLinksFromJson(String str) =>
    SocialLinks.fromJson(json.decode(str));

String socialLinksToJson(SocialLinks data) => json.encode(data.toJson());

class SocialLinks {
  SocialLinks({
    String? f,
    String? t,
    String? y,
    String? i,
    String? l,
    String? tik,
  }) {
    _f = f;
    _t = t;
    _y = y;
    _i = i;
    _l = l;
    _tik = tik;
  }

  SocialLinks.fromJson(dynamic json) {
    _f = json['f'];
    _t = json['t'];
    _y = json['y'];
    _i = json['i'];
    _l = json['l'];
    _tik = json['tik'];
  }

  String? _f;
  String? _t;
  String? _y;
  String? _i;
  String? _l;
  String? _tik;

  SocialLinks copyWith({
    String? f,
    String? t,
    String? y,
    String? i,
    String? l,
    String? tik,
  }) =>
      SocialLinks(
        f: f ?? _f,
        t: t ?? _t,
        y: y ?? _y,
        i: i ?? _i,
        l: l ?? _l,
        tik: tik ?? _tik,
      );

  String? get f => _f;

  String? get t => _t;

  String? get y => _y;

  String? get i => _i;

  String? get l => _l;

  String? get tik => _tik;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['f'] = _f;
    map['t'] = _t;
    map['y'] = _y;
    map['i'] = _i;
    map['l'] = _l;
    map['tik'] = _tik;
    return map;
  }
}
