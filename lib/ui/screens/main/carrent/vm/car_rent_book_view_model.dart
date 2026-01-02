import 'dart:convert';
import 'dart:io';

import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/ottu/ottu_checkout_sheet.dart';
import 'package:autorent/ui/screens/others/payment/payment_web_view_screen.dart';
import 'package:autorent/ui/utils/cc_avenue.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent_place_picker/lib.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
class CarRentBookViewModel extends ChangeNotifier {
  final BookingRepo _bookingRepo;
  final AppViewModel _appViewModel;

  CarDetail? _selectedCar;
  PriceMode _priceMode = PriceMode.DAILY;

  DateTime _startDate =
  DateTime.now().add(const Duration(days: 1)).copyWith(hour: 11, minute: 0);
  DateTime _endDate =
  DateTime.now().add(const Duration(days: 2)).copyWith(hour: 8, minute: 0);

  Area? _pickUpLocation;
  Area? _dropOffLocation;

  SelfLocation? _selfPickUp;
  SelfLocation? _selfDropOff;

  CouponModel? _discountCoupon;

  PayMethodModel? _paymentMethod;

  PayMethodModel? get paymentMethodSelected => _paymentMethod;

  bool _hasApplePay = false;
  bool _hasGooglePay = false;

  bool get hasApplePay => _hasApplePay;

  bool get hasGooglePay => _hasGooglePay;

  void discountCoupon(CouponModel? coupon) {
    //print("Discount updated");
    _discountCoupon = coupon;
    _updateDiscountAmount();
  }

  bool isPartialAndLessThen10() {
    if (paymentMethodSelected != null) {
      if (paymentMethodSelected?.type == PaymentType.PARTIAL) {
        int percentage =
            int.tryParse(paymentMethodSelected?.percentage ?? "0") ?? 0;
        double partialAmount = (total * percentage) / 100;
        if (partialAmount < 10.0) {
          return true;
        } else {
          return false;
        }
      } else {
        return false;
      }
    } else {
      return false;
    }
  }

  String percentage() => paymentMethodSelected?.percentage ?? "0";

  String percentWithCurrency() {
    if (paymentMethodSelected != null) {
      if (paymentMethodSelected?.type == PaymentType.PARTIAL) {
        int percentage =
            int.tryParse(paymentMethodSelected?.percentage ?? "0") ?? 0;
        double partialAmount = (total * percentage) / 100;
        if (partialAmount < 10) {
          return "$partialAmount".toCurrencyWithPosition();
        } else {
          return "";
        }
      } else {
        return "";
      }
    } else {
      return "";
    }
  }

  void paymentMethod(PayMethodModel? paymentMethod) {
    //print("Discount updated");
    // print(paymentMethod?.toJson());
    _paymentMethod = paymentMethod;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
  }

  final List<RentalAdditional> _extraServices = [];

  List<RentalAdditional> get extraServices => _extraServices;

  // bill calculation amounts:
  double _total = 0.0;

  //the subtotal will have the amount of all selected days and rent only
  double _subTotal = 0.0;
  double _extraServicesTotal = 0.0;
  double _unitPricePerMode = 0.0;
  double _discountAmount = 0.0;

  double _taxAmount = 0.0;

  int _duration = 1;

  // CarRentBookViewModel({required BookingRepo bookingRepo})
  //     : _bookingRepo = bookingRepo;

  CarRentBookViewModel(
      {required BookingRepo bookingRepo, required AppViewModel appViewModel})
      : _bookingRepo = bookingRepo,
        _appViewModel = appViewModel;

  void setCarSelected(CarDetail car) {
    // debugPrint("Car selected");
    //print(PreferenceManager.getInstance().getSession().plainTextToken);
    _clearSessionalSelections();
    _selectedCar = car;
    _discountCoupon = null;
    checkAppleAnfGooglePayAvailability();
    setDatesFromApp();
    // _updateSubtotal();
  }

