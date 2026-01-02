import 'dart:convert';
PageDetailModel pageDetailModelFromJson(String str) => PageDetailModel.fromJson(json.decode(str));
String pageDetailModelToJson(PageDetailModel data) => json.encode(data.toJson());
class PageDetailModel {
  PageDetailModel({
      String? title, 
      String? subtitle, 
      String? content, 
      String? createdAt,}){
    _title = title;
    _subtitle = subtitle;
    _content = content;
    _createdAt = createdAt;
}

  PageDetailModel.fromJson(dynamic json) {
    _title = json['title'];
    _subtitle = json['subtitle'];
    _content = json['content'];
    _createdAt = json['created_at'];
  }
  String? _title;
  String? _subtitle;
  String? _content;
  String? _createdAt;
PageDetailModel copyWith({  String? title,
  String? subtitle,
  String? content,
  String? createdAt,
}) => PageDetailModel(  title: title ?? _title,
  subtitle: subtitle ?? _subtitle,
  content: content ?? _content,
  createdAt: createdAt ?? _createdAt,
);
  String? get title => _title;
  String? get subtitle => _subtitle;
  String? get content => _content;
  String? get createdAt => _createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['subtitle'] = _subtitle;
    map['content'] = _content;
    map['created_at'] = _createdAt;
    return map;
  }

}