import 'package:autorent/l10n/app_localizations.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';

class HomeViewModel extends ChangeNotifier {
  final CarsRepo _carsRepo;
  final GeneralRepo _generalRepo;

  HomeViewModel({required CarsRepo carsRepo, required GeneralRepo generalRepo})
      : _carsRepo = carsRepo,
        _generalRepo = generalRepo;

  RentalCarsListParams params = RentalCarsListParams.homeDefaultParams(
      PreferenceManager.getInstance().getCurrentCountry().id.toString());

  CountryChangeListener? _listener;

  final List<SpecialOfferResponse> _specialOffers = [];

  List<SpecialOfferResponse> get specialOffers => _specialOffers;
  bool _isBannerLoading = false;

  bool get isBannerLoading => _isBannerLoading;

  final List<CarBody> _brands = [];

  List<CarBody> get brands => _brands;

  final List<CarBody> _bodies = [];
  final List<CarMake> _makes = [];
  final List<CarCategory> _categories = [];

  List<CarBody> get bodies => _bodies;

  List<CarMake> get carMakes => _makes;

  List<CarCategory> get carCategories => _categories;

  bool _isBrandsLoading = false;

  bool _isCategoriesLoading = false;

  bool get isBrandsLoading => _isBrandsLoading;

  bool get isCategoriesLoading => _isCategoriesLoading;

  int _countryId = PreferenceManager.getInstance().getCurrentCountry().id ?? 0;

  double scrollPosition = 0.0;

  setOnCountryChangeListener(CountryChangeListener listener) {
    _listener = listener;
    debugPrint("listener set ${_listener}");
  }

  Future<List<CarBody>> getCarBodies() async {
    if (bodies.isNotEmpty) {
      return Future.value(_bodies);
    }
    _isBrandsLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
    var data = await _carsRepo.fetchCarBodies();
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      _isBrandsLoading = false;
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarBody> carMakes = [];
      for (var entry in list) {
        carMakes.add(CarBody.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      _isBrandsLoading = false;
      _bodies.addAll(carMakes);
      notifyListeners();
      return Future.value(carMakes);
    } else {
      _isBrandsLoading = false;
      return [];
    }
  }

  Future<List<CarMake>> getCarMakes() async {
    if (carMakes.isNotEmpty) {
      return Future.value(_makes);
    }
    var data = await _carsRepo.fetchCarMakes();
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarMake> carMakes = [];
      for (var entry in list) {
        carMakes.add(CarMake.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      _makes.addAll(carMakes);
      notifyListeners();
      return Future.value(carMakes);
    } else {
      return [];
    }
  }

  Future<List<CarBody>> getHomeBrandsMake() async {
    //debugPrint("getHomeBrandsMake called");
    if (specialOffers.isNotEmpty &&
        _countryId == PreferenceManager.getInstance().getCurrentCountry().id) {
      return Future.value(_brands);
    }
    _brands.clear();
    _bodies.clear();
    // debugPrint("getHomeBrandsMake fetching brands again");
    var makes = _brands.isEmpty ? await getCarBodies() : _brands;
    List<CarBody> brands = [];
    if (makes.isNotEmpty) {
      // if (makes.length > 7) {
      //   brands.addAll(makes.sublist(0, 7));
      //   brands.add(CarBody(
      //       id: 0,
      //       title: "More",
      //       slug: "all",
      //       image: "https://cdn-icons-png.flaticon.com/512/152/152529.png"));
      // } else {
      brands.addAll(makes);
      // }
    }
    //_brands.clear();
    _brands.addAll(brands);
    return brands;
  }

  Future<List<CarResponse>> fetchCarsPaginatedList() async {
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
      debugPrint("cars list size is -> ${cars.length}");
      return Future.value(cars);
      //return cars;
      //notifyListeners();
    } else {
      Future.value([]);
      return [];
    }
  }

  void updateMake(String? carMake) {
    params.make = carMake;
    fetchCarsPaginatedList();
    notifyListeners();
  }

  void updateCountry(CountryModel country) async {
    if (country.id != PreferenceManager.getInstance().getCurrentCountry().id) {
      //Future.delayed(const Duration(seconds: 2));
      PreferenceManager.getInstance().saveCurrentCountryInPref(country);
      _listener?.onChangeCountry();
      //debugPrint("country changed in home view model ${_listener}");
      _specialOffers.clear();
      _categories.clear();
      Future.wait([
      getCarCategories(),
      getSpecialOffer(),
      getHomeBrandsMake()
      ]);
      notifyListeners();
    }
  }

  Future<List<SpecialOfferResponse>> getSpecialOffer() async {
    if (specialOffers.isNotEmpty &&
        _countryId == PreferenceManager.getInstance().getCurrentCountry().id) {
      return Future.value(_specialOffers);
    }
    _isBannerLoading = true;
    // WidgetsBinding.instance.addPostFrameCallback((_){
    //   notifyListeners();
    // });
    try {
      _countryId = PreferenceManager.getInstance().getCurrentCountry().id ?? 0;
      var data = await _generalRepo.fetchSpecialOffer();
      if (data is NetworkError) {
        String msg = (data as NetworkError).message;
        debugPrint(msg);
        _isBannerLoading = false;
        return Future.error(msg);
      } else if (data is NetworkSuccess) {
        List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
       // debugPrint("special offers list size is -> ${list.length}");
        List<SpecialOfferResponse> specialOffers = [];
        for (var entry in list) {
          specialOffers.add(SpecialOfferResponse.fromJson(entry));
        }
        _isBannerLoading = false;
        _specialOffers.clear();
        _specialOffers.addAll(specialOffers);
        return Future.value(specialOffers);
      } else {
        _isBannerLoading = false;
        return Future.error("Something went wrong.");
      }
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<List<CarCategory>> getCarCategories() async {
    //debugPrint("Fetch new categoris method called ()()()()()()()()");
    if (_categories.isNotEmpty && _countryId == PreferenceManager.getInstance().getCurrentCountry().id) {
      return Future.value(_categories);
    }
    _isCategoriesLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchCarCategories();

   // debugPrint("Fetch new categoris from API////-----------------------------------------");

    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      _isCategoriesLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];

    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarCategory> categoriesList = [];
      for (var entry in list) {
        categoriesList.add(CarCategory.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      _categories.addAll(categoriesList);
      _isCategoriesLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return categoriesList;
    } else {
      _isCategoriesLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<void> refresh() async {
    _specialOffers.clear();
    _brands.clear();
    _makes.clear();
    _categories.clear();
    Future.wait([
      getHomeBrandsMake(),
      getSpecialOffer(),
      getCarMakes(),
      getCarCategories()
    ]);
  }
}

abstract class CountryChangeListener {
  void onChangeCountry();
}
