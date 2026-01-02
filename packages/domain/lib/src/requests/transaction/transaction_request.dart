import 'dart:convert';

TransactionRequest transactionRequestFromJson(String str) =>
    TransactionRequest.fromJson(json.decode(str));

String transactionRequestToJson(TransactionRequest data) =>
    json.encode(data.toJson());

class TransactionRequest {
  TransactionRequest(
      {String? customerId,
      String? rentalcarId,
      String? orderId,
      String? orderCode,
      String? tranRef,
      String? tranType,
      String? tranTypeCode,
      String? tranAuthStatus,
      String? tranAuthStatustxt,
      String? tranAuthMsg,
      String? tranAmount,
      String? tranCurrency,
      String? tranDescription,
      String? tranCartid,
      String? tranTest,
      String? tranLink,
      String? tranStoreid,
      String? tranStorename,
      String? tranBillingFullname,
      String? tranBillingAddress,
      String? tranBillingCity,
      String? tranBillingCountry,
      String? tranBillingEmail,
      String? tranCardNumber,
      String? tranCardType,
      String? tranCardCountry,
      String? paymentMethod}) {
    _customerId = customerId;
    _rentalcarId = rentalcarId;
    _orderId = orderId;
    _orderCode = orderCode;
    _tranRef = tranRef;
    _tranType = tranType;
    _tranTypeCode = tranTypeCode;
    _tranAuthStatus = tranAuthStatus;
    _tranAuthStatustxt = tranAuthStatustxt;
    _tranAuthMsg = tranAuthMsg;
    _tranAmount = tranAmount;
    _tranCurrency = tranCurrency;
    _tranDescription = tranDescription;
    _tranCartid = tranCartid;
    _tranTest = tranTest;
    _tranLink = tranLink;
    _tranStoreid = tranStoreid;
    _tranStorename = tranStorename;
    _tranBillingFullname = tranBillingFullname;
    _tranBillingAddress = tranBillingAddress;
    _tranBillingCity = tranBillingCity;
    _tranBillingCountry = tranBillingCountry;
    _tranBillingEmail = tranBillingEmail;
    _tranCardNumber = tranCardNumber;
    _tranCardType = tranCardType;
    _tranCardCountry = tranCardCountry;
    _paymentMethod = paymentMethod;
  }

  TransactionRequest.fromJson(dynamic json) {
    _customerId = json['customer_id'];
    _rentalcarId = json['rentalcar_id'];
    _orderId = json['order_id'];
    _orderCode = json['order_code'];
    _tranRef = json['tran_ref'];
    _tranType = json['tran_type'];
    _tranTypeCode = json['tran_type_code'];
    _tranAuthStatus = json['tran_auth_status'];
    _tranAuthStatustxt = json['tran_auth_statustxt'];
    _tranAuthMsg = json['tran_auth_msg'];
    _tranAmount = json['tran_amount'];
    _tranCurrency = json['tran_currency'];
    _tranDescription = json['tran_description'];
    _tranCartid = json['tran_cartid'];
    _tranTest = json['tran_test'];
    _tranLink = json['tran_link'];
    _tranStoreid = json['tran_storeid'];
    _tranStorename = json['tran_storename'];
    _tranBillingFullname = json['tran_billing_fullname'];
    _tranBillingAddress = json['tran_billing_address'];
    _tranBillingCity = json['tran_billing_city'];
    _tranBillingCountry = json['tran_billing_country'];
    _tranBillingEmail = json['tran_billing_email'];
    _tranCardNumber = json['tran_card_number'];
    _tranCardType = json['tran_card_type'];
    _tranCardCountry = json['tran_card_country'];
    _paymentMethod = json['payment_method'];
  }

  String? _customerId;
  String? _rentalcarId;
  String? _orderId;
  String? _orderCode;
  String? _tranRef;
  String? _tranType;
  String? _tranTypeCode;
  String? _tranAuthStatus;
  String? _tranAuthStatustxt;
  String? _tranAuthMsg;
  String? _tranAmount;
  String? _tranCurrency;
  String? _tranDescription;
  String? _tranCartid;
  String? _tranTest;
  String? _tranLink;
  String? _tranStoreid;
  String? _tranStorename;
  String? _tranBillingFullname;
  String? _tranBillingAddress;
  String? _tranBillingCity;
  String? _tranBillingCountry;
  String? _tranBillingEmail;
  String? _tranCardNumber;
  String? _tranCardType;
  String? _tranCardCountry;
  String? _paymentMethod;

