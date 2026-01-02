import 'dart:async';
import 'dart:convert';

import 'package:data/src/const/consts.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

class PreferenceManager {
  PreferenceManager._();

  static final PreferenceManager _instance = PreferenceManager._();
  late StreamingSharedPreferences prefs;

  static PreferenceManager getInstance() {
    return _instance;
  }

  Future<void> initSharedPreferences() async {
    prefs = await StreamingSharedPreferences.instance;
  }

  Future<void> saveUserModelInPref(UserModel? userModel) async {
    await prefs.setString(USER_MODEL, jsonEncode(userModel!.toJson()));
  }

  Future<void> saveUserSessionInPref(SessionModel session) async {
    await prefs.setString(USER_SESSION, jsonEncode(session.toJson()));
  }

  Future<void> saveSelectedLocal(Locale local) async {
    await prefs.setString(LANGUAGE_CODE, local.languageCode);
  }

  bool isFirstTimeLaunch() {
    bool isFirst =
        prefs.getBool(IS_FIRST_TIME_LAUNCH, defaultValue: true).getValue();
    //debugPrint("First time launch -> $isFirst");
    prefs.setBool(IS_FIRST_TIME_LAUNCH, false);
    return isFirst;
  }

  void saveCountriesInPref(List<CountryModel> countries) async {
    if (getCurrentCountry().name == null ||
        getCurrentCountry().name?.isEmpty == true) {
      // saveCurrentCountryInPref(countries[0]);
    } else {
      CountryModel? current =
          countries.firstWhere((c) => c.id == getCurrentCountry().id);
      saveCurrentCountryInPref(current);
    }
    String data =
        jsonEncode(countries.map((country) => country.toJson()).toList());
    await prefs.setString(COUNTRIES_LIST, data);
  }

  void saveCurrentCountryInPref(CountryModel country) async {
    await prefs.setString(CURRENT_COUNTRY, jsonEncode(country.toJson()));
  }

  List<CountryModel> getAllCountries() {
    String countriesData =
        prefs.getString(COUNTRIES_LIST, defaultValue: "[]").getValue();
    return (json.decode(countriesData) as List<dynamic>)
        .map<CountryModel>((item) => CountryModel.fromJson(item))
        .toList();
  }

  Future<bool> deleteUser() async {
    return await prefs.remove(USER_MODEL);
  }

  Future<bool> logout() async {
    await prefs.remove(USER_SESSION);
    return await prefs.remove(USER_MODEL);
  }

  UserModel getCurrentUser() {
    var user = prefs
        .getCustomValue(USER_MODEL,
            defaultValue: UserModel(),
            adapter: JsonAdapter(
              deserializer: (value) =>
                  UserModel.fromJson(value as Map<String, dynamic>),
            ))
        .getValue();
    // var userString =
    //     prefs.getString(USER_MODEL, defaultValue: '{}').getValue();
    //   Map<String, dynamic> user = jsonDecode(userString);
    //   return UserModel.fromJson(user);

    return user;
  }

  SessionModel getSession() {
    return prefs
        .getCustomValue(USER_SESSION,
            defaultValue: SessionModel.empty,
            adapter: JsonAdapter(
              deserializer: (value) =>
                  SessionModel.fromJson(value as Map<String, dynamic>),
            ))
        .getValue();
  }

  CountryModel getCurrentCountry() {
    return prefs
        .getCustomValue(CURRENT_COUNTRY,
            defaultValue: CountryModel.empty,
            adapter: JsonAdapter(
              deserializer: (value) =>
                  CountryModel.fromJson(value as Map<String, dynamic>),
            ))
        .getValue();
  }

  Locale getCurrentLocale()  {
   return Locale( prefs.getString(LANGUAGE_CODE, defaultValue: 'en').getValue());
  }

  // String getCurrentUserToken() {
  //   return prefs
  //       .getCustomValue(USER_MODEL,
  //           defaultValue: UserModel.empty,
  //           adapter: JsonAdapter(
  //             deserializer: (value) =>
  //                 UserModel.fromJson(value as Map<String, dynamic>),
  //           ))
  //       .getValue()
  //       .token;
  // }

  String getDummyToken() {
    return "6|5jbh4XtjtXvF7Bu7or4205zOuY1kFLbCLtNemGxBd6eb6328";
  }

  Stream<UserModel> streamCurrentUser() async* {
    prefs.getString(USER_MODEL, defaultValue: '{}').listen((value) async* {
      Map<String, dynamic> user = jsonDecode(value);
      yield UserModel.fromJson(user);
    });
  }

  Stream<CountryModel> streamCurrentCountry() async* {
    prefs.getString(CURRENT_COUNTRY, defaultValue: '{}').listen((value) async* {
      Map<String, dynamic> user = jsonDecode(value);
      yield CountryModel.fromJson(user);
    });
  }

  Stream<Locale> streamCurrentLocale() async* {
    prefs.getString(LANGUAGE_CODE, defaultValue: 'en').listen((value) async* {
      yield Locale(value);
    });
  }

  Stream<SessionModel> streamUserSession() async* {
    prefs.getString(USER_SESSION, defaultValue: '{}').listen((value) async* {
      Map<String, dynamic> session = jsonDecode(value);
      yield SessionModel.fromJson(session);
    });
  }
}
