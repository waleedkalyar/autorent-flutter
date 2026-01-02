import 'dart:convert';

import 'package:flutter/cupertino.dart';

import '../docs/order_document.dart';
import '../invoice/invoice_model.dart';
import 'order_extension.dart';

OrderDetailModel orderDetailModelFromJson(String str) =>
    OrderDetailModel.fromJson(json.decode(str));

String orderDetailModelToJson(OrderDetailModel data) =>
    json.encode(data.toJson());

class OrderDetailModel {
  OrderDetailModel(
      {Order? order,
      List<AdditionalCharges>? additionalCharges,
      Car? car,
      List<OrderExtension>? orderExtensions,
      List<DocumentCategory>? documentCategories}) {
    _order = order;
    _additionalCharges = additionalCharges;
    _car = car;
    _orderExtensions = orderExtensions;
    _documentCategories = documentCategories;
  }

  OrderDetailModel.fromJson(dynamic json) {
    _order = json['order'] != null ? Order.fromJson(json['order']) : null;
    if (json['additional_charges'] != null) {
      _additionalCharges = [];
      json['additional_charges'].forEach((v) {
        _additionalCharges?.add(AdditionalCharges.fromJson(v));
      });
    }
    _car = json['car'] != null ? Car.fromJson(json['car']) : null;

    if (json['order_extensions'] != null) {
      _orderExtensions = [];
    }
    json['order_extensions'].forEach((v) {
      _orderExtensions?.add(OrderExtension.fromJson(v));
    });


    // json['documents'].forEach((v) {
    //   _documentCategories?.add(DocumentCategory.fromJson(v));
    // });

    try {
      // final parsedJson = jsonDecode(
      //     jsonData); // Decode the JSON data into a Map<String, dynamic>
      // final Map<String, dynamic> json =
      //     parsedJson; // Now we have a Map<String, dynamic>
    //  debugPrint(json['documents'].toString());
      json['documents']
          .forEach((cat, docs) {
        if (_documentCategories == null) _documentCategories = [];
        _documentCategories
            ?.add(DocumentCategory.fromJson({'name': cat, 'documents': docs}));

        //}
      });
      // debugPrint(
      //     'Document Categories: ${_documentCategories?[0].documents?.length}');
    } catch (e) {
      debugPrint('Error: ${e.toString()}');
    }
  }

  Order? _order;
  List<AdditionalCharges>? _additionalCharges;
  Car? _car;
  List<OrderExtension>? _orderExtensions;
  List<DocumentCategory>? _documentCategories;

  OrderDetailModel copyWith({
    Order? order,
    List<AdditionalCharges>? additionalCharges,
    Car? car,
  }) =>
      OrderDetailModel(
        order: order ?? _order,
        additionalCharges: additionalCharges ?? _additionalCharges,
        car: car ?? _car,
      );

  Order? get order => _order;

  List<AdditionalCharges>? get additionalCharges => _additionalCharges;

  List<OrderExtension>? get orderExtensions => _orderExtensions;

  List<DocumentCategory>? get documentCategories => _documentCategories;

  Car? get car => _car;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_order != null) {
      map['order'] = _order?.toJson();
    }
    if (_additionalCharges != null) {
      map['additional_charges'] =
          _additionalCharges?.map((v) => v.toJson()).toList();
    }
    if (_car != null) {
      map['car'] = _car?.toJson();
    }


    if (_orderExtensions != null) {
      map['order_extensions'] =
          _orderExtensions?.map((v) => v.toJson()).toList();
    }

    if (_documentCategories != null) {
      map['documents'] = _documentCategories?.map((v) => v.toJson()).toList();
    }

    return map;
  }
}

Car carFromJson(String str) => Car.fromJson(json.decode(str));

String carToJson(Car data) => json.encode(data.toJson());

class Car {
  Car({
    int? id,
    String? slug,
    String? title,
    String? daily,
    String? dailysale,
    String? weekly,
    String? weeklysale,
    String? monthly,
    String? monthlysale,
    OrderDetailMedia? media,
    String? bodyType,
    String? seat,
    String? transmission,
    String? color,
    String? cylinder,
    String? fueltype,
  }) {
    _id = id;
    _slug = slug;
    _title = title;
    _daily = daily;
    _dailysale = dailysale;
    _weekly = weekly;
    _weeklysale = weeklysale;
    _monthly = monthly;
    _monthlysale = monthlysale;
    _media = media;
    _bodyType = bodyType;
    _seat = seat;
    _transmission = transmission;
    _color = color;
    _cylinder = cylinder;
    _fueltype = fueltype;
  }

