import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class CarDetailViewModel extends ChangeNotifier {
  final CarsRepo _carsRepo;

  CarDetailViewModel({required CarsRepo carsRepo}) : _carsRepo = carsRepo;

  PriceMode? _priceMode;

  PriceMode? get priceMode => _priceMode;

  CarDetail? _carDetail;

  CarDetail? get carDetails => _carDetail;
  String? _carSlug;

  bool _isLoadingDetails = false;

  bool get isLoadingDetails => _isLoadingDetails;

  setPriceMode(PriceMode mode) {
    _priceMode = mode;
    notifyListeners();
  }

  setPriceModeByDuration(int duration) {
    if (duration < 7) {
      _priceMode = PriceMode.DAILY;
    } else if (duration < 30) {
      _priceMode = PriceMode.WEEKLY;
    } else {
      _priceMode = PriceMode.MONTHLY;
    }
    notifyListeners();
  }

  setInitPriceMode(PriceMode mode) {
    if (priceMode == null) {
      _priceMode = mode;
      notifyListeners();
    }
  }

  Future<CarDetail> getCarDetails(String carSlug) async {
    //print("car slug details -> $_carDetail");
    // print("car slug $carSlug, already slug -> $_carSlug");
    // uncomment if want to only show previously load data
    // if (carSlug == _carSlug && _carDetail != null) {
    //   return Future.value(_carDetail!);
    // }


    if (carSlug != _carSlug || _carDetail == null){
      _isLoadingDetails = true;
      //await Future.delayed(Duration(seconds: 10));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners(); // Notify listeners after the build phase
      });
    }

    _carSlug = carSlug;


    var data = await _carsRepo.fetchCarDetails(carSlug: carSlug);
    //await Future.delayed(const Duration(seconds: 3));
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      //  debugPrint(msg);
      _isLoadingDetails = false;
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      try {
        // debugPrint("Going to NetworkSuccess details are -> ${(data as NetworkSuccess).data}");
        CarDetail detail = CarDetail.fromJson((data as NetworkSuccess).data);
        _carDetail = detail;
        _isLoadingDetails = false;
        notifyListeners();
        return Future.value(detail);
        // return Future.value(detail);
      } catch (e) {
        _isLoadingDetails = false;
        notifyListeners();
        return Future.error(e);
      }
    } else {
      //debugPrint("Going to else error");
      _isLoadingDetails = false;
      notifyListeners();
      return Future.error("Something went wrong");
    }
  }




  List<PriceMode> getActiveModes() {
    if(_carDetail== null){
      return [];
    }
    var currentCountry = PreferenceManager.getInstance().getCurrentCountry();

    List<PriceMode> activeModes = [];
    if(_carDetail!.isDailyActive && currentCountry.isDailyPriceActive){
      activeModes.add(PriceMode.DAILY);
    }
    if(_carDetail!.isWeeklyActive && currentCountry.isWeeklyPriceActive){
      activeModes.add(PriceMode.WEEKLY);
    }
    if(_carDetail!.isMonthlyActive && currentCountry.isMonthlyPriceActive){
      activeModes.add(PriceMode.MONTHLY);
    }

    return activeModes;
  }


  isLoggedIn() => PreferenceManager.getInstance().getSession().isValidSession();

  isVerifiedEmail() => PreferenceManager.getInstance().getSession().isVerified;

  isDocumentsVerified() =>
      PreferenceManager.getInstance().getSession().isDocumentsVerified;

  isNeedToShowBookingNote() => PreferenceManager.getInstance().getCurrentCountry().bookingNote != null;
  getBookingNote() => PreferenceManager.getInstance().getCurrentCountry().bookingNote ?? "";
}
