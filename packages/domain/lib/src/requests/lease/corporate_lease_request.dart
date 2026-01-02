class CorporateLeaseRequest {
  CorporateLeaseRequest({
    String? countryId,
    String? name,
    String? companyName,
    String? phone,
    String? email,
    String? vehicleInterestedIn,
    String? numberVehicles,
    String? vehicleCategory,
    String? message,
  }) {
    _countryId = countryId;
    _name = name;
    _companyName = companyName;
    _phone = phone;
    _email = email;
    _vehicleInterestedIn = vehicleInterestedIn;
    _numberVehicles = numberVehicles;
    _vehicleCategory = vehicleCategory;
    _message = message;
  }

  CorporateLeaseRequest.fromJson(dynamic json) {
    _countryId = json['country_id'];
    _name = json['name'];
    _companyName = json['company_name'];
    _phone = json['phone'];
    _email = json['email'];
    _vehicleInterestedIn = json['vehicle_interested_in'];
    _numberVehicles = json['number_vehicles'];
    _vehicleCategory = json['vehicle_category'];
    _message = json['message'];
  }

  String? _countryId;
  String? _name;
  String? _companyName;
  String? _phone;
  String? _email;
  String? _vehicleInterestedIn;
  String? _numberVehicles;
  String? _vehicleCategory;
  String? _message;

  CorporateLeaseRequest copyWith({
    String? countryId,
    String? name,
    String? companyName,
    String? phone,
    String? email,
    String? vehicleInterestedIn,
    String? numberVehicles,
    String? vehicleCategory,
    String? message,
  }) =>
      CorporateLeaseRequest(
        countryId: countryId ?? _countryId,
        name: name ?? _name,
        companyName: companyName ?? _companyName,
        phone: phone ?? _phone,
        email: email ?? _email,
        vehicleInterestedIn: vehicleInterestedIn ?? _vehicleInterestedIn,
        numberVehicles: numberVehicles ?? _numberVehicles,
        vehicleCategory: vehicleCategory ?? _vehicleCategory,
        message: message ?? _message,
      );

  String? get countryId => _countryId;

  String? get name => _name;

  String? get companyName => _companyName;

  String? get phone => _phone;

  String? get email => _email;

  String? get vehicleInterestedIn => _vehicleInterestedIn;

  String? get numberVehicles => _numberVehicles;

  String? get vehicleCategory => _vehicleCategory;

  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['country_id'] = _countryId;
    map['name'] = _name;
    map['company_name'] = _companyName;
    map['phone'] = _phone;
    map['email'] = _email;
    map['vehicle_interested_in'] = _vehicleInterestedIn;
    map['number_vehicles'] = _numberVehicles;
    map['vehicle_category'] = _vehicleCategory;
    map['message'] = _message;
    return map;
  }
}
