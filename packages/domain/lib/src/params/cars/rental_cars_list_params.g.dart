// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rental_cars_list_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RentalCarsListParams _$RentalCarsListParamsFromJson(
        Map<String, dynamic> json) =>
    RentalCarsListParams(
      priceType: json['price_type'] as String?,
      bodyType: json['bodytype'] as String?,
      make: json['make'] as String?,
      model: json['model'] as String?,
      pickUpLocation: json['location'] as String?,
      min: json['min'] as String?,
      max: json['max'] as String?,
      transmission: json['transmission'] as String?,
      fuelType: json['fueltype'] as String?,
      doors: json['door'] as String?,
      sortBy: json['sort_by'] as String?,
      perPage: json['per_page'] as String?,
      page: json['page'] as String?,
      carCategory: json['car_category_id'] as String?,
      featured: json['featured'] as String?,
    );

Map<String, dynamic> _$RentalCarsListParamsToJson(
        RentalCarsListParams instance) =>
    <String, dynamic>{
      if (instance.priceType case final value?) 'price_type': value,
      if (instance.bodyType case final value?) 'bodytype': value,
      if (instance.carCategory case final value?) 'car_category_id': value,
      if (instance.transmission case final value?) 'transmission': value,
      if (instance.doors case final value?) 'door': value,
      if (instance.fuelType case final value?) 'fueltype': value,
      if (instance.make case final value?) 'make': value,
      if (instance.model case final value?) 'model': value,
      if (instance.pickUpLocation case final value?) 'location': value,
      if (instance.featured case final value?) 'featured': value,
      if (instance.min case final value?) 'min': value,
      if (instance.max case final value?) 'max': value,
      if (instance.sortBy case final value?) 'sort_by': value,
      if (instance.perPage case final value?) 'per_page': value,
      if (instance.page case final value?) 'page': value,
    };
