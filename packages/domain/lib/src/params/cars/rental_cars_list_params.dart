import 'package:json_annotation/json_annotation.dart';

import '../../enums/enums.dart';

part 'rental_cars_list_params.g.dart';

@JsonSerializable(includeIfNull: false)
class RentalCarsListParams {
  // @JsonKey(name: "country", includeIfNull: false)
  // String? country;

  @JsonKey(name: "price_type")
  String? priceType;

  @JsonKey(name: "bodytype")
  String? bodyType;

  @JsonKey(name: "car_category_id")
  String? carCategory;

  @JsonKey(name: "transmission")
  String? transmission;

  @JsonKey(name: "door")
  String? doors;

  @JsonKey(name: "fueltype")
  String? fuelType;

  @JsonKey(name: "make")
  String? make;

  @JsonKey(name: "model")
  String? model;

  @JsonKey(name: "location")
  String? pickUpLocation;

  @JsonKey(name: "featured")
  String? featured;

  @JsonKey(name: "min")
  String? min;

  @JsonKey(name: "max")
  String? max;

  @JsonKey(name: "sort_by")
  String? sortBy;

  @JsonKey(name: "per_page")
  String? perPage;

  @JsonKey(name: "page")
  String? page;

  RentalCarsListParams(
      {this.priceType,
      this.bodyType,
      this.make,
      this.model,
      this.pickUpLocation,
      this.min,
      this.max,
      this.transmission,
      this.fuelType,
      this.doors,
      this.sortBy,
      this.perPage,
      this.page,
      this.carCategory,
      this.featured});

  factory RentalCarsListParams.fromJson(Map<String, dynamic> json) =>
      _$RentalCarsListParamsFromJson(json);

  Map<String, dynamic> toJson() => _$RentalCarsListParamsToJson(this);

  static RentalCarsListParams defaultParams(String countryId) =>
      RentalCarsListParams(
          // country: countryId,
           priceType: "daily",
          // bodyType: "2",
          // make: "9",
          // min: "1",
          // max: "120",
          // sortBy: "asc",
          sortBy: SortOrder.PRICE_LOW_HIGH.value,
          perPage: "6",
          page: "1");

  static RentalCarsListParams homeDefaultParams(String countryId) =>
      RentalCarsListParams(
           priceType: "daily",
          // bodyType: "2",
          // make: "9",
          // min: "1",
          // max: "120",
          sortBy: SortOrder.PRICE_LOW_HIGH.value,
          featured: "1",
          perPage: "6",
          page: "1");
}