  Car.fromJson(dynamic json) {
    _id = json['id'];
    _slug = json['slug'];
    _title = json['title'];
    _daily = json['daily'];
    _dailysale = json['dailysale'];
    _weekly = json['weekly'];
    _weeklysale = json['weeklysale'];
    _monthly = json['monthly'];
    _monthlysale = json['monthlysale'];
    _media =
        json['media'] != null ? OrderDetailMedia.fromJson(json['media']) : null;
    _bodyType = json['bodytype'];
    _seat = json['seat'];
    _transmission = json['transmission'];
    _color = json['color'];
    _cylinder = json['cylinder'];
    _fueltype = json['fueltype'];
  }

  int? _id;
  String? _slug;
  String? _title;
  String? _daily;
  String? _dailysale;
  String? _weekly;
  String? _weeklysale;
  String? _monthly;
  String? _monthlysale;
  OrderDetailMedia? _media;
  String? _bodyType;
  String? _seat;
  String? _transmission;
  String? _color;
  String? _cylinder;
  String? _fueltype;

  Car copyWith({
    int? id,
    String? title,
    String? daily,
    String? dailysale,
    String? weekly,
    String? weeklysale,
    String? monthly,
    String? monthlysale,
    OrderDetailMedia? media,
  }) =>
      Car(
        id: id ?? _id,
        title: title ?? _title,
        daily: daily ?? _daily,
        dailysale: dailysale ?? _dailysale,
        weekly: weekly ?? _weekly,
        weeklysale: weeklysale ?? _weeklysale,
        monthly: monthly ?? _monthly,
        monthlysale: monthlysale ?? _monthlysale,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get slug => _slug;

  String? get title => _title;

  String? get daily => _daily;

  String? get dailysale => _dailysale;

  String? get weekly => _weekly;

  String? get weeklysale => _weeklysale;

  String? get monthly => _monthly;

  String? get monthlysale => _monthlysale;

  OrderDetailMedia? get media => _media;

  String? get bodyType => _bodyType;

  String? get seat => _seat;

  String? get transmission => _transmission;

  String? get color => _color;

  String? get cylinder => _cylinder;

  String? get fueltype => _fueltype;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['slug'] = _slug;
    map['title'] = _title;
    map['daily'] = _daily;
    map['dailysale'] = _dailysale;
    map['weekly'] = _weekly;
    map['weeklysale'] = _weeklysale;
    map['monthly'] = _monthly;
    map['monthlysale'] = _monthlysale;
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    map['bodytype'] = _bodyType;
    map['seat'] = _seat;
    map['transmission'] = _transmission;
    map['color'] = _color;
    map['cylinder'] = _cylinder;
    return map;
  }
}

OrderDetailMedia orderDetailMediaFromJson(String str) =>
    OrderDetailMedia.fromJson(json.decode(str));

String orderDetailMediaToJson(OrderDetailMedia data) =>
    json.encode(data.toJson());

class OrderDetailMedia {
  OrderDetailMedia({
    String? title,
    String? alt,
    String? featured,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _featured = featured;
    _path = path;
  }

  OrderDetailMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _featured = json['featured'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _featured;
  String? _path;

  OrderDetailMedia copyWith({
    String? title,
    String? alt,
    String? featured,
    String? path,
  }) =>
      OrderDetailMedia(
        title: title ?? _title,
        alt: alt ?? _alt,
        featured: featured ?? _featured,
        path: path ?? _path,
      );

  String? get title => _title;

  String? get alt => _alt;

  String? get featured => _featured;

  String? get path => _path;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['alt'] = _alt;
    map['featured'] = _featured;
    map['path'] = _path;
    return map;
  }
}

AdditionalCharges additionalChargesFromJson(String str) =>
    AdditionalCharges.fromJson(json.decode(str));

String additionalChargesToJson(AdditionalCharges data) =>
    json.encode(data.toJson());

class AdditionalCharges {
  AdditionalCharges({
    int? id,
    int? additionalId,
    String? title,
    String? description,
    String? price,
  }) {
    _title = title;
    _description = description;
    _price = price;
  }

  AdditionalCharges.fromJson(dynamic json) {
    _id = json['id'];
    _additionalId = json['additional_id'];
    _title = json['title'];
    _description = json['description'];
    _price = json['price'];
  }

