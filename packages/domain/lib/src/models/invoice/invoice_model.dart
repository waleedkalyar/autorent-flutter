import 'dart:convert';
InvoiceModel invoiceModelFromJson(String str) => InvoiceModel.fromJson(json.decode(str));
String invoiceModelToJson(InvoiceModel data) => json.encode(data.toJson());
class InvoiceModel {
  InvoiceModel({
    Organization? oc,
    Customer? customer,
    OrderInvoice? order,
    List<AdditionalChargesInvoice>? additionalCharges,
    List<InvoiceOrderExtensions>? orderExtensions,
    List<OrderExtraCharges>? orderExtraCharges,
    Total? total,}){
    _oc = oc;
    _customer = customer;
    _order = order;
    _additionalCharges = additionalCharges;
    _orderExtensions = orderExtensions;
    _orderExtraCharges = orderExtraCharges;
    _total = total;
  }

  InvoiceModel.fromJson(dynamic json) {
    _oc = json['oc'] != null ? Organization.fromJson(json['oc']) : null;
    _customer = json['customer'] != null ? Customer.fromJson(json['customer']) : null;
    _order = json['order'] != null ? OrderInvoice.fromJson(json['order']) : null;
    if (json['additional_charges'] != null) {
      _additionalCharges = [];
      json['additional_charges'].forEach((v) {
        _additionalCharges?.add(AdditionalChargesInvoice.fromJson(v));
      });
    }
    if (json['order_extensions'] != null) {
      _orderExtensions = [];
      json['order_extensions'].forEach((v) {
        _orderExtensions?.add(InvoiceOrderExtensions.fromJson(v));
      });
    }
    if (json['order_extra_charges'] != null) {
      _orderExtraCharges = [];
      json['order_extra_charges'].forEach((v) {
        _orderExtraCharges?.add(OrderExtraCharges.fromJson(v));
      });
    }
    _total = json['total'] != null ? Total.fromJson(json['total']) : null;
  }
  Organization? _oc;
  Customer? _customer;
  OrderInvoice? _order;
  List<AdditionalChargesInvoice>? _additionalCharges;
  List<InvoiceOrderExtensions>? _orderExtensions;
  List<OrderExtraCharges>? _orderExtraCharges;
  Total? _total;
  InvoiceModel copyWith({  Organization? oc,
    Customer? customer,
    OrderInvoice? order,
    List<AdditionalChargesInvoice>? additionalCharges,
    List<InvoiceOrderExtensions>? orderExtensions,
    List<OrderExtraCharges>? orderExtraCharges,
    Total? total,
  }) => InvoiceModel(  oc: oc ?? _oc,
    customer: customer ?? _customer,
    order: order ?? _order,
    additionalCharges: additionalCharges ?? _additionalCharges,
    orderExtensions: orderExtensions ?? _orderExtensions,
    orderExtraCharges: orderExtraCharges ?? _orderExtraCharges,
    total: total ?? _total,
  );
  Organization? get oc => _oc;
  Customer? get customer => _customer;
  OrderInvoice? get order => _order;
  List<AdditionalChargesInvoice>? get additionalCharges => _additionalCharges;
  List<InvoiceOrderExtensions>? get orderExtensions => _orderExtensions;
  List<OrderExtraCharges>? get orderExtraCharges => _orderExtraCharges;
  Total? get total => _total;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_oc != null) {
      map['oc'] = _oc?.toJson();
    }
    if (_customer != null) {
      map['customer'] = _customer?.toJson();
    }
    if (_order != null) {
      map['order'] = _order?.toJson();
    }
    if (_additionalCharges != null) {
      map['additional_charges'] = _additionalCharges?.map((v) => v.toJson()).toList();
    }
    if (_orderExtensions != null) {
      map['order_extensions'] = _orderExtensions?.map((v) => v.toJson()).toList();
    }
    if (_orderExtraCharges != null) {
      map['order_extra_charges'] = _orderExtraCharges?.map((v) => v.toJson()).toList();
    }
    if (_total != null) {
      map['total'] = _total?.toJson();
    }
    return map;
  }

}

Total totalFromJson(String str) => Total.fromJson(json.decode(str));
String totalToJson(Total data) => json.encode(data.toJson());
class Total {
  Total({
    String? subTotal,
    String? government4,
    String? totalAmount,
    String? alreadyPaid,
    String? totalDue,}){
    _subTotal = subTotal;
    _government4 = government4;
    _totalAmount = totalAmount;
    _alreadyPaid = alreadyPaid;
    _totalDue = totalDue;
  }

