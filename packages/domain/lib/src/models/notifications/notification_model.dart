import 'dart:convert';

NotificationModel notificationModelFromJson(String str) =>
    NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) =>
    json.encode(data.toJson());

class NotificationModel {
  NotificationModel({
    int? id,
    String? title,
    String? link,
    String? content,
    int? order,
    String? pin,
    String? createdAt,
    NotificationMedia? media,
  }) {
    _id = id;
    _title = title;
    _link = link;
    _content = content;
    _order = order;
    _pin = pin;
    _createdAt = createdAt;
    _media = media;
  }

  NotificationModel.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _link = json['link'];
    _content = json['content'];
    _order = json['order'];
    _pin = json['pin'];
    _createdAt = json['created_at'];
    _media = json['media'] != null
        ? NotificationMedia.fromJson(json['media'])
        : null;
  }

  int? _id;
  String? _title;
  String? _link;
  String? _content;
  int? _order;
  String? _pin;
  String? _createdAt;
  NotificationMedia? _media;

  NotificationModel copyWith({
    int? id,
    String? title,
    String? link,
    String? content,
    int? order,
    String? pin,
    String? createdAt,
    NotificationMedia? media,
  }) =>
      NotificationModel(
        id: id ?? _id,
        title: title ?? _title,
        link: link ?? _link,
        content: content ?? _content,
        order: order ?? _order,
        pin: pin ?? _pin,
        createdAt: createdAt ?? _createdAt,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get title => _title;

  String? get link => _link;

  String? get content => _content;

  int? get order => _order;

  String? get pin => _pin;

  DateTime get createdAt =>
      _createdAt != null ? DateTime.parse("$_createdAt") : DateTime.now();

  NotificationMedia? get media => _media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['link'] = _link;
    map['content'] = _content;
    map['order'] = _order;
    map['pin'] = _pin;
    map['created_at'] = _createdAt;
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    return map;
  }
}

NotificationMedia notificationMediaFromJson(String str) =>
    NotificationMedia.fromJson(json.decode(str));

String notificationMediaToJson(NotificationMedia data) => json.encode(data.toJson());

class NotificationMedia {
  NotificationMedia({
    String? title,
    String? alt,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
  }

  NotificationMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _path;

  NotificationMedia copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      NotificationMedia(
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