  int? _id;
  int? _additionalId;
  String? _title;
  String? _description;
  String? _price;

  AdditionalCharges copyWith({
    String? title,
    String? description,
    String? price,
  }) =>
      AdditionalCharges(
        title: title ?? _title,
        description: description ?? _description,
        price: price ?? _price,
      );

  int? get id => _id;

  int? get additionalId => _additionalId;

  String? get title => _title;

  String? get description => _description;

  String? get price => _price;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['additional_id'] = _additionalId;
    map['title'] = _title;
    map['description'] = _description;
    map['price'] = _price;
    return map;
  }
}

Order orderFromJson(String str) => Order.fromJson(json.decode(str));

String orderToJson(Order data) => json.encode(data.toJson());

class Order {
  Order({
    String? bookingId,
    String? transactionId,
    int? orderId,
    int? carId,
    int? orderExtendable,
    int? isInvoice,
    int? countryId,
    String? pickupDate,
    String? dropoffDate,
    int? duration,
    String? pricemode,
    String? carTotalPrice,
    String? orderType,
    Locations? locations,
    String? currency,
    String? currencyPosition,
    String? additionalTotal,
    String? couponPrice,
    String? totalAmount,
    String? statusName,
    String? statusColor,
    String? paymentStatusName,
    String? paymentStatusColor,
    String? createdDate,
    String? taxRate,
    String? taxLabel,
    String? taxAmount,

  }) {
    _bookingId = bookingId;
    _transactionId = transactionId;
    _orderId = orderId;
    _carId = carId;
    _orderExtendable = orderExtendable;
    _isInvoice = isInvoice;
    _countryId = countryId;
    _pickupDate = pickupDate;
    _dropoffDate = dropoffDate;
    _duration = duration;
    _carTotalPrice = carTotalPrice;
    _orderType = orderType;
    _locations = locations;
    _currency = currency;
    _currencyPosition = currencyPosition;
    _additionalTotal = additionalTotal;
    _couponPrice = couponPrice;
    _totalAmount = totalAmount;
    _statusName = statusName;
    _statusColor = statusColor;
    _paymentStatusName = paymentStatusName;
    _paymentStatusColor = paymentStatusColor;
    _createdDate = createdDate;
    _taxLabel = taxLabel;
    _taxRate = taxRate;
    _taxAmount = taxAmount;
  }

  Order.fromJson(dynamic json) {
    _bookingId = json['booking_id'];
    _transactionId = json['transaction_id'];
    _statusColor = json['status_color'];
    _paymentStatusColor = json['payment_status_color'];
    _couponPrice = json['coupon_price'];
    _orderId = json['order_id'];
    _carId = json['car_id'];
    _orderExtendable = json['order_extendable'];
    _isInvoice = json['is_invoice'];
    _countryId = json['country_id'];
    _pickupDate = json['pickup_date'];
    _dropoffDate = json['dropoff_date'];
    _duration = json['duration'];
    _pricemode = json['pricemode'];
    _carTotalPrice = json['car_total_price'];
    _orderType = json['order_type'];
    _locations = json['locations'] != null
        ? Locations.fromJson(json['locations'])
        : null;

    _currency = json['currency'];
    _currencyPosition = json['currency_position'];
    _additionalTotal = json['additional_total'];

    _totalAmount = json['total_amount'];

    _statusName = json['status_name'];
    _paymentStatusName = json['payment_status_name'];
    _createdDate = json['created_date'];
    _taxLabel = json['tax_label'];
    _taxRate = json['tax_rate'];
    _taxAmount = json['tax_amount'];
  }

  String? _bookingId;
  String? _transactionId;

  int? _orderId;
  int? _carId;
  int? _orderExtendable;
  int? _isInvoice;
  int? _countryId;
  String? _pickupDate;
  String? _dropoffDate;
  int? _duration;
  String? _pricemode;
  String? _carTotalPrice;
  String? _orderType;
  Locations? _locations;
  String? _currency;
  String? _currencyPosition;
  String? _additionalTotal;
  String? _couponPrice;
  String? _totalAmount;
  String? _statusName;
  String? _statusColor;
  String? _paymentStatusName;
  String? _paymentStatusColor;
  String? _createdDate;
  String? _taxRate;
  String? _taxAmount;
  String? _taxLabel;