  Total.fromJson(dynamic json) {
    _subTotal = json['sub_total'];
    _government4 = json['government_tax'];
    _totalAmount = json['total_amount'];
    _alreadyPaid = json['already_paid'];
    _totalDue = json['total_due'];
  }
  String? _subTotal;
  String? _government4;
  String? _totalAmount;
  String? _alreadyPaid;
  String? _totalDue;
  Total copyWith({  String? subTotal,
    String? government4,
    String? totalAmount,
    String? alreadyPaid,
    String? totalDue,
  }) => Total(  subTotal: subTotal ?? _subTotal,
    government4: government4 ?? _government4,
    totalAmount: totalAmount ?? _totalAmount,
    alreadyPaid: alreadyPaid ?? _alreadyPaid,
    totalDue: totalDue ?? _totalDue,
  );
  String? get subTotal => _subTotal;
  String? get government4 => _government4;
  String? get totalAmount => _totalAmount;
  String? get alreadyPaid => _alreadyPaid;
  String? get totalDue => _totalDue;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['sub_total'] = _subTotal;
    map['government_tax'] = _government4;
    map['total_amount'] = _totalAmount;
    map['already_paid'] = _alreadyPaid;
    map['total_due'] = _totalDue;
    return map;
  }

}

OrderExtraCharges orderExtraChargesFromJson(String str) => OrderExtraCharges.fromJson(json.decode(str));
String orderExtraChargesToJson(OrderExtraCharges data) => json.encode(data.toJson());
class OrderExtraCharges {
  OrderExtraCharges({
    String? title,
    dynamic description,
    String? amount,
    dynamic media,}){
    _title = title;
    _description = description;
    _amount = amount;
    _media = media;
  }

  OrderExtraCharges.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _amount = json['amount'];
    _media = json['media'];
  }
  String? _title;
  dynamic _description;
  String? _amount;
  dynamic _media;
  OrderExtraCharges copyWith({  String? title,
    dynamic description,
    String? amount,
    dynamic media,
  }) => OrderExtraCharges(  title: title ?? _title,
    description: description ?? _description,
    amount: amount ?? _amount,
    media: media ?? _media,
  );
  String? get title => _title;
  dynamic get description => _description;
  String? get amount => _amount;
  dynamic get media => _media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['amount'] = _amount;
    map['media'] = _media;
    return map;
  }

}

InvoiceOrderExtensions invoiceOrderExtensionsFromJson(String str) => InvoiceOrderExtensions.fromJson(json.decode(str));
String invoiceOrderExtensionsToJson(InvoiceOrderExtensions data) => json.encode(data.toJson());
class InvoiceOrderExtensions {
  InvoiceOrderExtensions({
    String? title,
    String? description,
    String? amount,}){
    _title = title;
    _description = description;
    _amount = amount;
  }

  InvoiceOrderExtensions.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _amount = json['amount'];
  }
  String? _title;
  String? _description;
  String? _amount;
  InvoiceOrderExtensions copyWith({  String? title,
    String? description,
    String? amount,
  }) => InvoiceOrderExtensions(  title: title ?? _title,
    description: description ?? _description,
    amount: amount ?? _amount,
  );
  String? get title => _title;
  String? get description => _description;
  String? get amount => _amount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['amount'] = _amount;
    return map;
  }

}

AdditionalChargesInvoice additionalChargesInvoiceFromJson(String str) => AdditionalChargesInvoice.fromJson(json.decode(str));
String additionalChargesInvoiceToJson(AdditionalChargesInvoice data) => json.encode(data.toJson());
class AdditionalChargesInvoice {
  AdditionalChargesInvoice({
    String? title,
    dynamic description,
    String? amount,}){
    _title = title;
    _description = description;
    _amount = amount;
  }

  AdditionalChargesInvoice.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _amount = json['amount'];
  }
  String? _title;
  dynamic _description;
  String? _amount;
  AdditionalChargesInvoice copyWith({  String? title,
    dynamic description,
    String? amount,
  }) => AdditionalChargesInvoice(  title: title ?? _title,
    description: description ?? _description,
    amount: amount ?? _amount,
  );
  String? get title => _title;
  dynamic get description => _description;
  String? get amount => _amount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['amount'] = _amount;
    return map;
  }

}

OrderInvoice orderInvoiceFromJson(String str) => OrderInvoice.fromJson(json.decode(str));
String orderInvoiceToJson(OrderInvoice data) => json.encode(data.toJson());
class OrderInvoice {
  OrderInvoice({
    String? title,
    String? description,
    String? amount,}){
    _title = title;
    _description = description;
    _amount = amount;
  }

