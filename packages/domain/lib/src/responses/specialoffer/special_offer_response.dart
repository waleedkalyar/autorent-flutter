class SpecialOfferResponse {
  SpecialOfferResponse({
    int? id,
    String? title,
    String? carSlug,
    String? subtitle,
    String? content,
    OfferMedia? media,
    String? flag,
  }) {
    _id = id;
    _title = title;
    _carSlug = carSlug;
    _subtitle = subtitle;
    _content = content;
    _media = media;
    _flag = flag;
  }

  SpecialOfferResponse.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _carSlug = json['carslug'];
    _subtitle = json['subtitle'];
    _content = json['content'];
    _media = json['media'] != null ? OfferMedia.fromJson(json['media']) : null;
    _flag = json['flag'];
  }

  int? _id;
  String? _title;
  String? _subtitle;
  String? _content;
  String? _carSlug;
  OfferMedia? _media;
  String? _flag;

  SpecialOfferResponse copyWith({
    int? id,
    String? title,
    String? subtitle,
    String? content,
    OfferMedia? media,
  }) =>
      SpecialOfferResponse(
        id: id ?? _id,
        title: title ?? _title,
        subtitle: subtitle ?? _subtitle,
        content: content ?? _content,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get title => _title;

  String? get carSlug => _carSlug;

  String? get subtitle => _subtitle;

  String? get content => _content;

  OfferMedia? get media => _media;

  String? get flag => _flag;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['carslug'] = _carSlug;
    map['subtitle'] = _subtitle;
    map['content'] = _content;
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    map['flag'] = _flag;
    return map;
  }
}

class OfferMedia {
  OfferMedia({
    String? title,
    String? alt,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
  }

  OfferMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _path;

  OfferMedia copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      OfferMedia(
        title: title ?? _title,
        alt: alt ?? _alt,
        path: path ?? _path,
      );

  String? get title => _title;

  String? get alt => _alt;

  String? get path => _path;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['alt'] = _alt;
    map['path'] = _path;
    return map;
  }
}