  _clearSessionalSelections() {
    _pickUpLocation = null;
    _dropOffLocation = null;
    _paymentMethod = null;
    _selfPickUp = null;
    _selfDropOff = null;
    //_appViewModel.setPickUpLocation(null);
    //_appViewModel.setDropOffLocation(null);
  }

  void setCarSelectedFromListCar(CarResponse car) {
    _selectedCar = CarDetail.fromJson(car.toJson());
    _refreshExtraServicesTotal();
  }

  void setPriceMode(PriceMode mode) {
    _priceMode = mode;
    _updateEndDateByPriceMode(mode);
    //print("End date updated -> $endDate");
  }

  void setStartEndDates(DateTime start, DateTime end) {
     _startDate = start;
     _endDate = end;
     _appViewModel.setStartEndDates(_startDate, _endDate);
     _refreshDuration();
     _updateSubtotal();
  }

  void setPickUpLocation(Area? pickUp) {
    _pickUpLocation = pickUp;
    _appViewModel.setPickUpLocation(pickUp);
  }

  void setPickUpSelfLocation(SelfLocation pickup) {
    _selfPickUp = pickup;
    _pickUpLocation = null;
    _appViewModel.setPickUpLocation(null);
  }

  void setDropOffLocation(Area? dropOff) {
    _dropOffLocation = dropOff;
    _appViewModel.setDropOffLocation(dropOff);
  }

  void setDropOffSelfLocation(SelfLocation dropOff) {
    _selfDropOff = dropOff;
    _dropOffLocation = null;
    _appViewModel.setDropOffLocation(null);
  }

  bool isSelfPickUp() {
    if (_extraServices.isEmpty) return false;
    return _extraServices.any((element) =>
    element.serviceType == "delivery" && element.conditional == "map"); // 6 is id of collection extra service
  }

  bool isSelfDropOff() {
    if (_extraServices.isEmpty) return false;
    return _extraServices.any((element) =>
    element.serviceType == "collection" && element.conditional == "map"); // 5 is id of delivery extra service
  }

  void setStartEndDatesWithPickUpDropOffLocations(DateTime start, DateTime end,
      Area pickup, Area dropOff) {
    _startDate = start;
    _endDate = end;
    _pickUpLocation = pickup;
    _dropOffLocation = dropOff;
    _appViewModel.setStartEndDates(_startDate, _endDate);
    _appViewModel.setPickUpLocation(pickup);
    _appViewModel.setDropOffLocation(dropOff);
    _refreshDuration();
    _updateSubtotal();
  }

  void setExtraServices(List<RentalAdditional> extras) {
    _extraServices.clear();
    _extraServices.addAll(extras);
    _refreshExtraServicesTotal();
  }

  void addExtraService(RentalAdditional extra) {
    // debugPrint("already have Additional -> ${isAlreadyHaveExtraService(extra)}");
    if (isAlreadyHaveExtraService(extra)) {
      removeExtraService(extra);
    }
    _extraServices.add(extra);

    // _extraServices.forEach((s) => debugPrint("Services are -> ${s.title}"));

    _refreshExtraServicesTotal();
  }

  void removeExtraService(RentalAdditional extra) {
    _extraServices.removeWhere((service) => service.title == extra.title);
    _refreshExtraServicesTotal();
  }

  bool isAlreadyHaveExtraService(RentalAdditional extra) =>
      _extraServices
          .where((e) => e.title == extra.title)
          .isNotEmpty;

  CarDetail? get selectedCar => _selectedCar;

  PriceMode? get priceMode => _priceMode;

  DateTime get startDate => _startDate;

  DateTime get endDate => _endDate;

  Area? get pickUpLocation => _pickUpLocation;

  Area? get dropOffLocation => _dropOffLocation;

  SelfLocation? get selfPickUp => _selfPickUp;

  SelfLocation? get selfDropOff => _selfDropOff;

  double get subTotal => _subTotal;

  double get extraServicesTotal => _extraServicesTotal;

  int get extraServicesCount => _extraServices.length;

  double get unitPrice => _unitPricePerMode;

  double get total => _total;

  int get duration => _duration;

  double get discount => _discountAmount;

  double get taxAmount => _taxAmount;

