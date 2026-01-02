import 'dart:convert';
CarCategory carCategoryFromJson(String str) => CarCategory.fromJson(json.decode(str));
String carCategoryToJson(CarCategory data) => json.encode(data.toJson());
class CarCategory {
  CarCategory({
      this.id, 
      this.title, 
      this.slug,});

  CarCategory.fromJson(dynamic json) {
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