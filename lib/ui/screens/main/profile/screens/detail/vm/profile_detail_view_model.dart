import 'dart:io';

import 'package:autorent/ui/utils/common.dart';
import 'package:dart_scope_functions/dart_scope_functions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class ProfileDetailViewModel extends ChangeNotifier {
  final ProfileRepo _profileRepo;

  ProfileDetailViewModel({required ProfileRepo profileRepo})
      : _profileRepo = profileRepo;

  UserModel? _userModel;

  UserModel? get userModel => _userModel;

  bool updateProfileInfo = false;

  Future<void> submitProfileUpdate(
      String userCountry,
      String state,
      String city,
      String postalCode,
      String visaStatus,
      String residentId,
      String residentCountry,
      String residentExpiry,
      String idFrontUrl,
      String idBackUrl,
      String passportNumber,
      String passportCountry,
      String passportExpiry,
      String licenceNumber,
      String licenceCountry,
      String licenceExpiry,
      bool validLicence,
      bool validPassport,
      bool validAge,
      bool newsLetter,
      bool validCreditCard,
      bool acceptTerms,
      String passportUrl,
      String licenceFrontUrl,licenceBackUrl) async {

    updateProfileInfo = false;


    //debugPrint("updateProfileInfo passport expiry date -> $passportExpiry");
   //debugPrint("updateProfileInfo passport expiry date after server -> ${passportExpiry.toServerUploadTime("dd/MM/yy","yyyy-MM-dd")}");

    ProfileDetailRequest request = ProfileDetailRequest(
        userId: PreferenceManager.getInstance()
            .getSession()
            .customerId.toString(),
        country: userCountry,
        countryId:
            PreferenceManager.getInstance().getCurrentCountry().id.toString(),
        city: city,
        address: "$city $state",
        state: state,
        postalCode: postalCode,
        visaStatus: visaStatus,
        emiratesId: residentId.isNotEmpty ? residentId : null,
        residentPlace: residentCountry,
        residentExpiry: residentExpiry,
        licenseNumber: licenceNumber,
        licenseExpiry: licenceExpiry,
        licensePlace: licenceCountry,
        passportNumber: passportNumber,
        passportExpiry: passportExpiry,
        passportPlace: passportCountry,
        validLicense: validLicence ? "1" : "0",
        validVisa: validPassport ? "1" : "0",
        validAge: validAge ? "1" : "0",
        terms: acceptTerms ? "1" : "0",
        newsLetter: newsLetter ? "1" : "0",
        validCreditCard: validCreditCard ? "1" : "0",
        method: "PUT");

    //print(request.toJson());

    Map<String, File> files = {};

    if(idFrontUrl.isNotEmpty) {
      files["resident_front"] = File(idFrontUrl);
    }
    if(idBackUrl.isNotEmpty) {
      files["resident_back"] = File(idBackUrl);
    }

    files["passport_upload"] = File(passportUrl);
    files["license_front"] = File(licenceFrontUrl);
    files["license_back"] = File(licenceBackUrl);

    try {
      var result = await _profileRepo.updateProfileDetails(request, files);

      if (result is NetworkSuccess) {
        //print((result as NetworkSuccess).data);
        //await fetchUserDetails();
        updateProfileInfo = true;
        notifyListeners();
        updateProfileInfo = false;
        PreferenceManager.getInstance().let((pref){
          SessionModel session = pref.getSession();
          session.isDocumentsVerified = true;
          pref.saveUserSessionInPref(session);
        });
       return Future.value();
      } else if (result is NetworkError) {
        //print((result as NetworkError).message);
       return Future.error((result as NetworkError).message);
      }
    } catch (e) {
      //print("Exception -> $e");
      return Future.error("Something Went Wrong, $e");
    }
  }

  Future<UserModel> fetchUserDetails() async {
    // print(
    //     "customer id -> ${PreferenceManager.getInstance().getSession().customerId}");
   // print("customer token -> ${PreferenceManager.getInstance().getSession().plainTextToken}");
    var data = await _profileRepo.fetchUserDetail(
        PreferenceManager.getInstance().getSession().customerId);
    if (data is NetworkError) {
      return Future.error((data as NetworkError).message);
    } else if (data is NetworkSuccess) {
      // print((data as NetworkSuccess).data);
      UserModel userModel = UserModel.fromJson((data as NetworkSuccess).data);
      _userModel = userModel;
      PreferenceManager.getInstance().saveUserModelInPref(userModel);
      return Future.value(userModel);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<String> updateUserInfo(
      String firstName, String lastName, String phone) async {
    updateProfileInfo = false;
    notifyListeners();
    var data = await _profileRepo.updateProfileInfo(firstName, lastName, phone);
    if (data is NetworkError) {
      print((data as NetworkError).message);
      return Future.error((data as NetworkError).message);
    } else if (data is NetworkSuccess) {
      // print((data as NetworkSuccess).data);
      await fetchUserDetails();
      PreferenceManager.getInstance().let((manager) {
        manager.saveUserSessionInPref(manager.getSession().copyWith(
            name: "${userModel?.firstName ?? ''} ${userModel?.lastName ?? ''}",
            phone: userModel?.phone ?? ''));
      });
      updateProfileInfo = true;
      notifyListeners();
      //updateProfileInfo = false;
      //notifyListeners();
      return Future.value("Data Updated successfully!");
    } else {
      return Future.error("Something went wrong!");
    }
  }

  UserModel getUserInfo() => PreferenceManager.getInstance().getCurrentUser();

  SessionModel getSessionInfo() => PreferenceManager.getInstance().getSession();
}
