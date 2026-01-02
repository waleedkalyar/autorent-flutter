// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingRequest _$BookingRequestFromJson(Map<String, dynamic> json) =>
    BookingRequest(
      couponId: json['coupon'] as String,
      rentalCarId: json['rentalcar_id'] as String,
      pickupId: json['pickup_id'] as String?,
      dropoffId: json['dropoff_id'] as String?,
      selfPickUp: json['self_pickup'] as String?,
      selfDropOff: json['self_dropoff'] as String?,
      pickupDate: json['pickup_date'] as String,
      dropoffDate: json['dropoff_date'] as String,
      additionalServicesIds: (json['additional_id'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      paymentMethod: json['payment_method'] as String,
      paymentType: json['payment_type'] as String,
      device: json['device'] as String,
      paymentId: json['payment_id'] as String,
    );

Map<String, dynamic> _$BookingRequestToJson(BookingRequest instance) =>
    <String, dynamic>{
      'rentalcar_id': instance.rentalCarId,
      if (instance.pickupId case final value?) 'pickup_id': value,
      if (instance.dropoffId case final value?) 'dropoff_id': value,
      'pickup_date': instance.pickupDate,
      'dropoff_date': instance.dropoffDate,
      'additional_id': instance.additionalServicesIds,
      'coupon': instance.couponId,
      if (instance.selfPickUp case final value?) 'self_pickup': value,
      if (instance.selfDropOff case final value?) 'self_dropoff': value,
      'payment_method': instance.paymentMethod,
      'payment_type': instance.paymentType,
      'device': instance.device,
      'payment_id': instance.paymentId,
    };