  OrderInvoice.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _amount = json['amount'];
  }
  String? _title;
  String? _description;
  String? _amount;
  OrderInvoice copyWith({  String? title,
    String? description,
    String? amount,
  }) => OrderInvoice(  title: title ?? _title,
    description: description ?? _description,
    amount: amount ?? _amount,
  );
  String? get title => _title;
  String? get description => _description;
  String? get amount => _amount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['amount'] = _amount;
    return map;
  }

}

Customer customerFromJson(String str) => Customer.fromJson(json.decode(str));
String customerToJson(Customer data) => json.encode(data.toJson());
class Customer {
  Customer({
    String? name,
    String? phone,
    String? email,
    String? address,}){
    _name = name;
    _phone = phone;
    _email = email;
    _address = address;
  }

  Customer.fromJson(dynamic json) {
    _name = json['name'];
    _phone = json['phone'];
    _email = json['email'];
    _address = json['address'];
  }
  String? _name;
  String? _phone;
  String? _email;
  String? _address;
  Customer copyWith({  String? name,
    String? phone,
    String? email,
    String? address,
  }) => Customer(  name: name ?? _name,
    phone: phone ?? _phone,
    email: email ?? _email,
    address: address ?? _address,
  );
  String? get name => _name;
  String? get phone => _phone;
  String? get email => _email;
  String? get address => _address;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['phone'] = _phone;
    map['email'] = _email;
    map['address'] = _address;
    return map;
  }

}

Organization organizationFromJson(String str) => Organization.fromJson(json.decode(str));
String organizationToJson(Organization data) => json.encode(data.toJson());
class Organization {
  Organization({
    String? tradeName,
    String? trn,
    String? stateLabel,
    String? taxStatus,
    int? taxRate,
    String? taxLabel,
    String? taxEffectivedate,
    String? phoneNumber,
    String? supportEmail,
    String? email,
    String? currency,}){
    _tradeName = tradeName;
    _trn = trn;
    _stateLabel = stateLabel;
    _taxStatus = taxStatus;
    _taxRate = taxRate;
    _taxLabel = taxLabel;
    _taxEffectivedate = taxEffectivedate;
    _phoneNumber = phoneNumber;
    _supportEmail = supportEmail;
    _email = email;
    _currency = currency;
  }

  Organization.fromJson(dynamic json) {
    _tradeName = json['trade_name'];
    _trn = json['trn'];
    _stateLabel = json['state_label'];
    _taxStatus = json['tax_status'];
    _taxRate = json['tax_rate'];
    _taxLabel = json['tax_label'];
    _taxEffectivedate = json['tax_effectivedate'];
    _phoneNumber = json['phone_number'];
    _supportEmail = json['support_email'];
    _email = json['email'];
    _currency = json['currency'];
  }
  String? _tradeName;
  String? _trn;
  String? _stateLabel;
  String? _taxStatus;
  int? _taxRate;
  String? _taxLabel;
  String? _taxEffectivedate;
  String? _phoneNumber;
  String? _supportEmail;
  String? _email;
  String? _currency;
  Organization copyWith({  String? tradeName,
    String? trn,
    String? stateLabel,
    String? taxStatus,
    int? taxRate,
    String? taxLabel,
    String? taxEffectivedate,
    String? phoneNumber,
    String? supportEmail,
    String? email,
    String? currency,
  }) => Organization(  tradeName: tradeName ?? _tradeName,
    trn: trn ?? _trn,
    stateLabel: stateLabel ?? _stateLabel,
    taxStatus: taxStatus ?? _taxStatus,
    taxRate: taxRate ?? _taxRate,
    taxLabel: taxLabel ?? _taxLabel,
    taxEffectivedate: taxEffectivedate ?? _taxEffectivedate,
    phoneNumber: phoneNumber ?? _phoneNumber,
    supportEmail: supportEmail ?? _supportEmail,
    email: email ?? _email,
    currency: currency ?? _currency,
  );
  String? get tradeName => _tradeName;
  String? get trn => _trn;
  String? get stateLabel => _stateLabel;
  String? get taxStatus => _taxStatus;
  int? get taxRate => _taxRate;
  String? get taxLabel => _taxLabel;
  String? get taxEffectivedate => _taxEffectivedate;
  String? get phoneNumber => _phoneNumber;
  String? get supportEmail => _supportEmail;
  String? get email => _email;
  String? get currency => _currency;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['trade_name'] = _tradeName;
    map['trn'] = _trn;
    map['state_label'] = _stateLabel;
    map['tax_status'] = _taxStatus;
    map['tax_rate'] = _taxRate;
    map['tax_label'] = _taxLabel;
    map['tax_effectivedate'] = _taxEffectivedate;
    map['phone_number'] = _phoneNumber;
    map['support_email'] = _supportEmail;
    map['email'] = _email;
    map['currency'] = _currency;
    return map;
  }

}