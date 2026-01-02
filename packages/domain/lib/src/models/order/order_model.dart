import 'order_extension.dart';

class OrderModel {
  OrderModel({
    int? orderId,
    String? orderPrice,
    String? orderDailyPrice,
    String? orderPickupdate,
    int? orderExtendable,
    String? dropoffDate,
    OfficeLocations? officeLocations,
    String? currency,
    String? currencyPosition,
    int? carId,
    String? statusName,
    String? statusColor,
    String? paymentStatusName,
    String? paymentStatusColor,
    String? carTitle,
    String? bookingId,
    CarMedia? carMedia,
    List<OrderExtension>? orderExtensions,
  }) {
    _orderId = orderId;
    _orderPrice = orderPrice;
    _orderDailyPrice = orderDailyPrice;
    _orderPickupdate = orderPickupdate;
    _orderExtendable = orderExtendable;
    _dropoffDate = dropoffDate;
    _officeLocations = officeLocations;
    _currency = currency;
    _currencyPosition = currencyPosition;
    _carId = carId;
    _statusName = statusName;
    _statusColor = statusColor;
    _paymentStatusName = paymentStatusName;
    _paymentStatusColor = paymentStatusColor;
    _carTitle = carTitle;
    _bookingId = bookingId;
    _carMedia = carMedia;
    _orderExtensions = orderExtensions;
  }

  OrderModel.fromJson(dynamic json) {
    _orderId = json['order_id'];
    _orderPrice = json['order_price'];
    _orderDailyPrice = json['order_dailyprice'];
    _orderPickupdate = json['order_pickupdate'];
    _dropoffDate = json['dropoff_date'];
    _orderExtendable = json['order_extendable'];
    _officeLocations = json['office_locations'] != null
        ? OfficeLocations.fromJson(json['office_locations'])
        : null;
    _currency = json['currency'];
    _currencyPosition = json['currency_position'];
    _carId = json['car_id'];
    _statusName = json['status_name'];
    _statusColor = json['status_color'];
    _paymentStatusName = json['payment_status_name'];
    _paymentStatusColor = json['payment_status_color'];
    _carTitle = json['car_title'];
    _bookingId = json['booking_id'];
    _carMedia =
        json['car_media'] != null ? CarMedia.fromJson(json['car_media']) : null;

      if(json['order_extensions'] != null){
        _orderExtensions = [];
      }
     json['order_extensions'].forEach((v){
       _orderExtensions?.add(OrderExtension.fromJson(v));
     });

  }

  int? _orderId;
  String? _orderPrice;
  String? _orderDailyPrice;
  String? _orderPickupdate;
  String? _dropoffDate;
  int? _orderExtendable;
  OfficeLocations? _officeLocations;
  String? _currency;
  String? _currencyPosition;
  int? _carId;
  String? _statusName;
  String? _statusColor;
  String? _paymentStatusName;
  String? _paymentStatusColor;
  String? _carTitle;
  String? _bookingId;
  CarMedia? _carMedia;
  List<OrderExtension>? _orderExtensions;

  OrderModel copyWith({
    int? orderId,
    String? orderPrice,
    String? orderPickupdate,
    String? dropoffDate,
    OfficeLocations? officeLocations,
    String? currency,
    String? currencyPosition,
    int? carId,
    String? carTitle,
    CarMedia? carMedia,
  }) =>
      OrderModel(
        orderId: orderId ?? _orderId,
        orderPrice: orderPrice ?? _orderPrice,
        orderPickupdate: orderPickupdate ?? _orderPickupdate,
        dropoffDate: dropoffDate ?? _dropoffDate,
        officeLocations: officeLocations ?? _officeLocations,
        currency: currency ?? _currency,
        currencyPosition: currencyPosition ?? _currencyPosition,
        carId: carId ?? _carId,
        carTitle: carTitle ?? _carTitle,
        carMedia: carMedia ?? _carMedia,
      );

  int? get orderId => _orderId;

  String? get orderPrice => _orderPrice;

  String? get orderDailyPrice => _orderDailyPrice;

  String? get orderPickupdate => _orderPickupdate;

  String? get dropoffDate => _dropoffDate;

  bool get isExtendable  => _orderExtendable == 1;

  OfficeLocations? get officeLocations => _officeLocations;

  String? get currency => _currency;

  String? get currencyPosition => _currencyPosition;

  int? get carId => _carId;

  String? get statusName => _statusName;

  String? get statusColor => _statusColor;

  String? get paymentStatusName => _paymentStatusName;

  String? get paymentStatusColor => _paymentStatusColor;

  String? get carTitle => _carTitle;

  String? get bookingId => _bookingId;

  bool get hasBookingId => _bookingId != null && _bookingId!.isNotEmpty;

  CarMedia? get carMedia => _carMedia;

  List<OrderExtension> get orderExtensions => _orderExtensions ?? [];

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['order_id'] = _orderId;
    map['order_price'] = _orderPrice;
    map['order_dailyprice'] = _orderDailyPrice;
    map['order_pickupdate'] = _orderPickupdate;
    map['dropoff_date'] = _dropoffDate;
    if (_officeLocations != null) {
      map['office_locations'] = _officeLocations?.toJson();
    }
    map['order_extendable'] = _orderExtendable;
    map['currency'] = _currency;
    map['currency_position'] = _currencyPosition;
    map['car_id'] = _carId;
    map['status_name'] = _statusName;
    map['status_color'] = _statusColor;
    map['payment_status_name'] = _paymentStatusName;
    map['payment_status_color'] = _paymentStatusColor;
    map['car_title'] = _carTitle;
    map['booking_id'] = _bookingId;
    if (_carMedia != null) {
      map['car_media'] = _carMedia?.toJson();
    }
    if (_orderExtensions != null) {
      map['order_extensions'] =
          _orderExtensions?.map((v) => v.toJson()).toList();
    }

    return map;
  }
}

class CarMedia {
  CarMedia({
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

  CarMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _featured = json['featured'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _featured;
  String? _path;

  CarMedia copyWith({
    String? title,
    String? alt,
    String? featured,
    String? path,
  }) =>
      CarMedia(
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

class OfficeLocations {
  OfficeLocations({
    String? pickup,
    String? dropoff,
  }) {
    _pickup = pickup;
    _dropoff = dropoff;
  }

  OfficeLocations.fromJson(dynamic json) {
    _pickup = json['pickup'];
    _dropoff = json['dropoff'];
  }

  String? _pickup;
  String? _dropoff;

  OfficeLocations copyWith({
    String? pickup,
    String? dropoff,
  }) =>
      OfficeLocations(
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
