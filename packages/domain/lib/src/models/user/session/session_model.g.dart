// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionModel _$SessionModelFromJson(Map<String, dynamic> json) => SessionModel(
      plainTextToken: json['plainTextToken'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      isVerified: json['isVerified'] as bool? ?? false,
      isDocumentsVerified: json['isDocumentsVerified'] as bool? ?? false,
      customerId: (json['customerId'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );

Map<String, dynamic> _$SessionModelToJson(SessionModel instance) =>
    <String, dynamic>{
      'plainTextToken': instance.plainTextToken,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'isVerified': instance.isVerified,
      'isDocumentsVerified': instance.isDocumentsVerified,
      'customerId': instance.customerId,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
    };
