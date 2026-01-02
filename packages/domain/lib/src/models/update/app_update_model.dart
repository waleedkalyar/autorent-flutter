import 'dart:convert';
AppUpdateModel appUpdateModelFromJson(String str) => AppUpdateModel.fromJson(json.decode(str));
String appUpdateModelToJson(AppUpdateModel data) => json.encode(data.toJson());
class AppUpdateModel {
  AppUpdateModel({
      this.title, 
      this.description, 
      this.type, 
      this.version, 
      this.forceupdate, 
      this.requiredlogout,});

  AppUpdateModel.fromJson(dynamic json) {
    title = json['title'];
    description = json['description'];
    type = json['type'];
    version = json['version'];
    forceupdate = json['forceupdate'];
    requiredlogout = json['requiredlogout'];
  }
  String? title;
  String? description;
  String? type;
  String? version;
  int? forceupdate;
  int? requiredlogout;

  bool get isForceUpdate => forceupdate == 1;
  bool get isRequiredLogout => requiredlogout == 1;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['description'] = description;
    map['type'] = type;
    map['version'] = version;
    map['forceupdate'] = forceupdate;
    map['requiredlogout'] = requiredlogout;
    return map;
  }

}