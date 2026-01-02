import 'dart:convert';
/// country_id : "1"
/// vehicle : "testing"
/// name : "Irfan Sarwar Khan"
/// company : "Khan Enterprise"
/// phone : "+971502269049"
/// email : "khan@khan.com"
/// message : "Please do nothing for me!!!"

VehicleEnquiryRequest vehicleEnquiryRequestFromJson(String str) => VehicleEnquiryRequest.fromJson(json.decode(str));
String vehicleEnquiryRequestToJson(VehicleEnquiryRequest data) => json.encode(data.toJson());
class VehicleEnquiryRequest {
  VehicleEnquiryRequest({
      String? countryId, 
      String? vehicle, 
      String? name, 
      String? company, 
      String? phone, 
      String? email, 
      String? message,}){
    _countryId = countryId;
    _vehicle = vehicle;
    _name = name;
    _company = company;
    _phone = phone;
    _email = email;
    _message = message;
}

  VehicleEnquiryRequest.fromJson(dynamic json) {
    _countryId = json['country_id'];
    _vehicle = json['vehicle'];
    _name = json['name'];
    _company = json['company'];
    _phone = json['phone'];
    _email = json['email'];
    _message = json['message'];
  }
  String? _countryId;
  String? _vehicle;
  String? _name;
  String? _company;
  String? _phone;
  String? _email;
  String? _message;
VehicleEnquiryRequest copyWith({  String? countryId,
  String? vehicle,
  String? name,
  String? company,
  String? phone,
  String? email,
  String? message,
}) => VehicleEnquiryRequest(  countryId: countryId ?? _countryId,
  vehicle: vehicle ?? _vehicle,
  name: name ?? _name,
  company: company ?? _company,
  phone: phone ?? _phone,
  email: email ?? _email,
  message: message ?? _message,
);
  String? get countryId => _countryId;
  String? get vehicle => _vehicle;
  String? get name => _name;
  String? get company => _company;
  String? get phone => _phone;
  String? get email => _email;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['country_id'] = _countryId;
    map['vehicle'] = _vehicle;
    map['name'] = _name;
    map['company'] = _company;
    map['phone'] = _phone;
    map['email'] = _email;
    map['message'] = _message;
    return map;
  }

}