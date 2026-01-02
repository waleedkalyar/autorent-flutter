import 'dart:io';

import 'package:autorent/ui/utils/common.dart';
import 'package:country_ip/country_ip.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pay/pay.dart';
import 'package:autorent/configs/payment_configurations.dart'
    as payment_configurations;

class AppViewModel extends ChangeNotifier {
  final GeneralRepo _generalRepo;
  final ProfileRepo _profileRepo;

  int _selectedPage = 0;

  int get selectedPage => _selectedPage;

  final ValueNotifier<DateTimeRange> dateRangeNotifier;

  final ValueNotifier<AppUpdateModel?> isNeedToUpdate = ValueNotifier(null);

  final Pay _payClient;

  Locale _currentLocale = PreferenceManager.getInstance().getCurrentLocale();

  Locale get currentLocale => _currentLocale;

  Pay get payClient => _payClient;

  Area? _pickUpLocation;
  Area? _dropOffLocation;
  DateTime _startDate =
      DateTime.now().add(const Duration(days: 1)).copyWith(hour: 11, minute: 0);
  DateTime _endDate =
      DateTime.now().add(const Duration(days: 2)).copyWith(hour: 8, minute: 0);
  int _duration = 1;

  bool remindMeLater = false;

  bool _hasApplePayAvailable = false;
  bool _hasGooglePayAvailable = false;

  bool get hasApplePayAvailable => _hasApplePayAvailable;

  bool get hasGooglePayAvailable => _hasGooglePayAvailable;

  AppViewModel(
      {required GeneralRepo generalRepo, required ProfileRepo profileRepo})
      : _generalRepo = generalRepo,
        _profileRepo = profileRepo,
        dateRangeNotifier = ValueNotifier(DateTimeRange(
          start: DateTime.now()
              .add(const Duration(days: 1))
              .copyWith(hour: 11, minute: 0),
          end: DateTime.now()
              .add(const Duration(days: 2))
              .copyWith(hour: 8, minute: 0),
        )),
        _payClient = Pay({
          PayProvider.google_pay: PaymentConfiguration.fromJsonString(
            payment_configurations.defaultGooglePay,
          ),
          PayProvider.apple_pay: PaymentConfiguration.fromJsonString(
            payment_configurations.defaultApplePay,
          ),
        });

  DateTime get startDate => _startDate;

  DateTime get endDate => _endDate;

  int get duration => _duration;

  Area? get pickUpLocation => _pickUpLocation;

  Area? get dropOffLocation => _dropOffLocation;

  PriceMode _priceMode = PriceMode.DAILY;

  PriceMode get priceMode => _priceMode;

  void checkAppleAnfGooglePayAvailability() async {
    _hasApplePayAvailable = await payClient.userCanPay(PayProvider.apple_pay);
    _hasGooglePayAvailable = await payClient.userCanPay(PayProvider.google_pay);
  }

  void setStartEndDates(DateTime start, DateTime end) {
    _startDate = start;
    _endDate = end;
    dateRangeNotifier.value = DateTimeRange(start: _startDate, end: _endDate);
    _refreshDuration();
  }

  void _refreshDuration() {
    _duration = endDate.toDayOfYear() - startDate.toDayOfYear();
    debugPrint("AppViewModel : Duration -> $_duration");

    _refreshModeByDuration();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   notifyListeners();
    // });
  }

  void _refreshModeByDuration() {
    if (_duration < 7 &&
        PreferenceManager.getInstance()
            .getCurrentCountry()
            .isDailyPriceActive) {
      _priceMode = PriceMode.DAILY;
    } else if (_duration >= 7 &&
        _duration < 30 &&
        PreferenceManager.getInstance()
            .getCurrentCountry()
            .isWeeklyPriceActive) {
      _priceMode = PriceMode.WEEKLY;
    } else if (duration >= 30 &&
        PreferenceManager.getInstance()
            .getCurrentCountry()
            .isMonthlyPriceActive) {
      _priceMode = PriceMode.MONTHLY;
    } else {
      _priceMode = PriceMode.DAILY;
    }
  }

  void setPriceMode(PriceMode mode) {
    _priceMode = mode;
    _updateEndDateByPriceMode(mode);
    //print("End date updated -> $endDate");
  }

