

import 'dart:convert';

CcAvenueTrackModel ccAvenueTrackModelFromJson(String str) => CcAvenueTrackModel.fromJson(json.decode(str));

String ccAvenueTrackModelToJson(CcAvenueTrackModel data) => json.encode(data.toJson());

class CcAvenueTrackModel {
    CcAvenueTrackModel({
        required this.orderStatus,
        required this.amount,
        required this.orderDatetime,
        required this.currency,
        required this.orderId,
        required this.trackingId,
    });

    String orderStatus;
    String amount;
    DateTime orderDatetime;
    String currency;
    String orderId;
    int trackingId;

    factory CcAvenueTrackModel.fromJson(Map<String, dynamic> json) => CcAvenueTrackModel(
        orderStatus: json["order_status"],
        amount: json["amount"],
        orderDatetime: DateTime.parse(json["order_datetime"]),
        currency: json["currency"],
        orderId: json["order_id"],
        trackingId: json["tracking_id"],
    );

    Map<String, dynamic> toJson() => {
        "order_status": orderStatus,
        "amount": amount,
        "order_datetime": orderDatetime.toIso8601String(),
        "currency": currency,
        "order_id": orderId,
        "tracking_id": trackingId,
    };
}
