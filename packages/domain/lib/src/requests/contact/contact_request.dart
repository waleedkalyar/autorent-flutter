class ContactRequest {
  ContactRequest({
    String? countryId,
    String? name,
    String? subject,
    String? email,
    String? phone,
    String? address,
    String? message,
  }) {
    _countryId = countryId;
    _name = name;
    _subject = subject;
    _email = email;
    _phone = phone;
    _address = address;
    _message = message;
  }

  ContactRequest.fromJson(dynamic json) {
    _countryId = json['country_id'];
    _name = json['name'];
    _subject = json['subject'];
    _email = json['email'];
    _phone = json['phone'];
    _address = json['address'];
    _message = json['message'];
  }

  String? _countryId;
  String? _name;
  String? _subject;
  String? _email;
  String? _phone;
  String? _address;
  String? _message;

  ContactRequest copyWith({
    String? countryId,
    String? name,
    String? subject,
    String? email,
    String? phone,
    String? address,
    String? message,
  }) =>
      ContactRequest(
        countryId: countryId ?? _countryId,
        name: name ?? _name,
        subject: subject ?? _subject,
        email: email ?? _email,
        phone: phone ?? _phone,
        address: address ?? _address,
        message: message ?? _message,
      );

  String? get countryId => _countryId;

  String? get name => _name;

  String? get subject => _subject;

  String? get email => _email;

  String? get phone => _phone;

  String? get address => _address;

  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['country_id'] = _countryId;
    map['name'] = _name;
    map['subject'] = _subject;
    map['email'] = _email;
    map['phone'] = _phone;
    map['address'] = _address;
    map['message'] = _message;
    return map;
  }
}
