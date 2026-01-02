import '../../models/user/session/session_model.dart';

class LoginResponse {
  LoginResponse({
    String? plainTextToken,
    String? expiresAt,
    bool? verify,
    int? customerId,
    String? name,
    String? email,
    String? phone,
    int? pin,
    bool? verifyDocuments,
  }) {
    _plainTextToken = plainTextToken;
    _expiresAt = expiresAt;
    _verify = verify ?? false;
    _customerId = customerId;
    _name = name;
    _email = email;
    _phone = phone;
    //_pin = pin;
    _verifyDocuments = verifyDocuments;
  }

  LoginResponse.fromJson(dynamic json) {
    _plainTextToken = json['plainTextToken'];
    _expiresAt = json['expires_at'];
    _verify = json['verify'];
    _customerId = json['customer_id'];
    _name = json['name'];
    _email = json['email'];
    _phone = json['phone'];
    //_pin = json['pin'];
    _verifyDocuments = json['verify_document'];
  }

  toSession() => SessionModel(
      customerId: _customerId ?? 0,
      plainTextToken: plainTextToken ?? "",
      expiresAt:
          _expiresAt != null ? DateTime.parse(_expiresAt!) : DateTime.now(),
      isVerified: _verify ?? false,
      isDocumentsVerified: _verifyDocuments ?? false,
      name: _name ?? "",
      email: _email ?? "",
      phone: _phone ?? "");

  String? _plainTextToken;
  String? _expiresAt;
  bool? _verify = false;
  int? _customerId;
  String? _name;
  String? _email;
  String? _phone;
 // int? _pin;
  bool? _verifyDocuments = false;

  LoginResponse copyWith({
    String? plainTextToken,
    String? expiresAt,
  }) =>
      LoginResponse(
        plainTextToken: plainTextToken ?? _plainTextToken,
        expiresAt: expiresAt ?? _expiresAt,
      );

  String? get plainTextToken => _plainTextToken;

  String? get expiresAt => _expiresAt;

  //String? get pinCode => _pin.toString();

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['plainTextToken'] = _plainTextToken;
    map['expires_at'] = _expiresAt;
    map['verify'] = _verify;
    map['customer_id'] = _customerId;
    map['name'] = _name;
    map['email'] = _email;
    map['phone'] = _phone;
   // map['pin'] = _pin;
    map['verify_document'] = _verifyDocuments;
    return map;
  }
}
