
import 'dart:ffi';
import 'dart:typed_data';

import 'package:data/src/helpers/preference_manager.dart';
import 'package:data/src/network/base/base_request_handler.dart';
import 'package:data/src/repos/bookings/bookings_repo.dart';
import 'package:domain/lib.dart';

import '../../const/consts.dart';
import 'package:http/http.dart' as http;

class BookingRepoImpl extends BookingRepo with BaseRequestHandler {
  @override
  Future<NetworkResult<BaseResponse<BookingResponse?>>> submitBooking(
      BookingRequest request) async {
    return handleApiFutureWithBase(
        endPoint: SUBMIT_BOOKING_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson(),
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<OrderModel>> fetchOrdersList() async {
    return handleApiFuture(
        endPoint: ORDERS_LIST_ENDPOINT,
        methodFunction: http.get,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<OrderDetailModel>> fetchOrderDetails(int orderId) async {
    return handleApiFuture(
        endPoint: "$ORDERS_DETAIL_ENDPOINT/$orderId",
        methodFunction: http.get,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<List<CouponModel>>> fetchCoupon(int carId) {
    return handleApiFuture(
        endPoint: "$COUPON_ENDPOINT/$carId",
        methodFunction: http.get,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<CouponModel>> checkCoupon(
      String couponCode, int carId) async {
    return handleApiFuture(
        endPoint: CHECK_COUPON_ENDPOINT,
        formData: {"code": couponCode, "rentalcar_id": carId.toString()},
        methodFunction: http.post,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<PayMethodModel>> fetchPayMethods(
      bool isExtension, bool isInvoice) async {
    return handleApiFuture(
        endPoint: PAYMENT_METHODS_ENDPOINT,
        methodFunction: http.post,
        formData: {"extension": isExtension ? "1" : "0", "is_invoice": isInvoice ? "1" : "0"},
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<BaseResponse<String?>>> submitTransaction(
      TransactionRequest request) async {
    return handleApiFutureWithBase(
        endPoint: SUBMIT_TRANSACTION_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson(),
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> paymentSubmit(
      int orderId, int paymentId, int? extensionId) async {
    return handleApiFuture(
        endPoint: SUBMIT_PAYMENT_ENDPOINT,
        methodFunction: http.post,
        formData: {"order_id": "${orderId}", "payment_id": "${paymentId}", "extension": "$extensionId"},
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<BaseResponse<BookingResponse>>> submitExtra(
      {required int orderId,
      required String paymentId,
      required String dropOffDate}) async {
    return handleApiFutureWithBase(
        endPoint: SUBMIT_EXTRA_ENDPOINT,
        methodFunction: http.post,
        formData: {
          "order_id": "${orderId}",
          "payment_id": paymentId,
          "dropoff_date": dropOffDate
        },
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<InvoiceModel>> fetchInvoice(String orderId) async {
    return handleApiFuture(
        endPoint: "${INVOICE_ENDPOINT}/$orderId",
        methodFunction: http.get,
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      requestForCollection(int orderId, String remarks, String date) async {
    return handleApiFutureWithBase(
        endPoint: COLLECTION_REQUEST_ENDPOINT,
        methodFunction: http.post,
        formData: {"order_id": "$orderId", "remark": remarks, "datetime": date},
        authorizationToken:
            PreferenceManager.getInstance().getSession().plainTextToken);
  }

  @override
  Future<(Uint8List, int)> fetchFileFromUrl(String url) async {
    var response = await http.get(Uri.parse(url));
    return (response.bodyBytes, response.statusCode);
  }
}
