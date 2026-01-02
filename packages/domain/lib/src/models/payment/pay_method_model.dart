library;

import 'dart:convert';

import '../../../lib.dart';

PayMethodModel paymentMethodModelFromJson(String str) =>
    PayMethodModel.fromJson(json.decode(str));

String paymentMethodModelToJson(PayMethodModel data) =>
    json.encode(data.toJson());

enum PaymentType {
  FULL("full"),
  PARTIAL("partial");

  final String value;

  const PaymentType(this.value);

  static PaymentType fromValue(String value) {
    return PaymentType.values.firstWhere(
      (priceMode) => priceMode.value == value,
    );
  }
}

class PayMethodModel {
  PayMethodModel({
    this.id,
    this.apple,
    this.method,
    this.name,
    this.link,
    this.linkTest,
    this.description,
    this.google,
    this.type,
    this.percentage,
    this.responseUrl,
    this.cancelUrl,
    this.selectedPayment,
  });

  int? id;
  String? apple;
  String? method;
  String? name;
  String? link;
  String? linkTest;
  String? description;
  String? google;
  PaymentType? type;
  String? percentage;
  String? responseUrl;
  String? cancelUrl;

  SelectToPay? selectedPayment;


  bool get isApplePayEnabled => apple == "Y";
  bool get isGooglePayEnabled => google == "Y";

  factory PayMethodModel.fromJson(Map<dynamic, dynamic> json) => PayMethodModel(
        id: json["id"],
        apple: json["apple"],
        method: json["method"],
        name: json["name"],
        link: json["link"],
        linkTest: json["link_test"],
        description: json["description"],
        google: json["google"],
        type: PaymentType.fromValue(json["type"]),
        percentage: json["percentage"],
        responseUrl: json["app_response"],
        cancelUrl: json["app_cancel"],
      );

  Map<dynamic, dynamic> toJson() => {
        "id" : id,
        "apple": apple,
        "method": method,
        "name": name,
        "link": link,
        "link_test": linkTest,
        "description": description,
        "google": google,
        "type": type?.value.toString(),
        "percentage": percentage,
        "app_response": responseUrl,
        "app_cancel": cancelUrl,
      };
}
