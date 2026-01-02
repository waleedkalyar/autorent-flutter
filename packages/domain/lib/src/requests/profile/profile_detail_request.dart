import 'package:json_annotation/json_annotation.dart';

part 'profile_detail_request.g.dart';

@JsonSerializable()
class ProfileDetailRequest {
  @JsonKey(name: "user_id")
  final String userId;

  @JsonKey(name: "country_id")
  final String countryId;

  @JsonKey(name: "country")
  final String country;

  @JsonKey(name: "city")
  final String city;

  @JsonKey(name: "address")
  final String address;

  @JsonKey(name: "state")
  final String state;

  @JsonKey(name: "postal_code")
  final String postalCode;

  @JsonKey(name: "visa_status")
  final String visaStatus;

  @JsonKey(name: "emirates_id", required: false, includeIfNull: false,)
  final String? emiratesId;

  @JsonKey(name: "resident_place", required: false, includeIfNull: false,)
  final String? residentPlace;

  @JsonKey(name: "resident_expiry", required: false, includeIfNull: false,)
  final String? residentExpiry;

  @JsonKey(name: "license_number")
  final String licenseNumber;

  @JsonKey(name: "license_expiry")
  final String licenseExpiry;

  @JsonKey(name: "license_place")
  final String licensePlace;

  @JsonKey(name: "passport_number")
  final String passportNumber;

  @JsonKey(name: "passport_expiry")
  final String passportExpiry;

  @JsonKey(name: "passport_place")
  final String passportPlace;

  @JsonKey(name: "valid_license")
  final String validLicense;

  @JsonKey(name: "valid_visa")
  final String validVisa;

  @JsonKey(name: "valid_cc")
  final String validCreditCard;

  @JsonKey(name: "valid_age")
  final String validAge;

  @JsonKey(name: "newsletter")
  final String newsLetter;

  @JsonKey(name: "terms")
  final String terms;

  @JsonKey(name: "_method")
  final String method;

  // @JsonKey(name: "license_upload")
  // final String licenseUpload;
  //
  // @JsonKey(name: "passport_upload")
  // final String passportUpload;

  ProfileDetailRequest({
   required this.country,
    required this.userId,
    required this.countryId,
    required this.city,
    required this.address,
    required this.state,
    required this.postalCode,
    required this.visaStatus,
    required this.emiratesId,
    required this. residentPlace,
    required this.residentExpiry,
    required this.licenseNumber,
    required this.licenseExpiry,
    required this.licensePlace,
    required this.passportNumber,
    required this.passportExpiry,
    required this.passportPlace,
    required this.validLicense,
    required this.validVisa,
    this.validCreditCard = "0",
    required this.validAge,
    this.newsLetter = "0",
    required this.terms,
    required this.method,
    // required this.licenseUpload,
    // required this.passportUpload
  });

  factory ProfileDetailRequest.fromJson(Map<String, dynamic> json) =>
      _$ProfileDetailRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDetailRequestToJson(this);
}
