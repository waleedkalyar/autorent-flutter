import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileRepo _profileRepo;

  bool _isLoggedIn =
      PreferenceManager.getInstance().getSession().isValidSession();

  bool get isLoggedIn => _isLoggedIn;

  bool _isUserVerified =
      PreferenceManager.getInstance().getSession().isVerified;

  bool get isUserVerified => _isUserVerified;

  ProfileViewModel({required ProfileRepo profileRepo})
      : _profileRepo = profileRepo;

  int _triggerRebuild = 0;

  int get triggerRebuild => _triggerRebuild;

  void forceRebuild() {
    _triggerRebuild++; // Change this value
    notifyListeners();
  }

  Future<void> submitContactUsForm({
    required String name,
    required String email,
    required String phone,
    required String address,
    required String subject,
    required String message,
  }) async {
    ContactRequest request = ContactRequest(
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        name: name,
        subject: subject,
        email: email,
        phone:
            "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$phone",
        address: address,
        message: message);

    var result = await _profileRepo.submitContactForm(request);
    await Future.delayed(const Duration(seconds: 3));
    if (result is NetworkSuccess) {
      return Future.value();
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> submitFeedbackForm({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String message,
  }) async {
    FeedbackRequest request = FeedbackRequest(
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone:
            "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$phone",
        message: message);

    var result = await _profileRepo.submitFeedbackForm(request);
    await Future.delayed(const Duration(seconds: 3));
    if (result is NetworkSuccess) {
      return Future.value();
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> submitCarLeaseForm({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String country,
    required String city,
    required String vehicle,
    required String message,
  }) async {
    CarLeaseRequest request = CarLeaseRequest(
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone:
            "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$phone",
        country: country,
        city: city,
        vehicle: vehicle,
        message: message);

    var result = await _profileRepo.submitCarLeaseForm(request);
    await Future.delayed(const Duration(seconds: 3));
    if (result is NetworkSuccess) {
      return Future.value();
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> submitCorporateLeaseForm({
    required String name,
    required String companyName,
    required String email,
    required String phone,
    required String vehicleInterestedIn,
    required String numberVehicles,
    required String vehicleCategory,
    required String message,
  }) async {
    CorporateLeaseRequest request = CorporateLeaseRequest(
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        name: name,
        companyName: companyName,
        email: email,
        phone:
            "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$phone",
        vehicleInterestedIn: vehicleInterestedIn,
        numberVehicles: numberVehicles,
        vehicleCategory: vehicleCategory,
        message: message);

    // print(request.toJson());
    var result = await _profileRepo.submitCorporateLeaseForm(request);
    await Future.delayed(const Duration(seconds: 3));
    if (result is NetworkSuccess) {
      return Future.value();
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> submitRoadsideLeaseForm({
    required String fName,
    required String lName,
    required String email,
    required String phone,
    required String bookingRefNo,
    required String breakdownLocation,
    required String message,
  }) async {
    RoadsideLeaseRequest request = RoadsideLeaseRequest(
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        firstName: fName,
        lastName: lName,
        email: email,
        phone:
            "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}$phone",
        bookingRefNo: bookingRefNo,
        breakdownLocation: breakdownLocation,
        message: message);

    var result = await _profileRepo.submitRoadsideLeaseForm(request);
    await Future.delayed(const Duration(seconds: 3));
    if (result is NetworkSuccess) {
      return Future.value();
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  List<String> getUserSplitName() {
    if (isUserLoggedIn()) {
      String name = PreferenceManager.getInstance().getSession().name;
      if (name.split(" ").length > 1) {
        return [name.split(" ")[0], name.split(" ")[1]];
      } else {
        return [name, ""];
      }
    } else {
      return ["", ""];
    }
  }

  getAvatarName() {
    // print(PreferenceManager.getInstance().getSession().plainTextToken);
    var name = getUserSplitName();
    String one = name.first.isNotEmpty ? name.first[0].toUpperCase() : "";
    String second = name.last.isNotEmpty ? name.last[0].toUpperCase() : "";
    return "$one$second";
  }

  SessionModel get session => PreferenceManager.getInstance().getSession();

  getFullName() =>
      isUserLoggedIn() ? PreferenceManager.getInstance().getSession().name : "";

  getEmail() => isUserLoggedIn()
      ? PreferenceManager.getInstance().getSession().email
      : "";

  String getPhone() => isUserLoggedIn()
      ? PreferenceManager.getInstance().getSession().phone
      : "";

  SessionModel getSession() => PreferenceManager.getInstance().getSession();

  bool isUserLoggedIn() =>
      PreferenceManager.getInstance().getSession().isValidSession();

  void setIsLoggedIn(bool value) {
    _isLoggedIn = value;
    notifyListeners();
  }

  bool get isPhoneAuthModeEnabled =>
      PreferenceManager.getInstance().getCurrentCountry().isPhoneVerifyEnabled;

  logout() {
    _profileRepo.logout().then((v) {
      PreferenceManager.getInstance().logout();
      _isLoggedIn = isUserLoggedIn();
      forceRebuild();
      notifyListeners();
    }, onError: (e) {});
  }

  void refreshLogin() {
    _isLoggedIn = isUserLoggedIn();
    refreshVerified();
    forceRebuild();
    notifyListeners();
  }

  void refreshVerified() {
    _isUserVerified = PreferenceManager.getInstance().getSession().isVerified;
    notifyListeners();
    forceRebuild();
  }

  Stream<SessionModel> streamCurrentSession() =>
      PreferenceManager.getInstance().streamUserSession();
}
