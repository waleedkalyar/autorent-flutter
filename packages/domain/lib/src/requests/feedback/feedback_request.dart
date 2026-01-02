class FeedbackRequest {
  FeedbackRequest({
      String? countryId,
      String? firstName,
      String? lastName,
      String? phone,
      String? email,
      String? message,
  }){
    _countryId = countryId;
    _firstName = firstName;
    _lastName = lastName;
    _phone = phone;
    _email = email;
    _message = message;
}

FeedbackRequest.fromJson(dynamic json) {
    _countryId = json['country_id'];
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _phone = json['phone'];
    _email = json['email'];
    _message = json['message'];
  }
  String? _countryId;
  String? _firstName;
  String? _lastName;
  String? _phone;
  String? _email;
  String? _message;
FeedbackRequest copyWith({
  String? countryId,
  String? firstName,
  String? lastName,
  String? phone,
  String? email,
  String? message,
}) => FeedbackRequest(
  countryId: countryId ?? _countryId,
  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  phone: phone ?? _phone,
  email: email ?? _email,
  message: message ?? _message,
);
  String? get countryId => _countryId;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get phone => _phone;
  String? get email => _email;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['country_id'] = _countryId;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['phone'] = _phone;
    map['email'] = _email;
    map['message'] = _message;
    return map;
  }

}