  TransactionRequest copyWith({
    String? customerId,
    String? rentalcarId,
    String? orderId,
    String? orderCode,
    String? tranRef,
    String? tranType,
    String? tranTypeCode,
    String? tranAuthStatus,
    String? tranAuthStatustxt,
    String? tranAuthMsg,
    String? tranAmount,
    String? tranCurrency,
    String? tranDescription,
    String? tranCartid,
    String? tranTest,
    String? tranLink,
    String? tranStoreid,
    String? tranStorename,
    String? tranBillingFullname,
    String? tranBillingAddress,
    String? tranBillingCity,
    String? tranBillingCountry,
    String? tranBillingEmail,
    String? tranCardNumber,
    String? tranCardType,
    String? tranCardCountry,
  }) =>
      TransactionRequest(
        customerId: customerId ?? _customerId,
        rentalcarId: rentalcarId ?? _rentalcarId,
        orderId: orderId ?? _orderId,
        orderCode: orderCode ?? _orderCode,
        tranRef: tranRef ?? _tranRef,
        tranType: tranType ?? _tranType,
        tranTypeCode: tranTypeCode ?? _tranTypeCode,
        tranAuthStatus: tranAuthStatus ?? _tranAuthStatus,
        tranAuthStatustxt: tranAuthStatustxt ?? _tranAuthStatustxt,
        tranAuthMsg: tranAuthMsg ?? _tranAuthMsg,
        tranAmount: tranAmount ?? _tranAmount,
        tranCurrency: tranCurrency ?? _tranCurrency,
        tranDescription: tranDescription ?? _tranDescription,
        tranCartid: tranCartid ?? _tranCartid,
        tranTest: tranTest ?? _tranTest,
        tranLink: tranLink ?? _tranLink,
        tranStoreid: tranStoreid ?? _tranStoreid,
        tranStorename: tranStorename ?? _tranStorename,
        tranBillingFullname: tranBillingFullname ?? _tranBillingFullname,
        tranBillingAddress: tranBillingAddress ?? _tranBillingAddress,
        tranBillingCity: tranBillingCity ?? _tranBillingCity,
        tranBillingCountry: tranBillingCountry ?? _tranBillingCountry,
        tranBillingEmail: tranBillingEmail ?? _tranBillingEmail,
        tranCardNumber: tranCardNumber ?? _tranCardNumber,
        tranCardType: tranCardType ?? _tranCardType,
        tranCardCountry: tranCardCountry ?? _tranCardCountry,
      );

  String? get customerId => _customerId;

  String? get rentalcarId => _rentalcarId;

  String? get orderId => _orderId;

  String? get orderCode => _orderCode;

  String? get tranRef => _tranRef;

  String? get tranType => _tranType;

  String? get tranTypeCode => _tranTypeCode;

  String? get tranAuthStatus => _tranAuthStatus;

  String? get tranAuthStatustxt => _tranAuthStatustxt;

  String? get tranAuthMsg => _tranAuthMsg;

  String? get tranAmount => _tranAmount;

  String? get tranCurrency => _tranCurrency;

  String? get tranDescription => _tranDescription;

  String? get tranCartid => _tranCartid;

  String? get tranTest => _tranTest;

  String? get tranLink => _tranLink;

  String? get tranStoreid => _tranStoreid;

  String? get tranStorename => _tranStorename;

  String? get tranBillingFullname => _tranBillingFullname;

  String? get tranBillingAddress => _tranBillingAddress;

  String? get tranBillingCity => _tranBillingCity;

  String? get tranBillingCountry => _tranBillingCountry;

  String? get tranBillingEmail => _tranBillingEmail;

  String? get tranCardNumber => _tranCardNumber;

  String? get tranCardType => _tranCardType;

  String? get tranCardCountry => _tranCardCountry;

  String? get paymentMethod => _paymentMethod;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_customerId != null) map['customer_id'] = _customerId;
    if (_rentalcarId != null) map['rentalcar_id'] = _rentalcarId;
    if (_orderId != null) map['order_id'] = _orderId;
    if (_orderCode != null) map['order_code'] = _orderCode;
    if (_tranRef != null) map['tran_ref'] = _tranRef;
    if (_tranType != null) map['tran_type'] = _tranType;
    if (_tranTypeCode != null) map['tran_type_code'] = _tranTypeCode;
    if (_tranAuthStatus != null) map['tran_auth_status'] = _tranAuthStatus;
    if (_tranAuthStatustxt != null)
      map['tran_auth_statustxt'] = _tranAuthStatustxt;
    if (_tranAuthMsg != null) map['tran_auth_msg'] = _tranAuthMsg;
    if (_tranAmount != null) map['tran_amount'] = _tranAmount;
    if (_tranCurrency != null) map['tran_currency'] = _tranCurrency;
    if (_tranDescription != null) map['tran_description'] = _tranDescription;
    if (_tranCartid != null) map['tran_cartid'] = _tranCartid;
    if (_tranTest != null) map['tran_test'] = _tranTest;
    if (_tranLink != null) map['tran_link'] = _tranLink;
    if (_tranStoreid != null) map['tran_storeid'] = _tranStoreid;
    if (_tranStorename != null) map['tran_storename'] = _tranStorename;
    if (_tranBillingFullname != null)
      map['tran_billing_fullname'] = _tranBillingFullname;
    if (_tranBillingAddress != null)
      map['tran_billing_address'] = _tranBillingAddress;
    if (_tranBillingCity != null) map['tran_billing_city'] = _tranBillingCity;
    if (_tranBillingCountry != null)
      map['tran_billing_country'] = _tranBillingCountry;
    if (_tranBillingEmail != null)
      map['tran_billing_email'] = _tranBillingEmail;
    if (_tranCardNumber != null) map['tran_card_number'] = _tranCardNumber;
    if (_tranCardType != null) map['tran_card_type'] = _tranCardType;
    if (_tranCardCountry != null) map['tran_card_country'] = _tranCardCountry;
    if (_paymentMethod != null) map['payment_method'] = _paymentMethod;

    return map;
  }
}
