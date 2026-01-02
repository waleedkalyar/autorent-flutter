class CarBody {
  CarBody({
    int? id,
    int? countryId,
    dynamic stateId,
    String? title,
    String? slug,
    String? description,
    dynamic parent,
    int? userId,
    int? statusId,
    String? createdAt,
    String? updatedAt,
    String? image,
    int? count,
  }) {
    _id = id;
    _countryId = countryId;
    _stateId = stateId;
    _title = title;
    _slug = slug;
    _description = description;
    _parent = parent;
    _userId = userId;
    _statusId = statusId;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _image = image;
    _count = count;
  }

  CarBody.fromJson(dynamic json) {
    _id = json['id'];
    _countryId = json['country_id'];
    _stateId = json['state_id'];
    _title = json['title'];
    _slug = json['slug'];
    _description = json['description'];
    _parent = json['parent'];
    _userId = json['user_id'];
    _statusId = json['status_id'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _image = json['media'];
    _count = json['count'];
  }

  int? _id;
  int? _countryId;
  dynamic _stateId;
  String? _title;
  String? _slug;
  String? _description;
  dynamic _parent;
  int? _userId;
  int? _statusId;
  String? _createdAt;
  String? _updatedAt;
  String? _image;
  int? _count;

  CarBody copyWith({
    int? id,
    int? countryId,
    dynamic stateId,
    String? title,
    String? slug,
    String? description,
    dynamic parent,
    int? userId,
    int? statusId,
    String? createdAt,
    String? updatedAt,
    String? image,
  }) =>
      CarBody(
        id: id ?? _id,
        countryId: countryId ?? _countryId,
        stateId: stateId ?? _stateId,
        title: title ?? _title,
        slug: slug ?? _slug,
        description: description ?? _description,
        parent: parent ?? _parent,
        userId: userId ?? _userId,
        statusId: statusId ?? _statusId,
        createdAt: createdAt ?? _createdAt,
        updatedAt: updatedAt ?? _updatedAt,
        image: image ?? _image,
      );

  int? get id => _id;

  int? get countryId => _countryId;

  dynamic get stateId => _stateId;

  String? get title => _title;

  String? get slug => _slug;

  String? get description => _description;

  dynamic get parent => _parent;

  int? get userId => _userId;

  int? get statusId => _statusId;

  String? get createdAt => _createdAt;

  String? get updatedAt => _updatedAt;

  String? get image => _image;

  int? get count => _count;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['country_id'] = _countryId;
    map['state_id'] = _stateId;
    map['title'] = _title;
    map['slug'] = _slug;
    map['description'] = _description;
    map['parent'] = _parent;
    map['user_id'] = _userId;
    map['status_id'] = _statusId;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['media'] = _image;
    map['count'] = _count;
    return map;
  }
}
