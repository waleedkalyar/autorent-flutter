import 'package:flutter_google_maps_webservices/directions.dart';

class SelfLocation {
  final String placeId;
  final String formattedAddress;
  final Location location;

  SelfLocation(
      {required this.location,
        required this.placeId,
        required this.formattedAddress});

  toJson() => {
    "placeId": placeId,
    "formattedAddress": formattedAddress,
    "location": location.toJson()
  };
}