// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpRequest _$SignUpRequestFromJson(Map<String, dynamic> json) =>
    SignUpRequest(
      countryId: json['country_id'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      confirmPassword: json['c_password'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      phone: json['phone'] as String,
      fcmToken: json['fcmToken'] as String,
    );

Map<String, dynamic> _$SignUpRequestToJson(SignUpRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'c_password': instance.confirmPassword,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
      'country_id': instance.countryId,
      'fcmToken': instance.fcmToken,
    };
