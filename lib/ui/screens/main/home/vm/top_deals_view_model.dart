import 'package:data/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:domain/lib.dart';

class TopDealsViewModel extends ChangeNotifier {
  final CarsRepo _carsRepo;

  TopDealsViewModel({required CarsRepo carsRepo}) : _carsRepo = carsRepo;

  RentalCarsListParams params = RentalCarsListParams.homeDefaultParams(
      PreferenceManager.getInstance().getCurrentCountry().id.toString());

  void updateMake(String? carMake) {
    params.make = carMake;
    if (carMake == null) {
      params.featured = "1";
    } else {
      params.featured = "0";
    }
    fetchCarsPaginatedList();
    notifyListeners();
  }

  int getMakeId() =>  int.parse(params.make ?? "0");

  void countryUpdated() async {
    debugPrint("country updated and list updated");
    params = RentalCarsListParams.homeDefaultParams(
        PreferenceManager.getInstance().getCurrentCountry().id.toString());
    await fetchCarsPaginatedList();

    notifyListeners();
  }

  void refresh() async{
    await fetchCarsPaginatedList();
    notifyListeners();
  }



  Future<List<CarResponse>> fetchCarsPaginatedList() async {
    //  print("country Id -> params -> ${params.country}");
    var data = await _carsRepo.fetchPaginatedCarsList(params);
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
      // cars.forEach((car) {
      //   debugPrint(car.id.toString());
      // });
      //
      // debugPrint("cars list size is -> ${cars.length}");
      return Future.value(cars);
      //return cars;
      //notifyListeners();
    } else {
      Future.value([]);
      return [];
    }
  }
}
