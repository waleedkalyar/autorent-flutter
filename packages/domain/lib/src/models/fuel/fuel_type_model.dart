import 'dart:convert';
FuelTypeModel fuelTypeModelFromJson(String str) => FuelTypeModel.fromJson(json.decode(str));
String fuelTypeModelToJson(FuelTypeModel data) => json.encode(data.toJson());
class FuelTypeModel {
  FuelTypeModel({
      this.id, 
      this.title, 
      this.slug,});

  FuelTypeModel.fromJson(dynamic json) {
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