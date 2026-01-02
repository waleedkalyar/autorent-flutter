import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class CarsListViewModel with ChangeNotifier {
  final CarsRepo _carsRepo;
  final AppViewModel _appViewModel;

  CarsListViewModel(
      {required CarsRepo carsRepo, required AppViewModel appViewModel})
      : _carsRepo = carsRepo,
        _appViewModel = appViewModel;

  Pagination? _page;

  Pagination? get page => _page;

  List<CarResponse> myCars = [];

  RentalCarsListParams params = RentalCarsListParams.defaultParams(
      PreferenceManager.getInstance().getCurrentCountry().id.toString());

  PriceRange defaultPriceRange = PriceRange();

  Future<void> submitCarEnquiryForm({
    required String name,
    required String? companyName,
    required String carId,
    required String email,
    required String phone,
    required String message,
  }) async {
    VehicleEnquiryRequest request = VehicleEnquiryRequest(
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        name: name,
        company: companyName ?? "2",
        email: email,
        vehicle: carId,
        phone:
            "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$phone",
        message: message);
    var result = await _carsRepo.submitVehicleEnquiry(request);
    await Future.delayed(const Duration(seconds: 3));
    if (result is NetworkSuccess) {
      return Future.value();
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<List<CarResponse>> fetchCarsList() async {
    var data = await _carsRepo.fetchCarsList();
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      // debugPrint("network success");
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarResponse> cars = [];
      for (var entry in list) {
        try {
          cars.add(CarResponse.fromJson(entry));
        } catch (e) {
          debugPrint(e.toString());
        }
      }
      // debugPrint("cars list size is -> ${cars.length}");
      myCars.clear();
      myCars.addAll(cars);
      return cars;
    } else {
      return [];
    }
  }

  Future<List<CarResponse>> fetchCarsPaginatedList() async {
    params.page = "1";
    //debugPrint("fetching cars list params -> ${params.toJson().toString()}");
    var data = await _carsRepo.fetchPaginatedCarsList(params);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      // print("network success");
      var base = (data as NetworkSuccess).data as BaseResponse;
      // print(base);
      _page = base.pagination;
      List<dynamic> list = (base.data) as List<dynamic>;
      // debugPrint(list.length);
      List<CarResponse> cars = [];
      for (var entry in list) {
        try {
          cars.add(CarResponse.fromJson(entry));
        } catch (e) {
          debugPrint(e.toString());
        }
      }
      // debugPrint("cars list size is -> ${cars.length}");
      myCars.clear();
      myCars.addAll(cars);
      Future.value(cars);
      return cars;
      //notifyListeners();
    } else {
      Future.value([]);
      return [];
    }
  }

  Future<List<CarResponse>> searchCarsByQuery(String query) async {
    var data = await _carsRepo.searchCarsList(query);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      // print("network success");
      var base = (data as NetworkSuccess).data as BaseResponse;
      // print(base);
      List<dynamic> list = (base.data) as List<dynamic>;
      // debugPrint(list.length);
      List<CarResponse> cars = [];
      for (var entry in list) {
        try {
          cars.add(CarResponse.fromJson(entry));
        } catch (e) {
          debugPrint(e.toString());
        }
      }
      // debugPrint("cars list size is -> ${cars.length}");
      return Future.value(cars);
    } else {
      Future.value([]);
      return [];
    }
  }

  //tod: load more data
  Future<List<CarResponse>> loadMore() async {
    // print("Current page in pagination -> ${_page?.currentPage}");
    int currentPage = _page?.currentPage ?? 1;
    params.page = "${(currentPage + 1)}";
    // print("Current page in pagination requested -> ${params.page}");
    var data = await _carsRepo.fetchPaginatedCarsList(params);
    if (data is NetworkSuccess) {
      // print("network success");
      var base = (data as NetworkSuccess).data as BaseResponse;
      //  print(base);
      _page = base.pagination;
      List<dynamic> list = (base.data) as List<dynamic>;
      // print(list.length);
      List<CarResponse> carsMore = [];
      for (var entry in list) {
        try {
          carsMore.add(CarResponse.fromJson(entry));
        } catch (e) {
          //print(e);
          return [];
        }
      }

      myCars.addAll(carsMore);
      return carsMore;
    } else {
      Future.error("something went wrong");
      return [];
    }
  }

  //tod: refresh list data
  Future<void> refreshList() async {
    await fetchCarsPaginatedList();
  }

  void updateFilterParams(String? carBody, String? carMake, String? carModel, String? carTransmission, String? carDoors ,String? carFuelType,
     String? carCategory, double? minRange, double? maxRange, String rangeType) {
    if(maxRange != null) params.max = maxRange.toString();
    if(minRange != null) params.min = minRange.toString();
    params.make = carMake;
    params.bodyType = carBody;
    params.model = carModel;
    params.transmission = carTransmission;
    params.fuelType = carFuelType;
    params.carCategory = carCategory;
    params.doors = carDoors;
    params.priceType = rangeType;
  }

  void clearFilters() {
    params = RentalCarsListParams.defaultParams(
        PreferenceManager.getInstance().getCurrentCountry().id.toString());
  }

  void setMake(int? makeId) {
    if (makeId != null && makeId != 0) {
      params.make = makeId.toString();
    } else {
      params.make = null;
    }
  }

  void setBody(int? bodyId) {
    if (bodyId != null && bodyId != 0) {
      params.bodyType = bodyId.toString();
    } else {
      params.bodyType = null;
    }
  }

  void setCategory(int? categoryId) {
    if (categoryId != null && categoryId != 0) {
      params.carCategory = categoryId.toString();
    } else {
      params.carCategory = null;
    }
  }


  void filterByLocation() {
    params.pickUpLocation = _appViewModel.pickUpLocation?.id.toString();
    notifyListeners();
  }
}