  bool get isNeedToShowTax =>
      PreferenceManager
          .getInstance()
          .getCurrentCountry()
          .taxStatus == 'Y';

  String get taxLabel =>
      PreferenceManager
          .getInstance()
          .getCurrentCountry()
          .taxLabel ??
          "Govt Tax";

  String get taxPercent =>
      PreferenceManager
          .getInstance()
          .getCurrentCountry()
          .taxRate
          .toString();

  void _updateEndDateByPriceMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        _endDate = _startDate
            .add(const Duration(days: 1))
            .copyWith(hour: 8, minute: 0);
        break;
      case PriceMode.WEEKLY:
        _endDate = _startDate
            .add(const Duration(days: 7))
            .copyWith(hour: 8, minute: 0);
        break;
      case PriceMode.MONTHLY:
        _endDate = _startDate
            .add(const Duration(days: 30))
            .copyWith(hour: 8, minute: 0);
        break;
    }
    _refreshDuration();
    _updateSubtotal();
    _refreshExtraServicesTotal();
    _updateSubtotal();
  }

  void _updateSubtotal() {
    if (_duration < 7 && PreferenceManager
        .getInstance()
        .getCurrentCountry()
        .isDailyPriceActive) {
      double perDayPrice = double.tryParse(
          _selectedCar?.dailysale ?? _selectedCar?.daily ?? "0.0") ??
          0;
      _unitPricePerMode = perDayPrice;
      _subTotal = perDayPrice * _duration;
      _priceMode = PriceMode.DAILY;
    } else if (_duration >= 7 && _duration < 30 && PreferenceManager
        .getInstance()
        .getCurrentCountry()
        .isWeeklyPriceActive) {
      double perWeekPrice = double.tryParse(
          _selectedCar?.weeklysale ?? _selectedCar?.weekly ?? "0.0") ??
          0;
      _unitPricePerMode = perWeekPrice;
      double perDayPrice = perWeekPrice / 7;
      _subTotal = perDayPrice * _duration;
      _priceMode = PriceMode.WEEKLY;
    } else if (_duration >= 30 && PreferenceManager
        .getInstance()
        .getCurrentCountry()
        .isMonthlyPriceActive) {
      double perMonthPrice = double.tryParse(
          _selectedCar?.monthlysale ?? _selectedCar?.monthly ?? "0.0") ??
          0;
      _unitPricePerMode = perMonthPrice;
      double perDayPrice = perMonthPrice / 30;
      _subTotal = perDayPrice * _duration;
      _priceMode = PriceMode.MONTHLY;
    } else {
      double perDayPrice = double.tryParse(
          _selectedCar?.dailysale ?? _selectedCar?.daily ?? "0.0") ??
          0;
      _unitPricePerMode = perDayPrice;
      _subTotal = perDayPrice * _duration;
      _priceMode = PriceMode.DAILY;
    }
    //print("subtotal > $_subTotal");
    _refreshExtraServicesTotal();
    _updateDiscountAmount();
    _refreshTotal();
  }

  void updateTaxAmount() {
    if (PreferenceManager
        .getInstance()
        .getCurrentCountry()
        .taxStatus == "Y") {
      int percent =
          PreferenceManager
              .getInstance()
              .getCurrentCountry()
              .taxRate ?? 0;
      _taxAmount =
          ((_subTotal - _discountAmount + _extraServicesTotal) * percent) / 100;
    } else {
      _taxAmount = 0.0;
    }
  }

  void _updateDiscountAmount() {
    _discountAmount = 0.0;
    if (_discountCoupon != null) {
      if (_discountCoupon?.type == CouponType.PERCENTAGE &&
          _discountCoupon?.value != null) {
        _discountAmount = ((_subTotal + _extraServicesTotal) *
            (double.parse(_discountCoupon?.value ?? "1.00")) /
            100.0);
      } else {
        _discountAmount = double.parse(_discountCoupon?.value ?? "0.00");
      }
    }

    _refreshTotal();
  }

  void _refreshExtraServicesTotal() {
    _extraServicesTotal = 0.0;
    // debugPrint("extra services duration -> ${_duration}");
    for (var extra in _extraServices) {
      _extraServicesTotal +=
          double.tryParse(extra.getPriceFromDuration(_duration)) ?? 0;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
    _refreshTotal();
  }

  void clearExtraServices() {
    _extraServices.clear();
    _refreshExtraServicesTotal();
  }

  void _refreshDuration() {
    var difference = endDate.difference(startDate);
    _duration = difference.inDays + 1; //to add start date
     debugPrint("_refreshDuration Duration is -> $_duration");
    _refreshExtraServicesTotal();
    _updateSubtotal();
  }

  void _refreshTotal() {
    updateTaxAmount();
    _total = _subTotal - _discountAmount + _extraServicesTotal;
    if (PreferenceManager
        .getInstance()
        .getCurrentCountry()
        .taxStatus == "Y") {
      _total = _total + taxAmount;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

  Future<BookingPaymentResult?> submitBooking() async {
    _refreshExtraServicesTotal();

    try {
      if (pickUpLocation == null && _selfPickUp == null) {
        return Future.error("Please enter pickup location");
      } else if (dropOffLocation == null && _selfDropOff == null) {
        return Future.error("Please enter drop off location");
      }
      if (paymentMethodSelected == null) {
        return Future.error("Please select payment method");
      }

      //String ipv4 = await Ipify.ipv4();
      // debugPrint("IP address -> $ipv4");

      String device = "";
      if (Platform.isAndroid) {
        device = "Android";
      }
      if (Platform.isIOS) {
        device = "IOS";
      }

      // debugPrint("device -> $device");
      // debugPrint("customer id -> ${ PreferenceManager.getInstance()
      //  .getSession().customerId.toString()}");
      //  print(PreferenceManager.getInstance().getSession().plainTextToken);

      //  print("Pickup -> ${startDate.toServerUploadTime()}");
      //  print("DropOff -> ${endDate.toServerUploadTime()}");
      BookingRequest request = BookingRequest(
          couponId: _discountCoupon?.code.toString() ?? "",
          rentalCarId: selectedCar?.id.toString() ?? "",
          pickupId: pickUpLocation?.id.toString(),
          dropoffId: dropOffLocation?.id.toString(),
          selfPickUp: jsonEncode(_selfPickUp?.toJson()).toString(),
          selfDropOff: jsonEncode(_selfDropOff?.toJson()).toString(),
          pickupDate: startDate.toServerUploadTime(),
          dropoffDate: endDate.toServerUploadTime(),
          additionalServicesIds: _extraServices.map((s) => "${s.id}").toList(),
          device: device,
          paymentMethod: _paymentMethod?.method ?? "",
          paymentType: _paymentMethod?.type?.value ?? "",
          paymentId: _paymentMethod?.id.toString() ?? "-1");

      debugPrint(request.toJson().toString());

      var result = await _bookingRepo.submitBooking(request);

      if (result is NetworkSuccess) {
        // String message =
        //     ((result as NetworkSuccess).data as BaseResponse<dynamic>)
        //             .message ??
        //         "booking created successfully!";
        var baseResponse = ((result as NetworkSuccess).data as BaseResponse);
        //debugPrint("base data -> ${baseResponse.data}");
        var booking =
        BookingResponse.fromJson(baseResponse.data as Map<String, dynamic>);

        // debugPrint("booking -> ${booking.toJson()}");
        if (_paymentMethod?.method.toString().toLowerCase() == "cod") {
          return Future.value(BookingPaymentResult(booking: booking));
        } else {
          var paySubmitResult = await _bookingRepo.paymentSubmit(
              booking.orderId ?? -1, _paymentMethod?.id ?? -1, 0);
          if (paySubmitResult is NetworkSuccess) {
            return Future.value(BookingPaymentResult(
                booking: booking,
                paymentUrl:
                (paySubmitResult as NetworkSuccess).data.toString()));
          } else if (paySubmitResult is NetworkError) {
            return Future.error((result as NetworkError).message);
          } else {
            return Future.value(BookingPaymentResult(booking: booking));
          }
        }

        //return Future.value(booking);
      } else if (result is NetworkError) {
        return Future.error((result as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<void> submitPayment(BuildContext context,
      BookingPaymentResult bookingPaymentResult,
      ApplePayCcavenueRequest? applePayResult) async {
    var booking = bookingPaymentResult.booking;
    var paymentUrl = bookingPaymentResult.paymentUrl;
    switch (_paymentMethod?.method.toString().toLowerCase()) {
      case "stripe":
        {
          // await context.makeStripePayment(
          //     _total.toStringAsFixed(0), "${PreferenceManager
          //     .getInstance()
          //     .getCurrentCountry()
          //     .currency}",  (result) async {
          //     print(result.toJson());
          //   await _submitTransaction(result);
          //   if (result.status == true) {
          //     return  Future.value(result.message);
          //   } else {
          //     return Future.error(result.me
          //
          //     ssage.toString());
          //   }
          // });
          break;
        }
      case "ottu":
      //todo: pay by ottu sdk... implementation pending
        context.showMyModelBottomSheet(
            bottomSheet: const OttuCheckoutSheet(), dismissible: true);
        break;
      case "ccavenue":
        double amount = booking.totalAmount ?? 0.0;

        if (paymentMethodSelected?.type == PaymentType.PARTIAL) {
          int percentage =
              int.tryParse(paymentMethodSelected?.percentage ?? "0") ?? 0;
          double partialAmount = (amount * percentage) / 100;
          debugPrint("partial amount of $percentage% is -> $partialAmount");
          amount = partialAmount;
        }
        var result = await context.payWithCCAvenue(
            orderId: booking.orderId.toString(),
            extensionId: booking.orderId.toString(),
            customerId: PreferenceManager
                .getInstance()
                .getSession()
                .customerId
                .toString(),
            redirectUrl: _paymentMethod?.responseUrl ??
                "https://web.servicemytaxi.com/api/payment-redirect",
            cancelUrl: _paymentMethod?.cancelUrl ??
                "https://web.servicemytaxi.com/api/payment-cancel",
            currencyCode: "${booking.currency}",
            amount: amount,
            rentalCarId: "${_selectedCar?.id.toString()}",
            paymentId: _paymentMethod?.id ?? -1,
            applePayResult: applePayResult
        );

        if (result != null) {
          return Future.value();
          // remove old submit transaction code because redirect url is is providing data
          /*return await _submitTransaction(
              booking: booking,
              transactionAmount: amount,
              transactionId: result.trackingId.toString(),
              transactionDateTime: result.orderDatetime.toIso8601String(),
              transactionStatus: result.orderStatus);*/
        } else {
          return Future.error("Something went wrong!");
        }

      case "nbo":
        {
          if (paymentUrl == null ||
              paymentUrl.isEmpty ||
              !paymentUrl.isValidHttpUrl()) {
            return Future.error("Something went wrong!");
          }

          debugPrint(paymentUrl.toString());
          try {
            var result = await Navigator.of(context)
                .pushNamed(PaymentWebViewScreen.route, arguments: {
              "title": "NBO Payment",
              "payment_url": paymentUrl,
              "success_redirect_url": _paymentMethod?.responseUrl
            });

            if (result == true) {
              return Future.value();
            } else {
              return Future.error("Something went wrong!");
            }
          } catch (e) {
            debugPrint("Error: $e");
            return Future.error("Something went wrong!");
          }
        }

      case "clickpay":
        {
          if (paymentUrl == null ||
              paymentUrl.isEmpty ||
              !paymentUrl.isValidHttpUrl()) {
            return Future.error("Something went wrong!");
          }

          debugPrint(paymentUrl.toString());
          try {
            // debugPrint("Response URL -> ${_paymentMethod?.responseUrl}");
            // debugPrint("Cancel URL -> ${_paymentMethod?.cancelUrl}");
            var result = await Navigator.of(context)
                .pushNamed(PaymentWebViewScreen.route, arguments: {
              "title": "ClickPay Payment",
              "payment_url": paymentUrl,
              "success_redirect_url": _paymentMethod?.responseUrl
            });

            if (result == true) {
              return Future.value();
            } else {
              return Future.error("Something went wrong!");
            }
          } catch (e) {
            debugPrint("Error: $e");
            return Future.error("Something went wrong!");
          }
        }

      case "credimax":
        {
          if (paymentUrl == null ||
              paymentUrl.isEmpty ||
              !paymentUrl.isValidHttpUrl()) {
            return Future.error("Something went wrong!");
          }

          debugPrint(paymentUrl.toString());
          try {
            // debugPrint("Response URL -> ${_paymentMethod?.responseUrl}");
            // debugPrint("Cancel URL -> ${_paymentMethod?.cancelUrl}");
            var result = await Navigator.of(context)
                .pushNamed(PaymentWebViewScreen.route, arguments: {
              "title": "Credimax Payment",
              "payment_url": paymentUrl,
              "success_redirect_url": _paymentMethod?.responseUrl
            });

            if (result == true) {
              return Future.value();
            } else {
              return Future.error("Something went wrong!");
            }
          } catch (e) {
            debugPrint("Error: $e");
            return Future.error("Something went wrong!");
          }
        }

      case "cod":
        {
          return Future.value();
          //   var result = await _bookingRepo.paymentSubmit(
          //       booking.orderId ?? -1, _paymentMethod?.id ?? -1,0);
          //   if (result is NetworkSuccess) {
          //     return Future.value();
          //   } else if (result is NetworkError) {
          //     return Future.error((result as NetworkError).message);
          //   } else {
          //     return Future.value();
          //   }
        }
    }

    Future<void> _submitTransaction({required BookingResponse booking,
      required double transactionAmount,
      required String transactionId,
      required String transactionDateTime,
      required String transactionStatus}) async {
      TransactionRequest request = TransactionRequest(
        rentalcarId: selectedCar?.id.toString(),
        orderId: booking.orderId.toString(),
        orderCode: booking.orderCode,
        tranRef: transactionId,
        tranType: "sale",
        tranTypeCode: "1",
        tranAuthMsg: transactionStatus,
        tranAmount: transactionAmount.toStringAsFixed(2),
        tranCurrency: booking.currency,
        tranDescription: "Payment for booking ${booking.orderCode}",
        tranCartid: booking.orderCode,
        paymentMethod: paymentMethodSelected?.type?.value,
        tranTest: "0",
      );

      // debugPrint("Transaction request -> ${request.toJson()}");

      var result = await _bookingRepo.submitTransaction(request);
      if (result.isSuccess) {
        return Future.value();
      } else if (result.isError) {
        debugPrint("error -> ${(result as NetworkError).message}");
        return Future.error((result as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    }
  }

  String getTotalAmountByPaymentMethod() {
    if (paymentMethodSelected?.type == PaymentType.PARTIAL) {
      int percentage =
          int.tryParse(paymentMethodSelected?.percentage ?? "0") ?? 0;
      double partialAmount = (total * percentage) / 100;
      debugPrint("partial amount of $percentage% is -> $partialAmount");
      return partialAmount.to2DecimalString();
    } else {
      return total.to2DecimalString();
    }
  }

  void setDatesFromApp() {
    // debugPrint("setDatesFromApp called pickUpLocation -> $_pickUpLocation");
    _startDate = _appViewModel.startDate;
    _endDate = _appViewModel.endDate;
    _pickUpLocation = _appViewModel.pickUpLocation;
    _dropOffLocation = _appViewModel.dropOffLocation;


    //debugPrint("set dates from app -> $_startDate, $_endDate, $_pickUpLocation, $_dropOffLocation");
   var pickupAdditional = hasUnSelectedExtraServiceByType(_pickUpLocation?.type ?? "", "pickup");
   var dropoffAdditional = hasUnSelectedExtraServiceByType(_dropOffLocation?.type ?? "", "dropoff");
   if(pickupAdditional!= null) {
      addExtraService(pickupAdditional);
   }
   if(dropoffAdditional != null) {
     addExtraService(dropoffAdditional);
   }

    _refreshDuration();
  }

  void checkAppleAnfGooglePayAvailability() async {
    _hasApplePay = _appViewModel.hasApplePayAvailable;
    _hasGooglePay = _appViewModel.hasGooglePayAvailable;
  }

  RentalAdditional? hasUnSelectedExtraServiceByType(String type, String popupType) {
    var rentalAdditionals = selectedCar?.rentalAdditional ?? [];
    //debugPrint("rental additonals -> ${rentalAdditionals.length}");
    //var relevantId = (popupType == "pickup") ? "13" : "14"; //13 ==delivery 14 ==collection  // 13 is id of airport delivery && 14 is id of airport pickup// turn condition reverse
    var relevantServiceType = (popupType == "pickup") ? "delivery" : "collection";
    //debugPrint("rentalAdditionals -> ${rentalAdditionals.length}");
    if (rentalAdditionals.isEmpty) {
      return null;
    }
    RentalAdditional? relevantAdditional = rentalAdditionals
        .where((element) => (element.conditional == type && element.serviceType == relevantServiceType))
        .cast<RentalAdditional?>()
        .firstOrNull;

    //debugPrint("rentalAdditionals -> relevent additonal ${relevantAdditional?.title}");

    if(relevantAdditional == null) {
      return null;
    }
    RentalAdditional? alreadyContainItem = _extraServices.where((element) => element.id == relevantAdditional.id)
       .cast<RentalAdditional?>()
       .firstOrNull;

    //debugPrint("rentalAdditionals -> alreadyContainItem ${alreadyContainItem?.title}");

    if(alreadyContainItem != null){
      return null;
    } else {
      return relevantAdditional;
    }
  }


  RentalAdditional? hasSelectedExtraServiceByType(String popupType) {
   // debugPrint("hasSelectedExtraServiceByType -> pickupLocation type -> ${_appViewModel.pickUpLocation?.type}, dropoffLocation type -> ${_appViewModel.pickUpLocation?.type}");
    var rentalAdditionals = selectedCar?.rentalAdditional ?? [];
   // var relevantId = (popupType == "pickup") ? "13" : "14"; // 13 is id of airport delivery && 14 is id of airport pickup// turn condition reverse
    var relevantServiceType = (popupType == "pickup") ? "delivery" : "collection";
    var type = (popupType == "pickup") ? _pickUpLocation?.type : _dropOffLocation?.type;
    //debugPrint("relevant Id -> $relevantId, type -> $type");
    if (rentalAdditionals.isEmpty) {
      return null;
    }
    RentalAdditional? relevantAdditional = rentalAdditionals
        .where((element) => (element.conditional == type && element.serviceType == relevantServiceType))
        .cast<RentalAdditional?>()
        .firstOrNull;

    // debugPrint("rentalAdditionals -> relevent additonal ${relevantAdditional?.title}");

    if(relevantAdditional == null) {
      return null;
    }
    RentalAdditional? alreadyContainItem = _extraServices.where((element) => element.id == relevantAdditional.id)
        .cast<RentalAdditional?>()
        .firstOrNull;

    // debugPrint("rentalAdditionals -> alreadyContainItem ${alreadyContainItem?.title}");

    if(alreadyContainItem != null){
      return relevantAdditional;
    } else {
      return null;
    }
  }

 List<PriceMode> getActiveModes() {
    if(_selectedCar== null){
      return [];
    }
   var currentCountry = PreferenceManager.getInstance().getCurrentCountry();

    List<PriceMode> activeModes = [];
    if(_selectedCar!.isDailyActive && currentCountry.isDailyPriceActive){
      activeModes.add(PriceMode.DAILY);
    }
    if(_selectedCar!.isWeeklyActive && currentCountry.isWeeklyPriceActive){
      activeModes.add(PriceMode.WEEKLY);
    }
    if(_selectedCar!.isMonthlyActive && currentCountry.isMonthlyPriceActive){
      activeModes.add(PriceMode.MONTHLY);
    }

    return activeModes;
  }

  }
