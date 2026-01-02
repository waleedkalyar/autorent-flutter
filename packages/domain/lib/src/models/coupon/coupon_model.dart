import 'dart:convert';

CouponModel couponModelFromJson(String str) =>
    CouponModel.fromJson(json.decode(str));

String couponModelToJson(CouponModel data) => json.encode(data.toJson());

enum CouponType {
  PERCENTAGE("percentage"),
  FIXED("fixed");

  final String value;

  const CouponType(this.value);

  static CouponType fromValue(String value) {
    return CouponType.values.firstWhere(
      (couponType) => couponType.value == value,
    );
  }
}

class CouponModel {
  CouponModel({
    this.code,
    this.quantity,
    this.id,
    this.title,
    this.description,
    this.type,
    this.value,
    this.end,
  });

  String? code;
  int? quantity;
  int? id;
  String? title;
  String? description;
  CouponType? type;
  String? value;
  DateTime? end;

  factory CouponModel.fromJson(dynamic json) => CouponModel(
        code: json["code"],
        quantity: json["quantity"],
        id: json["id"],
        title: json["title"],
        description: json["description"],
        type: json["type"] == null ? null : CouponType.fromValue(json["type"]),
        value: json["value"],
        end: json["end"] == null ? null : DateTime.parse(json["end"]),
      );

  Map<dynamic, dynamic> toJson() => {
        "code": code,
        "quantity": quantity,
        "id": id,
        "title": title,
        "description": description,
        "type": type?.value,
        "value": value,
        "end": end?.toIso8601String(),
      };
}
