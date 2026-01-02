

import 'dart:convert';

BookingResponse bookingResponseFromJson(String str) => BookingResponse.fromJson(json.decode(str));

String bookingResponseToJson(BookingResponse data) => json.encode(data.toJson());

class BookingResponse {
    BookingResponse({
         this.orderCode,
         this.totalAmount,
         this.currency,
         this.orderId,
        this.paymentId
    });

    String? orderCode;
    double? totalAmount;
    String? currency;
    int? orderId;
    int? paymentId;

    factory BookingResponse.fromJson(Map<dynamic, dynamic> json) => BookingResponse(
        orderCode: json["order_code"] is String ? json["order_code"] : '',
        totalAmount: double.tryParse(json["total_amount"].toString()) ?? 0,
        currency: json["currency"] ?? '',
        orderId: int.tryParse(json["order_id"].toString()) ?? 0,
        paymentId: int.tryParse(json["payment_id"].toString()) ?? 0,
    );

    Map<dynamic, dynamic> toJson() => {
        "order_code": orderCode,
        "total_amount": totalAmount,
        "currency": currency,
        "order_id": orderId,
        "payment_id": paymentId,
    };
}
