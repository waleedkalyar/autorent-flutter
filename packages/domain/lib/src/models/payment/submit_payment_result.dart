import 'dart:convert';
SubmitPaymentResult submitPaymentResultFromJson(String str) => SubmitPaymentResult.fromJson(json.decode(str));
String submitPaymentResultToJson(SubmitPaymentResult data) => json.encode(data.toJson());
class SubmitPaymentResult {
  SubmitPaymentResult({
      this.status, 
      this.errorText, 
      this.error, 
      this.result, 
      this.respDateTime, 
      this.trackid,});

  SubmitPaymentResult.fromJson(dynamic json) {
    status = json['status'];
    errorText = json['errorText'];
    error = json['error'];
    result = json['result'];
    respDateTime = json['respDateTime'];
    trackid = json['trackid'];
  }
  String? status;
  String? errorText;
  String? error;
  String? result;
  String? respDateTime;
  String? trackid;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['errorText'] = errorText;
    map['error'] = error;
    map['result'] = result;
    map['respDateTime'] = respDateTime;
    map['trackid'] = trackid;
    return map;
  }

}