import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class PromoCodesViewModel extends ChangeNotifier {
  final BookingRepo _bookingRepo;

  PromoCodesViewModel({required BookingRepo bookingRepo})
      : _bookingRepo = bookingRepo;

  int _selected = -1;

  final List<CouponModel> _coupons = [];

  int get selected => _selected;

  CouponModel? _selectedCoupon;

  set selectedCoupon(CouponModel? value)  => _selectedCoupon = value;

  CouponModel? get selectedCoupon => _selectedCoupon;

  set selected(int value) {
    _selected = value;
    _selectedCoupon = _coupons[_selected];
    notifyListeners();
  }

  void clearCoupon() {
    _selected = -1;
    _selectedCoupon = null;
    notifyListeners();
  }

  Future<List<CouponModel>> fetchCoupons(int carId) async {
    //print("fetch promos");
    var result = await _bookingRepo.fetchCoupon(carId);
    if (result.isSuccess) {
      var list = (result as NetworkSuccess).data as List<dynamic>;
      List<CouponModel> coupons = [];
      for (var element in list) {
        coupons.add(CouponModel.fromJson(element));
      }
      _coupons.clear();
      _coupons.addAll(coupons);
      return Future.value(coupons);
    } else if (result.isError) {
      var error = (result as NetworkError).message;
      return Future.error(error);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<CouponModel> applyCustomCoupon(String couponCode, int carId) async {
    var result = await _bookingRepo.checkCoupon(couponCode, carId);
    if (result.isSuccess) {
      _selected = -1;
      _selectedCoupon = CouponModel.fromJson((result as NetworkSuccess).data);
     _selected = _coupons.indexWhere((cop) => cop.code == _selectedCoupon?.code);
      notifyListeners();
      return Future.value(
          CouponModel.fromJson((result as NetworkSuccess).data));
    } else if (result.isError) {
      var error = (result as NetworkError).message;
      return Future.error(error);
    } else {
      return Future.error("Something went wrong!");
    }
  }
}
