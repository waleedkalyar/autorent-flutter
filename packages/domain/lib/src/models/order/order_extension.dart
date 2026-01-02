import 'dart:convert';

OrderExtension orderExtensionFromJson(String str) =>
    OrderExtension.fromJson(json.decode(str));

String orderExtensionToJson(OrderExtension data) => json.encode(data.toJson());

class OrderExtension {
  OrderExtension({
    int? id,
    String? pickupDate,
    String? dropoffDate,
    String? totalAmount,
  }) {
    _id = id;
    _pickupDate = pickupDate;
    _dropoffDate = dropoffDate;
    _totalAmount = totalAmount;
  }

  OrderExtension.fromJson(dynamic json) {
    _id = json['id'];
    _pickupDate = json['pickup_date'];
    _dropoffDate = json['dropoff_date'];
    _totalAmount = json['total_amount'];
  }

  int? _id;
  String? _pickupDate;
  String? _dropoffDate;
  String? _totalAmount;

  OrderExtension copyWith({
    int? id,
    String? pickupDate,
    String? dropoffDate,
    String? totalAmount,
  }) =>
      OrderExtension(
        id: id ?? _id,
        pickupDate: pickupDate ?? _pickupDate,
        dropoffDate: dropoffDate ?? _dropoffDate,
        totalAmount: totalAmount ?? _totalAmount,
      );

  int? get id => _id;

  String? get pickupDate => _pickupDate;

  String? get dropoffDate => _dropoffDate;

  String? get totalAmount => _totalAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['pickup_date'] = _pickupDate;
    map['dropoff_date'] = _dropoffDate;
    map['total_amount'] = _totalAmount;
    return map;
  }
}
