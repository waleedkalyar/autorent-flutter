import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PaymentMethodsViewModel extends ChangeNotifier {
  final BookingRepo _bookingRepo;

  PaymentMethodsViewModel({required BookingRepo bookingRepo})
      : _bookingRepo = bookingRepo;

  int _selected = -1;

  final List<PayMethodModel> _methods = [];

  int get selected => _selected;

  bool get hasSelectedMethodApplePay => _selectedMethod?.isApplePayEnabled ?? false;
  bool get hasSelectedMethodGooglePay => _selectedMethod?.isGooglePayEnabled ?? false;

  PayMethodModel? _selectedMethod;
  SelectToPay? _selectToPay = SelectToPay.card;

  set selectToPay(SelectToPay? value) => _selectToPay = value;


  set selectedMethod(PayMethodModel? value) => _selectedMethod = value;

  PayMethodModel? get selectedMethod => _selectedMethod;
  SelectToPay? get selectToPay => _selectToPay;

  set selected(int value) {
    _selected = value;
    _selectedMethod = _methods[_selected];
    notifyListeners();
  }

  void clearMethods() {
    _selected = -1;
    _selectedMethod = null;
    _selectToPay = null;
    notifyListeners();
  }

  Future<List<PayMethodModel>> fetchPaymentMethods(
      {bool isFromExtra = false, bool isFromInvoice = false}) async {
    debugPrint("fetchPaymentMethods isFromExtra -> $isFromExtra isFromInvoice -> $isFromInvoice");
    var result = await _bookingRepo.fetchPayMethods(isFromExtra, isFromInvoice);

    if (result.isSuccess) {
      var list = (result as NetworkSuccess).data as List<dynamic>;
      // print("Payments list -> ${list.length}");
      List<PayMethodModel> methods = [];
      for (var element in list) {
        // print(element);
        methods.add(PayMethodModel.fromJson(element));
      }
      _methods.clear();
      _methods.addAll(methods);
      return Future.value(methods);
    } else if (result.isError) {
      var error = (result as NetworkError).message;
      return Future.error(error);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  void setSelectedMethodPayType(SelectToPay? payType) {
    debugPrint("setSelectedMethodPayType -> ${payType?.name}, method -> ${_selectedMethod?.method}");
    if(_selectedMethod?.method == "cod"){
      _selectToPay = null;
      _selectedMethod?.selectedPayment = null;
    } else {
      _selectedMethod?.selectedPayment = payType;
      _selectToPay = payType;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });

  }
}
