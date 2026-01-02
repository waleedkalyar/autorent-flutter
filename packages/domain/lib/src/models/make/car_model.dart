class CarModel {
  CarModel({
      int? id, 
      String? title, 
      String? slug,}){
    _id = id;
    _title = title;
    _slug = slug;
}

  CarModel.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _slug = json['slug'];
  }
  int? _id;
  String? _title;
  String? _slug;
CarModel copyWith({  int? id,
  String? title,
  String? slug,
}) => CarModel(  id: id ?? _id,
  title: title ?? _title,
  slug: slug ?? _slug,
);
  int? get id => _id;
  String? get title => _title;
  String? get slug => _slug;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['slug'] = _slug;
    return map;
  }

}