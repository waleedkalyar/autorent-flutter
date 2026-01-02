import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class CarFiltersViewModel extends ChangeNotifier {
  final CarsRepo _carsRepo;

  final List<CarBody> bodies = [];

  final List<CarMake> makes = [];

  final List<TransmissionModel> transmissions = [];
  final List<FuelTypeModel> fuelTypes = [];
  final List<DoorModel> doors = [];
  final List<CarCategory> categories = [];

  PriceRange? range;

  CarMake? _selectedMake;
  CarModel? _selectedModel;

  CarModel? get carModel => _selectedModel;

  TransmissionModel? _selectedTransmission;
  FuelTypeModel? _selectedFuelType;
  DoorModel? _selectedDoor;


  bool isBodyLoading = false;
  bool isBrandLoading = false;
  bool isPriceRangeLoading = false;

  void setCarMake(CarMake? make) {
    _selectedMake = make;
    _selectedModel = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

  void setCarModel(CarModel? model) {
    _selectedModel = model;
    notifyListeners();
  }

  CarMake? get carMake => _selectedMake;

  CarFiltersViewModel({required CarsRepo carsRepo}) : _carsRepo = carsRepo;

  Future<List<CarBody>> getCarBodies() async {
    if (bodies.isNotEmpty) {
      return Future.value(bodies);
    }

    isBodyLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchCarBodies();

    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarBody> carBodies = [];
      for (var entry in list) {
        carBodies.add(CarBody.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      bodies.addAll(carBodies);
      isBodyLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return carBodies;
    } else {
      isBodyLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<List<CarMake>> getCarMakes() async {
    if (makes.isNotEmpty) {
      return Future.value(makes);
    }
    isBrandLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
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
      makes.addAll(carMakes);
      isBrandLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return carMakes;
    } else {
      isBrandLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<List<CarModel>> getCarModels(int makeId) async {
    var data = await _carsRepo.fetchCarModels(makeId);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarModel> carModels = [];
      for (var entry in list) {
        carModels.add(CarModel.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      return carModels;
    } else {
      return [];
    }
  }

  Future<PriceRange> getPriceRanges() async {
    if (range != null) {
      return Future.value(range);
    }

    isPriceRangeLoading = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchPriceRanges();

    if (data is NetworkSuccess) {
      // print((data as NetworkSuccess).data);
      var priceRange = PriceRange.fromJson((data as NetworkSuccess).data);
      range = priceRange;
      isPriceRangeLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return Future.value(priceRange);
    } else if (data is NetworkError) {
      isPriceRangeLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return Future.error((data as NetworkError).message);
    } else {
      isPriceRangeLoading = false;
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return Future.error("Something went wrong!");
    }
  }

  Future<List<TransmissionModel>> getCarTransmissions() async {
    if (transmissions.isNotEmpty) {
      return Future.value(transmissions);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchTransmissions();

    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<TransmissionModel> trans = [];
      for (var entry in list) {
        trans.add(TransmissionModel.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      transmissions.addAll(trans);
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return trans;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<List<FuelTypeModel>> getCarFuelTypes() async {
    if (fuelTypes.isNotEmpty) {
     // debugPrint("fuel types list size already fetched -> ${fuelTypes.length}");
      return Future.value(fuelTypes);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchFuelTypes();

    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
     // debugPrint("fuel types error -> $msg");
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      //debugPrint("fuel types list api size -> ${list.length}");
      List<FuelTypeModel> fuels = [];
      for (var entry in list) {
        fuels.add(FuelTypeModel.fromJson(entry));
      }
      // debugPrint("cars fuels size is -> ${fuels.length}");
      fuelTypes.addAll(fuels);
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return fuels;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<List<DoorModel>> getCarDoors() async {
    if (doors.isNotEmpty) {
      return Future.value(doors);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchDoors();

    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<DoorModel> carDoors = [];
      for (var entry in list) {
        carDoors.add(DoorModel.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      doors.addAll(carDoors);
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return carDoors;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<List<CarCategory>> getCarCategories() async {
    if (categories.isNotEmpty) {
      return Future.value(categories);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
    var data = await _carsRepo.fetchCarCategories();

    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return [];
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CarCategory> categoriesList = [];
      for (var entry in list) {
        categoriesList.add(CarCategory.fromJson(entry));
      }
      // debugPrint("cars list size is -> ${cars.length}");
      categories.addAll(categoriesList);
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return categoriesList;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => notifyListeners());
      return [];
    }
  }

  Future<void> preFetchFilters() async {
    Future.wait({
     getCarBodies(),
     getCarMakes(),
      getPriceRanges(),
      getCarTransmissions(),
      getCarFuelTypes(),
      getCarDoors(),
      getCarCategories(),
    });
  }

}