  Order copyWith({
    int? orderId,
    int? carId,
    String? pickupDate,
    String? dropoffDate,
    int? duration,
    String? carTotalPrice,
    String? orderType,
    Locations? locations,
    String? currency,
    String? currencyPosition,
    String? additionalTotal,
    String? totalAmount,
    String? statusName,
    String? paymentStatusName,
    String? createdDate,
  }) =>
      Order(
        orderId: orderId ?? _orderId,
        carId: carId ?? _carId,
        orderExtendable: _orderExtendable,
        pickupDate: pickupDate ?? _pickupDate,
        dropoffDate: dropoffDate ?? _dropoffDate,
        duration: duration ?? _duration,
        carTotalPrice: carTotalPrice ?? _carTotalPrice,
        orderType: orderType ?? _orderType,
        locations: locations ?? _locations,
        currency: currency ?? _currency,
        currencyPosition: currencyPosition ?? _currencyPosition,
        additionalTotal: additionalTotal ?? _additionalTotal,
        totalAmount: totalAmount ?? _totalAmount,
        statusName: statusName ?? _statusName,
        paymentStatusName: paymentStatusName ?? _paymentStatusName,
        createdDate: createdDate ?? _createdDate,
      );

  String? get bookingId => _bookingId;

  String? get transactionId => _transactionId;

  String? get statusColor => _statusColor;

  String? get paymentStatusColor => _paymentStatusColor;

  String? get couponPrice => _couponPrice;

  int? get orderId => _orderId;

  int? get carId => _carId;

  bool get isOrderExtendable => _orderExtendable == 1;

  bool get isInvoiced => _isInvoice == 1;

  int? get countryId => _countryId;

  String? get pickupDate => _pickupDate;

  String? get dropoffDate => _dropoffDate;

  int? get duration => _duration;

  String? get priceMode => _pricemode;

  String? get carTotalPrice => _carTotalPrice;

  String? get orderType => _orderType;

  Locations? get locations => _locations;

  String? get currency => _currency;

  String? get currencyPosition => _currencyPosition;

  String? get additionalTotal => _additionalTotal;

  String? get totalAmount => _totalAmount;

  String? get statusName => _statusName;

  String? get paymentStatusName => _paymentStatusName;

  String? get createdDate => _createdDate;

  String? get taxLabel => _taxLabel;
  String? get taxAmount => _taxAmount;
  String? get taxRate => _taxRate;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['booking_id'] = _bookingId;
    map['transaction_id'] = _transactionId;
    map['order_id'] = _orderId;
    map['car_id'] = _carId;
    map['order_extendable'] = _orderExtendable;
    map['country_id'] = _countryId;
    map['pickup_date'] = _pickupDate;
    map['dropoff_date'] = _dropoffDate;
    map['duration'] = _duration;
    map['pricemode'] = _pricemode;
    map['car_total_price'] = _carTotalPrice;
    map['order_type'] = _orderType;
    if (_locations != null) {
      map['locations'] = _locations?.toJson();
    }
    map['currency'] = _currency;
    map['currency_position'] = _currencyPosition;
    map['additional_total'] = _additionalTotal;
    map['coupon_price'] = _couponPrice;
    map['total_amount'] = _totalAmount;
    map['status_name'] = _statusName;
    map['status_color'] = _statusColor;
    map['payment_status_name'] = _paymentStatusName;
    map['payment_status_color'] = _paymentStatusColor;
    map['created_date'] = _createdDate;
    map['tax_label'] = _taxLabel;
    map['tax_amount'] = _taxAmount;
    map['tax_rate'] = _taxRate;
    return map;
  }
}

Locations locationsFromJson(String str) => Locations.fromJson(json.decode(str));

String locationsToJson(Locations data) => json.encode(data.toJson());

class Locations {
  Locations({
    String? pickup,
    String? dropoff,
  }) {
    _pickup = pickup;
    _dropoff = dropoff;
  }

  Locations.fromJson(dynamic json) {
    _pickup = json['pickup'];
    _dropoff = json['dropoff'];
  }

  String? _pickup;
  String? _dropoff;

  Locations copyWith({
    String? pickup,
    String? dropoff,
  }) =>
      Locations(
        pickup: pickup ?? _pickup,
        dropoff: dropoff ?? _dropoff,
      );

  String? get pickup => _pickup;

  String? get dropoff => _dropoff;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['pickup'] = _pickup;
    map['dropoff'] = _dropoff;
    return map;
  }
}
