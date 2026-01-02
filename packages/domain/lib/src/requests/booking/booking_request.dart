import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'booking_request.g.dart';

@JsonSerializable()
class BookingRequest {
  // @JsonKey(name: "country_id")
  // final String countryId;

  @JsonKey(name: "rentalcar_id")
  final String rentalCarId;

  @JsonKey(name: "pickup_id", includeIfNull: false)
  String? pickupId;

  @JsonKey(name: "dropoff_id", includeIfNull: false)
  String? dropoffId;

  @JsonKey(name: "pickup_date")
  final String pickupDate;

  @JsonKey(name: "dropoff_date")
  final String dropoffDate;

  // @JsonKey(name: "customer_id")
  // final String customerId;

  @JsonKey(name: "additional_id")
  final List<String> additionalServicesIds;

  @JsonKey(name: "coupon")
  final String couponId;

  @JsonKey(name: "self_pickup", includeIfNull: false)
  String? selfPickUp;

  @JsonKey(name: "self_dropoff", includeIfNull: false)
  String? selfDropOff;

  @JsonKey(name: "payment_method")
  final String paymentMethod;

  @JsonKey(name: "payment_type")
  final String paymentType;

  @JsonKey(name: "device")
  final String device;

  @JsonKey(name: "payment_id")
  final String paymentId;

  BookingRequest(
      {required this.couponId,
      required this.rentalCarId,
      this.pickupId,
      this.dropoffId,
      this.selfPickUp,
      this.selfDropOff,
      required this.pickupDate,
      required this.dropoffDate,
      required this.additionalServicesIds,
      required this.paymentMethod,
      required this.paymentType,
      required this.device,
      required this.paymentId});

  factory BookingRequest.fromJson(Map<String, dynamic> json) =>
      _$BookingRequestFromJson(json);

  Map<String, dynamic> toJson() {
    var formData = _$BookingRequestToJson(this);
    if (formData.containsKey('additional_id')) {
      formData['additional_id'] = jsonEncode(formData['additional_id']);
    }
    return formData;
  }
}
