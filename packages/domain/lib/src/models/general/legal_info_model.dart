class LegalInfoModel {
  LegalInfoModel({
      String? title, 
      String? subtitle, 
      String? slug, 
      String? content, 
      String? createdAt, 
      dynamic media, 
      List<dynamic>? metadata, 
      Seo? seo, 
      List<dynamic>? seometa,}){
    _title = title;
    _subtitle = subtitle;
    _slug = slug;
    _content = content;
    _createdAt = createdAt;
    _media = media;
    _metadata = metadata;
    _seo = seo;
    _seometa = seometa;
}

  LegalInfoModel.fromJson(dynamic json) {
    _title = json['title'];
    _subtitle = json['subtitle'];
    _slug = json['slug'];
    _content = json['content'];
    _createdAt = json['created_at'];
    _media = json['media'];
    if (json['metadata'] != null) {
      _metadata = [];
      // json['metadata'].forEach((v) {
      //   _metadata?.add(Dynamic.fromJson(v));
      // });
    }
    _seo = json['seo'] != null ? Seo.fromJson(json['seo']) : null;
    if (json['seometa'] != null) {
      _seometa = [];
      // json['seometa'].forEach((v) {
      //   _seometa?.add(Dynamic.fromJson(v));
      // });
    }
  }
  String? _title;
  String? _subtitle;
  String? _slug;
  String? _content;
  String? _createdAt;
  dynamic _media;
  List<dynamic>? _metadata;
  Seo? _seo;
  List<dynamic>? _seometa;
LegalInfoModel copyWith({  String? title,
  String? subtitle,
  String? slug,
  String? content,
  String? createdAt,
  dynamic media,
  List<dynamic>? metadata,
  Seo? seo,
  List<dynamic>? seometa,
}) => LegalInfoModel(  title: title ?? _title,
  subtitle: subtitle ?? _subtitle,
  slug: slug ?? _slug,
  content: content ?? _content,
  createdAt: createdAt ?? _createdAt,
  media: media ?? _media,
  metadata: metadata ?? _metadata,
  seo: seo ?? _seo,
  seometa: seometa ?? _seometa,
);
  String? get title => _title;
  String? get subtitle => _subtitle;
  String? get slug => _slug;
  String? get content => _content;
  String? get createdAt => _createdAt;
  dynamic get media => _media;
  List<dynamic>? get metadata => _metadata;
  Seo? get seo => _seo;
  List<dynamic>? get seometa => _seometa;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['subtitle'] = _subtitle;
    map['slug'] = _slug;
    map['content'] = _content;
    map['created_at'] = _createdAt;
    map['media'] = _media;
    if (_metadata != null) {
      map['metadata'] = _metadata?.map((v) => v.toJson()).toList();
    }
    if (_seo != null) {
      map['seo'] = _seo?.toJson();
    }
    if (_seometa != null) {
      map['seometa'] = _seometa?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Seo {
  Seo({
      String? title, 
      dynamic description, 
      dynamic keywords,}){
    _title = title;
    _description = description;
    _keywords = keywords;
}

  Seo.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _keywords = json['keywords'];
  }
  String? _title;
  dynamic _description;
  dynamic _keywords;
Seo copyWith({  String? title,
  dynamic description,
  dynamic keywords,
}) => Seo(  title: title ?? _title,
  description: description ?? _description,
  keywords: keywords ?? _keywords,
);
  String? get title => _title;
  dynamic get description => _description;
  dynamic get keywords => _keywords;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['keywords'] = _keywords;
    return map;
  }

}