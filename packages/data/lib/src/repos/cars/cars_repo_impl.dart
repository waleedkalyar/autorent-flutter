import 'package:data/lib.dart';
import 'package:data/src/network/base/base_request_handler.dart';
import 'package:domain/lib.dart';
import 'package:domain/src/models/body/car_body.dart';
import 'package:domain/src/models/make/car_make.dart';
import 'package:domain/src/models/make/car_model.dart';
import 'package:domain/src/models/price/price_range.dart';
import 'package:domain/src/requests/enquiry/vehicle_enquiry_request.dart';
import 'package:domain/src/responses/base/base_response.dart';
import 'package:domain/src/responses/car/car_detail.dart';
import 'package:domain/src/responses/car/car_response.dart';
import 'package:domain/src/params/cars/rental_cars_list_params.dart';
import 'package:domain/src/sealed/network_result.dart';
import 'package:http/http.dart' as http;

class CarsRepoImpl with BaseRequestHandler implements CarsRepo {
  @override
  Future<NetworkResult<List<CarResponse>>> fetchCarsList() async {
    return handleApiFuture(
      endPoint: CARS_LIST_ENDPOINT,
      methodFunction: http.get,
    );
  }

  @override
  Future<NetworkResult<List<CarMake>>> fetchCarMakes() async {
    return handleApiFuture(
      endPoint: CARS_MAKE_ENDPOINT,
      methodFunction: http.get,
    );
  }

  @override
  Future<NetworkResult<List<CarModel>>> fetchCarModels(int makeId) {
    return handleApiFuture(
        endPoint: "$CARS_MODEL_ENDPOINT/$makeId", methodFunction: http.get);
  }

  @override
  Future<NetworkResult<List<CarBody>>> fetchCarBodies() {
    return handleApiFuture(
      endPoint: CARS_BODY_TYPES_ENDPOINT,
      methodFunction: http.get,
    );
  }

  @override
  Future<NetworkResult<BaseResponse<List<CarResponse>>>> fetchPaginatedCarsList(
      RentalCarsListParams params) async {
    return handleApiFutureWithBase(
        endPoint: RENTAL_CARS_PAGINATED_LIST_ENDPOINT,
        methodFunction: http.get,
        formData: params.toJson());
  }

  @override
  Future<NetworkResult<CarDetail>> fetchCarDetails({required String carSlug, String? countryId}) {
    return handleApiFuture(
        endPoint: "$CAR_DETAIL_ENDPOINT/$carSlug", methodFunction: http.get, countryId: countryId);
  }

  @override
  Future<NetworkResult<PriceRange>> fetchPriceRanges() async {
    return handleApiFuture(
        endPoint:
            CAR_LIST_PRICE_RANGE,
        methodFunction: http.get);
  }

  @override
  Future<NetworkResult<BaseResponse<List<CarResponse>>>> searchCarsList(
      String query) async {
    return handleApiFutureWithBase(
        endPoint: RENTAL_CARS_PAGINATED_LIST_ENDPOINT,
        methodFunction: http.get,
        formData: {
          "country":
              PreferenceManager.getInstance().getCurrentCountry().id.toString(),
          "title": query
        });
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      submitVehicleEnquiry(VehicleEnquiryRequest request) async {
    return handleApiFutureWithBase(
        endPoint: CAR_ENQUIRY_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<List<TransmissionModel>>> fetchTransmissions() async {
    return handleApiFuture(
      endPoint: CARS_TRANSMISSION_TYPES_ENDPOINT,
      methodFunction: http.get,
    );
  }

  @override
  Future<NetworkResult<List<DoorModel>>> fetchDoors() async{
    return handleApiFuture(
      endPoint: CARS_DOORS_ENDPOINT,
      methodFunction: http.get,
    );
  }

  @override
  Future<NetworkResult<List<FuelTypeModel>>> fetchFuelTypes() async {
    return handleApiFuture(
      endPoint: CARS_FUEL_TYPES_ENDPOINT,
      methodFunction: http.get,
    );
  }

  @override
  Future<NetworkResult<List<CarCategory>>> fetchCarCategories() async{
    return handleApiFuture(
      endPoint: CARS_CATEGORIES_ENDPOINT,
      methodFunction: http.get,
    );
  }
}