  void _updateEndDateByPriceMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        _endDate = _startDate
            .add(const Duration(days: 1))
            .copyWith(hour: 8, minute: 0);
        dateRangeNotifier.value =
            DateTimeRange(start: _startDate, end: _endDate);
        break;
      case PriceMode.WEEKLY:
        _endDate = _startDate
            .add(const Duration(days: 7))
            .copyWith(hour: 8, minute: 0);
        dateRangeNotifier.value =
            DateTimeRange(start: _startDate, end: _endDate);
        break;
      case PriceMode.MONTHLY:
        _endDate = _startDate
            .add(const Duration(days: 30))
            .copyWith(hour: 8, minute: 0);
        dateRangeNotifier.value =
            DateTimeRange(start: _startDate, end: _endDate);
        break;
    }
    _refreshDuration();
  }

  void clearDateLocationFilter() {
    // debugPrint("clearDateLocationFilter");
    _startDate = DateTime.now()
        .add(const Duration(days: 1))
        .copyWith(hour: 11, minute: 0);
    _endDate = DateTime.now()
        .add(const Duration(days: 2))
        .copyWith(hour: 8, minute: 0);
    dateRangeNotifier.value = DateTimeRange(start: _startDate, end: _endDate);
    _pickUpLocation = null;
    _dropOffLocation = null;
    _refreshDuration();
  }

  void setPickUpLocation(Area? pickUp) {
    // debugPrint("app pickUpLocation -> $pickUp");
    _pickUpLocation = pickUp;
  }

  void setDropOffLocation(Area? dropOff) {
    //debugPrint("DropOffLocation -> $dropOff");
    _dropOffLocation = dropOff;
  }

  void setSelectedPage(int page) {
    _selectedPage = page;
    notifyListeners();
  }

  void setSelectedPageWithoutNotify(int page) {
    _selectedPage = page;
  }

  Future<void> saveCountriesData() async {
    var data = await _generalRepo.fetchAllCountries();
    if (data is NetworkError) {
     // String msg = (data as NetworkError).message;v
      // debugPrint(msg);
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<CountryModel> countries = [];
      for (var entry in list) {
        countries.add(CountryModel.fromJson(entry));
      }
//print(PreferenceManager.getInstance().getSession().plainTextToken);
      //  debugPrint('user token: ${PreferenceManager.getInstance().getSession().plainTextToken}');
      final countryIpResponse = await CountryIp.find();

      PreferenceManager.getInstance().saveCountriesInPref(countries);
      String isoCode = countryIpResponse?.countryCode.toLowerCase() ?? "ae";

      //print("countryIpResponse : ${PreferenceManager.getInstance().getSession().plainTextToken}");

      if (!PreferenceManager.getInstance().getSession().isValidSession()) {
        await logout();
      }

      CountryModel? defaultCountry = countries.firstWhere(
        (country) => country.iso2?.toLowerCase() == isoCode.toLowerCase(),
        orElse: () => countries.first,
      );
      //   print("default -> ${defaultCountry.toJson()}");
      if (PreferenceManager.getInstance().getCurrentCountry().name == null) {
        PreferenceManager.getInstance()
            .saveCurrentCountryInPref(defaultCountry);
      }
      // debugPrint("cars list size is -> ${cars.length}");
      // await Future.delayed(Duration(seconds: 8));
    }
  }

  updateLocale(Locale locale) {
    PreferenceManager.getInstance().saveSelectedLocal(locale);
    _currentLocale = locale;
    notifyListeners();
  }

  void updateLocaleOnCountryChange() {
    debugPrint("updateLocaleOnCountryChange");
    final currentCountry = PreferenceManager.getInstance().getCurrentCountry();
    final supportedLanguageCodes = currentCountry.languages
        .map((lang) => lang.slug)
        .whereType<String>() // filters out nulls
        .toList();

    if (supportedLanguageCodes.contains(_currentLocale.languageCode)) return;

    const fallbackLocale = Locale('en');
    final newLocale = supportedLanguageCodes.isNotEmpty
        ? Locale(supportedLanguageCodes.first)
        : fallbackLocale;

    updateLocale(newLocale);
  }

  Future<void> logout() async {
    _profileRepo.logout().then((_) {
      PreferenceManager.getInstance().logout();
    });
  }

  Future<Map<String, dynamic>> createStripePaymentIntent(
          String amount, String currency) async =>
      _generalRepo.createStripePaymentIntent(amount, currency,
          dotenv.env['secretKey'] ?? ""); // Future<Map<String,dynamic>>

  Future<LegalInfoModel> getLegalInfoBySlug(String slug) async {
    var data = await _generalRepo.fetchLegalInfoBySlug(slug);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      // debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      return LegalInfoModel.fromJson((data as NetworkSuccess).data);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<PageDetailModel> getPageDetailsBySlug(String slug) async {
    var data = await _generalRepo.fetchPageDetails(slug);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      // debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      // await Future.delayed(const Duration(seconds: 2));//fake time
      return PageDetailModel.fromJson((data as NetworkSuccess).data);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> isNeedToUpdateApp() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appVersion = packageInfo.version;

    debugPrint("App Version local: $appVersion");

    var data = await _generalRepo.getAppVersionInfoFromServer();
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<AppUpdateModel> appUpdates = [];
      for (var element in list) {
        appUpdates.add(AppUpdateModel.fromJson(element));
      }
      bool isAndroid = Platform.isAndroid;
      AppUpdateModel currentPlatformModel = isAndroid
          ? appUpdates.firstWhere((model) => model.type == "android")
          : appUpdates.firstWhere((model) => model.type == "ios");

      if (currentPlatformModel.version != appVersion) {
        isNeedToUpdate.value = currentPlatformModel;
      }
      return Future.value();
    }
  }

  void forceRefresh() {
    notifyListeners();
  }
}
