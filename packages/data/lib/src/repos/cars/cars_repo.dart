import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

abstract class CarsRepo {
  Future<NetworkResult<List<CarResponse>>> fetchCarsList();

  Future<NetworkResult<BaseResponse<List<CarResponse>>>> fetchPaginatedCarsList(
      RentalCarsListParams params);

  Future<NetworkResult<BaseResponse<List<CarResponse>>>> searchCarsList(String query);

  Future<NetworkResult<List<CarMake>>> fetchCarMakes();
  Future<NetworkResult<List<CarModel>>> fetchCarModels(int makeId);


  Future<NetworkResult<List<CarBody>>> fetchCarBodies();



  Future<NetworkResult<CarDetail>> fetchCarDetails({required String carSlug, String? countryId});

  Future<NetworkResult<PriceRange>> fetchPriceRanges();

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> submitVehicleEnquiry(
      VehicleEnquiryRequest request);


  Future<NetworkResult<List<TransmissionModel>>> fetchTransmissions();

  Future<NetworkResult<List<DoorModel>>> fetchDoors();

  Future<NetworkResult<List<FuelTypeModel>>> fetchFuelTypes();

  Future<NetworkResult<List<CarCategory>>> fetchCarCategories();
}
