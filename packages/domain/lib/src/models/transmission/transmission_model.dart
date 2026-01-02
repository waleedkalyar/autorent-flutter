import 'dart:convert';
TransmissionModel transmissionModelFromJson(String str) => TransmissionModel.fromJson(json.decode(str));
String transmissionModelToJson(TransmissionModel data) => json.encode(data.toJson());
class TransmissionModel {
  TransmissionModel({
      this.id, 
      this.title, 
      this.slug,});

  TransmissionModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
  }
  int? id;
  String? title;
  String? slug;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['slug'] = slug;
    return map;
  }

}