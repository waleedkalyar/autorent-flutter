import 'package:domain/lib.dart';
import 'dart:typed_data';

abstract class BookingRepo {
  Future<NetworkResult<BaseResponse<BookingResponse?>>> submitBooking(
      BookingRequest request);

  Future<NetworkResult<OrderModel>> fetchOrdersList();

  Future<NetworkResult<OrderDetailModel>> fetchOrderDetails(int orderId);

  Future<NetworkResult<List<CouponModel>>> fetchCoupon(int carId);

  Future<NetworkResult<CouponModel>> checkCoupon(String couponCode, int carId);

  Future<NetworkResult<PayMethodModel>> fetchPayMethods(bool isExtension, bool isInvoice);

  Future<NetworkResult<BaseResponse<String?>>> submitTransaction(
      TransactionRequest request);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>> paymentSubmit(
      int orderId, int paymentId, int? extensionId);

  Future<NetworkResult<BaseResponse<BookingResponse>>> submitExtra(
      {required int orderId,
      required String paymentId,
      required String dropOffDate});

  Future<NetworkResult<InvoiceModel>> fetchInvoice(String orderId);

  Future<NetworkResult<BaseResponse<Map<String, dynamic>>>>
      requestForCollection(int orderId, String remarks, String date);

  Future<(Uint8List, int)> fetchFileFromUrl(String url);
}
