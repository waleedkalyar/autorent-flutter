class SplashResponse {
  SplashResponse({
    int? id,
    String? title,
    String? subtitle,
    String? content,
    SplashMedia? media,
  }) {
    _id = id;
    _title = title;
    _subtitle = subtitle;
    _content = content;
    _media = media;
  }

  SplashResponse.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _subtitle = json['subtitle'];
    _content = json['content'];
    _media = json['media'] != null ? SplashMedia.fromJson(json['media']) : null;
  }

  int? _id;
  String? _title;
  String? _subtitle;
  String? _content;
  SplashMedia? _media;

  SplashResponse copyWith({
    int? id,
    String? title,
    String? subtitle,
    String? content,
    SplashMedia? media,
  }) =>
      SplashResponse(
        id: id ?? _id,
        title: title ?? _title,
        subtitle: subtitle ?? _subtitle,
        content: content ?? _content,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get title => _title;

  String? get subtitle => _subtitle;

  String? get content => _content;

  SplashMedia? get media => _media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['subtitle'] = _subtitle;
    map['content'] = _content;
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    return map;
  }
}

class SplashMedia {
  SplashMedia({
    String? title,
    String? alt,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
  }

  SplashMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _path;

  SplashMedia copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      SplashMedia(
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
