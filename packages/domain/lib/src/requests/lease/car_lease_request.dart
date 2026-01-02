class CarLeaseRequest {
  CarLeaseRequest({
      String? countryId,
      String? firstName,
      String? lastName,
      String? phone,
      String? email,
      String? country,
      String? city,
      String? vehicle,
      String? message,}){
    _countryId = countryId;
    _firstName = firstName;
    _lastName = lastName;
    _phone = phone;
    _email = email;
    _country = country;
    _city = city;
    _vehicle = vehicle;
    _message = message;
}

  CarLeaseRequest.fromJson(dynamic json) {
    _countryId = json['country_id'];
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _phone = json['phone'];
    _email = json['email'];
    _country = json['country'];
    _city = json['city'];
    _vehicle = json['vehicle'];
    _message = json['message'];
  }
  String? _countryId;
  String? _firstName;
  String? _lastName;
  String? _phone;
  String? _email;
  String? _country;
  String? _city;
  String? _vehicle;
  String? _message;
CarLeaseRequest copyWith({
  String? countryId,
  String? firstName,
  String? lastName,
  String? phone,
  String? email,
  String? country,
  String? city,
  String? vehicle,
  String? message,
}) => CarLeaseRequest(  countryId: countryId ?? _countryId,
  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  phone: phone ?? _phone,
  email: email ?? _email,
  country: country ?? _country,
  city: city ?? _city,
  vehicle: vehicle ?? _vehicle,
  message: message ?? _message,
);
  String? get countryId => _countryId;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get phone => _phone;
  String? get email => _email;
  String? get country => _country;
  String? get city => _city;
  String? get vehicle => _vehicle;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['country_id'] = _countryId;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['phone'] = _phone;
    map['email'] = _email;
    map['country'] = _country;
    map['city'] = _city;
    map['vehicle'] = _vehicle;
    map['message'] = _message;
    map['type'] = "individual";
    return map;
  }

}