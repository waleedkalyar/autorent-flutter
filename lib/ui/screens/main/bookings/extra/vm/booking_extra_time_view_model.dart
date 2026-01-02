import 'package:autorent/ui/screens/main/carrent/sheets/ottu/ottu_checkout_sheet.dart';
import 'package:autorent/ui/screens/others/payment/payment_web_view_screen.dart';
import 'package:autorent/ui/utils/cc_avenue.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';

class BookingExtraTimeViewModel extends ChangeNotifier {
  final BookingRepo _bookingRepo;
  final CarsRepo _carsRepo;

  BookingExtraTimeViewModel(
      {required BookingRepo bookingRepo, required CarsRepo carsRepo})
      : _bookingRepo = bookingRepo,
        _carsRepo = carsRepo;

  late DateTime _newDeliveryDate;
  late OrderModel _order;

  PayMethodModel? _paymentMethod;

  PayMethodModel? get paymentMethodSelected => _paymentMethod;

  SelectToPay? _selectToPay;

  SelectToPay? get selectToPay => _selectToPay;


  void paymentMethod(PayMethodModel? paymentMethod) {
    //print("Discount updated");
    // print(paymentMethod?.toJson());
    _paymentMethod = paymentMethod;
    _selectToPay = paymentMethod?.selectedPayment;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

  int duration = 1;

  int orderDuration = 0;

  PriceMode _priceMode = PriceMode.DAILY;

  PriceMode get priceMode => _priceMode;

  bool isLoadingPrices = false;

  Car? _car;
  final List<RentalAdditional> _additionalCharges = [];

  double _unitPricePerMode = 0.0;
  double _extraSubTotal = 0.0;
  double _extraServicesTotal = 0.0;

  double _extraTotal = 0.0;

  double get unitPricePerMode => _unitPricePerMode;

  double get extraSubTotal => _extraSubTotal;

  double get extraServicesTotal => _extraServicesTotal;

  double get extraTotal => _extraTotal;

  void _updateSubtotal() {
    // int totalDuration = duration +orderDuration;

    if (duration < 7) {
      double perDayPrice =
          double.tryParse(_car?.dailysale ?? _car?.daily ?? "0.0") ?? 0;
      _unitPricePerMode = perDayPrice;
      _extraSubTotal = perDayPrice * duration;
      _priceMode = PriceMode.DAILY;
    } else if (duration >= 7 && duration < 30) {
      double perWeekPrice =
          double.tryParse(_car?.weeklysale ?? _car?.weekly ?? "0.0") ?? 0;
      _unitPricePerMode = perWeekPrice;
      double perDayPrice = perWeekPrice / 7;
      _extraSubTotal = perDayPrice * duration;
      _priceMode = PriceMode.WEEKLY;
    } else if (duration >= 30) {
      double perMonthPrice =
          double.tryParse(_car?.weeklysale ?? _car?.weekly ?? "0.0") ?? 0;
      _unitPricePerMode = perMonthPrice;
      double perDayPrice = perMonthPrice / 30;
      _extraSubTotal = perDayPrice * duration;
      _priceMode = PriceMode.MONTHLY;
    }
    //print("subtotal > $_subTotal");
    _refreshExtraServicesTotal();
    // _updateDiscountAmount();
    _refreshTotal();
  }

  void _refreshExtraServicesTotal() {
    _extraServicesTotal = 0.0;
    for (var extra in _additionalCharges) {
      _extraServicesTotal +=
          double.tryParse(extra.getPriceFromDuration(duration)) ?? 0;
    }
    _refreshTotal();
  }

  void _refreshTotal() {
    _extraTotal = extraSubTotal + _extraServicesTotal;
    notifyListeners();
  }

  void setOrder(OrderModel order) {
    _order = order;
    resetBillings();
    _newDeliveryDate = DateTime.parse(order.orderExtensions.isEmpty
        ? order.dropoffDate?.toString() ?? DateTime.now().toIso8601String()
        : order.orderExtensions.last.dropoffDate?.toString() ??
            DateTime.now().toIso8601String());
    _newDeliveryDate = _newDeliveryDate.add(const Duration(days: 1));
    _refreshDuration();
  }

  void _refreshDuration() {
    duration = _newDeliveryDate
        .difference(DateTime.parse(order.orderExtensions.isEmpty
            ? order.dropoffDate?.toString() ?? DateTime.now().toIso8601String()
            : order.orderExtensions.last.dropoffDate?.toString() ??
                DateTime.now().toIso8601String()))
        .inDays;
    // print("refresh Duration -> $duration");
    //_updateSubtotal();// todo skip the calculations and fix with standard daily rate coming from API.
    /*To replace with old calculations just un-comment the __updateSubtotal() function and remove. --NEW CODE --- block*/

    //--------- NEW CODE --------
    _unitPricePerMode = double.parse(order.orderDailyPrice ?? "0.0");
    _extraSubTotal = _unitPricePerMode * duration;
    _extraTotal = _unitPricePerMode * duration;
    //----------------------------------------------
    notifyListeners();
  }

  OrderModel get order => _order;

  DateTime get newDeliveryDate => _newDeliveryDate;

  void setDeliveryDate(DateTime date) {
    _newDeliveryDate = date;
    _refreshDuration();
  }

  void setDuration(int extraDuration) {
    _newDeliveryDate = DateTime.parse(order.orderExtensions.isEmpty
        ? order.dropoffDate?.toString() ?? DateTime.now().toIso8601String()
        : order.orderExtensions.last.dropoffDate?.toString() ??
            DateTime.now().toIso8601String());
    _newDeliveryDate = _newDeliveryDate.add(Duration(days: extraDuration));
    _refreshDuration();
  }

  Future<OrderDetailModel> getOrdersDetail() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isLoadingPrices = true;
      notifyListeners();
    });
    var data = await _bookingRepo.fetchOrderDetails(order.orderId ?? 0);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      debugPrint("network success");
      var json = ((data as NetworkSuccess).data) as Map<String, dynamic>;
      OrderDetailModel model = OrderDetailModel.fromJson(json);
      _priceMode =
          PriceMode.fromValue(model.order?.priceMode ?? PriceMode.DAILY.value);
      _car = model.car;
      orderDuration = model.order?.duration ?? 0;
      _additionalCharges.clear();

      await getCarDetails(_car?.slug ?? "", model.order?.countryId?.toString(),
          model.additionalCharges ?? []);
      //_updateSubtotal();//todo: un comment in case of calculations
      notifyListeners();
      isLoadingPrices = false;
      notifyListeners();
      return Future.value(model);
    } else {
      isLoadingPrices = false;
      notifyListeners();
      return Future.error("Something went wrong!");
    }
  }

  Future<CarDetail> getCarDetails(String carSlug, String? countryId,
      List<AdditionalCharges> charges) async {
    var data =
        await _carsRepo.fetchCarDetails(carSlug: carSlug, countryId: countryId);
    //await Future.delayed(const Duration(seconds: 3));
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      //  debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      try {
        // debugPrint("Going to NetworkSuccess details are -> ${(data as NetworkSuccess).data}");
        CarDetail detail = CarDetail.fromJson((data as NetworkSuccess).data);
        _additionalCharges.clear();

        var orderAdditional = charges.map((charge) {
          try {
            return detail.rentalAdditional!
                .firstWhere((a) => a.id == charge.id);
          } catch (_) {
            return null;
          }
        }).whereType<RentalAdditional>().toList();

        _additionalCharges.addAll(orderAdditional);
        return Future.value(detail);
        // return Future.value(detail);
      } catch (e) {
        return Future.error(e);
      }
    } else {
      return Future.error("Something went wrong");
    }
  }

  Future<BookingPaymentResult> submitExtraRequest() async {
    if (_paymentMethod == null) {
      return Future.error("Please select payment method");
    }
    if (order.orderId == 0) {
      return Future.error("Something went wrong!");
    }

    //debugPrint("order id is -> ${order.orderId}");
    var result = await _bookingRepo.submitExtra(
        orderId: order.orderId ?? 0,
        paymentId: _paymentMethod?.id?.toString() ?? "0",
        dropOffDate: newDeliveryDate.toServerUploadTime());
    if (result is NetworkSuccess) {

      var baseResponse = ((result as NetworkSuccess).data as BaseResponse);
      var booking =
          BookingResponse.fromJson(baseResponse.data as Map<String, dynamic>);


      var paySubmitResult = await _bookingRepo.paymentSubmit(
          order.orderId ?? -1, _paymentMethod?.id ?? -1,1);
      if (paySubmitResult is NetworkSuccess) {
        return Future.value(BookingPaymentResult(booking: booking,paymentUrl: (paySubmitResult as NetworkSuccess).data.toString()));
      } else if (paySubmitResult is NetworkError) {
        return Future.error((paySubmitResult as NetworkError).message);
      } else {
        return Future.value(BookingPaymentResult(booking: booking));
      }
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> submitPayment(
      BuildContext context, BookingPaymentResult bookingPaymentResult, ApplePayCcavenueRequest? applePayResult) async {
    var booking = bookingPaymentResult.booking;
    var paymentUrl = bookingPaymentResult.paymentUrl;

   // debugPrint("payment url is -> $paymentUrl");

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
          //     return Future.error(result.message.toString());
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
          orderId: order.orderId?.toString() ?? "0",
          extensionId: booking.orderId.toString(),
          customerId:
              PreferenceManager.getInstance().getSession().customerId.toString(),
          redirectUrl: _paymentMethod?.responseUrl ??
              "https://web.servicemytaxi.com/api/payment-redirect",
          cancelUrl: _paymentMethod?.cancelUrl ??
              "https://web.servicemytaxi.com/api/payment-cancel",
          currencyCode: "${booking.currency}",
          amount: amount,
          rentalCarId: "${order.carId?.toString()}",
          paymentId: _paymentMethod?.id ?? -1,
          isFromExtension: 1,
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
          if (paymentUrl == null || paymentUrl.isEmpty || !paymentUrl.isValidHttpUrl()) {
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
          }catch (e) {
            debugPrint("Error: $e");
            return Future.error("Something went wrong!");
          }

        }
      case "clickpay":
        {
          if (paymentUrl == null || paymentUrl.isEmpty || !paymentUrl.isValidHttpUrl()) {
            return Future.error("Something went wrong!");
          }

          debugPrint(paymentUrl.toString());
          try {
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
          }catch (e) {
            debugPrint("Error: $e");
            return Future.error("Something went wrong!");
          }

        }
      case "credimax":
        {
          if (paymentUrl == null || paymentUrl.isEmpty || !paymentUrl.isValidHttpUrl()) {
            return Future.error("Something went wrong!");
          }

          debugPrint(paymentUrl.toString());
          try {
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
          }catch (e) {
            debugPrint("Error: $e");
            return Future.error("Something went wrong!");
          }

        }

      case "cod":
        {
          var result = await _bookingRepo.paymentSubmit(
              _order.orderId ?? -1, _paymentMethod?.id ?? -1, 1);
          if (result is NetworkSuccess) {
            return Future.value();
          } else if (result is NetworkError) {
            return Future.error((result as NetworkError).message);
          } else {
            return Future.value();
          }
        }
    }
  }

  void resetBillings() {
    _paymentMethod = null;
    _unitPricePerMode = 0;
    _extraSubTotal = 0;
    _extraServicesTotal = 0;
    _extraTotal = 0;
    notifyListeners();
  }
}
