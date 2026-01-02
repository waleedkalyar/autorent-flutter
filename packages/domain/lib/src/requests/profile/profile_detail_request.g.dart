// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_detail_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileDetailRequest _$ProfileDetailRequestFromJson(
        Map<String, dynamic> json) =>
    ProfileDetailRequest(
      country: json['country'] as String,
      userId: json['user_id'] as String,
      countryId: json['country_id'] as String,
      city: json['city'] as String,
      address: json['address'] as String,
      state: json['state'] as String,
      postalCode: json['postal_code'] as String,
      visaStatus: json['visa_status'] as String,
      emiratesId: json['emirates_id'] as String?,
      residentPlace: json['resident_place'] as String?,
      residentExpiry: json['resident_expiry'] as String?,
      licenseNumber: json['license_number'] as String,
      licenseExpiry: json['license_expiry'] as String,
      licensePlace: json['license_place'] as String,
      passportNumber: json['passport_number'] as String,
      passportExpiry: json['passport_expiry'] as String,
      passportPlace: json['passport_place'] as String,
      validLicense: json['valid_license'] as String,
      validVisa: json['valid_visa'] as String,
      validCreditCard: json['valid_cc'] as String? ?? "0",
      validAge: json['valid_age'] as String,
      newsLetter: json['newsletter'] as String? ?? "0",
      terms: json['terms'] as String,
      method: json['_method'] as String,
    );

Map<String, dynamic> _$ProfileDetailRequestToJson(
        ProfileDetailRequest instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'country_id': instance.countryId,
      'country': instance.country,
      'city': instance.city,
      'address': instance.address,
      'state': instance.state,
      'postal_code': instance.postalCode,
      'visa_status': instance.visaStatus,
      if (instance.emiratesId case final value?) 'emirates_id': value,
      if (instance.residentPlace case final value?) 'resident_place': value,
      if (instance.residentExpiry case final value?) 'resident_expiry': value,
      'license_number': instance.licenseNumber,
      'license_expiry': instance.licenseExpiry,
      'license_place': instance.licensePlace,
      'passport_number': instance.passportNumber,
      'passport_expiry': instance.passportExpiry,
      'passport_place': instance.passportPlace,
      'valid_license': instance.validLicense,
      'valid_visa': instance.validVisa,
      'valid_cc': instance.validCreditCard,
      'valid_age': instance.validAge,
      'newsletter': instance.newsLetter,
      'terms': instance.terms,
      '_method': instance.method,
    };
