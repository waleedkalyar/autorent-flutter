class RoadsideLeaseRequest {
  RoadsideLeaseRequest({
      String? countryId,
      String? firstName,
      String? lastName,
      String? email,
      String? phone,
      String? bookingRefNo,
      String? breakdownLocation,
      String? message,}){
    _countryId = countryId;
    _firstName = firstName;
    _lastName = lastName;
    _email = email;
    _phone = phone;
    _bookingRefNo = bookingRefNo;
    _breakdownLocation = breakdownLocation;
    _message = message;
}

  RoadsideLeaseRequest.fromJson(dynamic json) {
    _countryId = json['country_id'];
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _email = json['email'];
    _phone = json['phone'];
    _bookingRefNo = json['booking_ref_no'];
    _breakdownLocation = json['breakdown_location'];
    _message = json['message'];
  }
  String? _countryId;
  String? _firstName;
  String? _lastName;
  String? _email;
  String? _phone;
  String? _bookingRefNo;
  String? _breakdownLocation;
  String? _message;
RoadsideLeaseRequest copyWith({
  String? countryId,
  String? firstName,
  String? lastName,
  String? email,
  String? phone,
  String? bookingRefNo,
  String? breakdownLocation,
  String? message,
}) => RoadsideLeaseRequest(  countryId: countryId ?? _countryId,
  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  email: email ?? _email,
  phone: phone ?? _phone,
  bookingRefNo: bookingRefNo ?? _bookingRefNo,
  breakdownLocation: breakdownLocation ?? _breakdownLocation,
  message: message ?? _message,
);
  String? get countryId => _countryId;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get email => _email;
  String? get phone => _phone;
  String? get bookingRefNo => _bookingRefNo;
  String? get breakdownLocation => _breakdownLocation;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['country_id'] = _countryId;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['email'] = _email;
    map['phone'] = _phone;
    map['booking_ref_no'] = _bookingRefNo;
    map['breakdown_location'] = _breakdownLocation;
    map['message'] = _message;
    return map;
  }

}