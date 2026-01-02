class CarMake {
  CarMake(
      {int? id, String? title, String? slug, String? media, int? carCount}) {
    _id = id;
    _title = title;
    _slug = slug;
    _media = media;
    _carCount = carCount;
  }

  CarMake.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _slug = json['slug'];
    _media = json['media'];
    _carCount = json['car_count'];
  }

  int? _id;
  String? _title;
  String? _slug;
  String? _media;
  int? _carCount;

  CarMake copyWith({
    int? id,
    String? title,
    String? slug,
    String? media,
    int? carCount,
  }) =>
      CarMake(
        id: id ?? _id,
        title: title ?? _title,
        slug: slug ?? _slug,
        media: media ?? _media,
        carCount: carCount ?? _carCount,
      );

  int? get id => _id;

  String? get title => _title;

  String? get slug => _slug;

  String? get media => _media;

  int? get carCount => _carCount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['slug'] = _slug;
    map['media'] = _media;
    map['car_count'] = _carCount;
    return map;
  }
}
