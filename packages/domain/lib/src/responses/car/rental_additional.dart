class RentalAdditional {
  RentalAdditional({
    int? id,
    String? additionalId,
    String? title,
    String? description,
    String? type,
    String? daily,
    String? weekly,
    String? monthly,
    int? mandatory,
    String? conditional,
    String? serviceType,
    int? isDefault,
    String? warning
  }) {
    _id = id;
    _additionalId = additionalId;
    _title = title;
    _description = description;
    _type = type;
    _daily = daily;
    _weekly = weekly;
    _monthly = monthly;
    _mandatory = mandatory;
    _conditional = conditional;
    _serviceType = serviceType;
    _default = isDefault;
    _warning = warning;
  }

  RentalAdditional.fromJson(dynamic json) {
    _id = json['id'];
    _additionalId = json['additional_id'];
    _title = json['title'];
    _description = json['description'];
    _type = json['type'];
    _daily = json['daily'];
    _weekly = json['weekly'];
    _monthly = json['monthly'];
    _mandatory = json['mandatory'];
    _conditional = json['conditional'];
    _serviceType = json['service_type'];
    _default = json['default'];
    _warning = json['warning'];
  }

  int? _id;
  String? _additionalId;
  String? _title;
  String? _description;
  String? _type;
  String? _daily;
  String? _weekly;
  String? _monthly;
  int? _mandatory;
  String? _conditional;
  String? _serviceType;
  int? _default;
  String? _warning;


  RentalAdditional copyWith({
    int? id,
    String? title,
    String? description,
    String? type,
    String? daily,
    String? weekly,
    String? monthly,
  }) =>
      RentalAdditional(
        id: id ?? _id,
        title: title ?? _title,
        description: description ?? _description,
        type: type ?? _type,
        daily: daily ?? _daily,
        weekly: weekly ?? _weekly,
        monthly: monthly ?? _monthly,
      );

  int? get id => _id;

  String? get additionalId => _additionalId;

  String? get title => _title;

  String? get description => _description;

  String? get type => _type;

  String? get daily => _daily;

  String? get weekly => _weekly;

  String? get monthly => _monthly;

  bool get isMandatory => _mandatory == 1;

  String? get conditional => _conditional;

  bool get isHideByDefault => (additionalId == "13" || additionalId == "14");

  bool get isDefault => _default == 1;

  String? get serviceType => _serviceType;

  String? get warning => _warning;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['additional_id'] = _additionalId;
    map['title'] = _title;
    map['description'] = _description;
    map['type'] = _type;
    map['daily'] = _daily;
    map['weekly'] = _weekly;
    map['monthly'] = _monthly;
    map['mandatory'] = _mandatory;
    map['conditional'] = _conditional;
    map['service_type'] = _serviceType;
    map['default'] = _default;
    map['warning'] = _warning;
    return map;
  }
}
