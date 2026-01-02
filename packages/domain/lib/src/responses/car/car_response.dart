class CarResponse {
  CarResponse({
    int? id,
    String? countryname,
    String? title,
    String? slug,
    String? daily,
    String? dailysale,
    String? weekly,
    String? weeklysale,
    String? monthly,
    String? monthlysale,
    String? summary,
    String? make,
    String? model,
    String? transmission,
    String? year,
    String? warranty,
    String? regionalSpecification,
    String? bodytype,
    String? fueltype,
    String? cylinder,
    String? color,
    String? bodyCondition,
    String? door,
    String? seat,
    Media? media,
    String? carRentalLink,
    String? carCategory,
    int? bookNow,
    int? dailyActive,
    int? weeklyActive,
    int? monthlyActive,
  }) {
    _id = id;
    _countryname = countryname;
    _title = title;
    _slug = slug;
    _daily = daily;
    _dailysale = dailysale;
    _weekly = weekly;
    _weeklysale = weeklysale;
    _monthly = monthly;
    _monthlysale = monthlysale;
    _summary = summary;
    _make = make;
    _model = model;
    _transmission = transmission;
    _year = year;
    _warranty = warranty;
    _regionalSpecification = regionalSpecification;
    _bodytype = bodytype;
    _fueltype = fueltype;
    _cylinder = cylinder;
    _color = color;
    _bodyCondition = bodyCondition;
    _door = door;
    _seat = seat;
    _media = media;
    _carRentalLink = carRentalLink;
    _carCategory = carCategory;
    _bookNow = bookNow;
    _dailyActive = dailyActive;
    _weeklyActive = weeklyActive;
    _monthlyActive = monthlyActive;
  }

  CarResponse.fromJson(dynamic json) {
    _id = json['id'];
    _countryname = json['countryname'];
    _title = json['title'];
    _slug = json['slug'];
    _daily = json['daily'];
    _dailysale = json['dailysale'];
    _weekly = json['weekly'];
    _weeklysale = json['weeklysale'];
    _monthly = json['monthly'];
    _monthlysale = json['monthlysale'];
    _summary = json['summary'];
    _make = json['make'];
    _model = json['model'];
    _transmission = json['transmission'];
    _year = json['year'];
    _warranty = json['warranty'];
    _regionalSpecification = json['regional_specification'];
    _bodytype = json['bodytype'];
    _fueltype = json['fueltype'];
    _cylinder = json['cylinder'];
    _color = json['color'];
    _bodyCondition = json['body_condition'];
    _door = json['door'];
    _seat = json['seat'];
    _media = json['media'] != null ? Media.fromJson(json['media']) : null;
    _carRentalLink = json['rental_car_link'];
    _carCategory = json['car_category'];
    _bookNow = json["book_now"];
    _dailyActive = json["dailyactive"];
    _weeklyActive = json["weeklyactive"];
    _monthlyActive = json["monthlyactive"];
  }

  int? _id;
  String? _countryname;
  String? _title;
  String? _slug;
  String? _daily;
  String? _dailysale;
  String? _weekly;
  String? _weeklysale;
  String? _monthly;
  String? _monthlysale;
  String? _summary;
  String? _make;
  String? _model;
  String? _transmission;
  String? _year;
  String? _warranty;
  String? _regionalSpecification;
  String? _bodytype;
  String? _fueltype;
  String? _cylinder;
  String? _color;
  String? _bodyCondition;
  String? _door;
  String? _seat;
  Media? _media;
  String? _carRentalLink;
  String? _carCategory;
  int? _bookNow;
  int? _dailyActive;
  int? _weeklyActive;
  int? _monthlyActive;

  CarResponse copyWith({
    int? id,
    String? countryname,
    String? title,
    String? slug,
    String? daily,
    String? dailysale,
    String? weekly,
    String? weeklysale,
    String? monthly,
    String? monthlysale,
    String? summary,
    String? make,
    String? model,
    String? transmission,
    String? year,
    String? warranty,
    String? regionalSpecification,
    String? bodytype,
    String? fueltype,
    String? cylinder,
    String? color,
    String? bodyCondition,
    String? door,
    String? seat,
    Media? media,
  }) =>
      CarResponse(
        id: id ?? _id,
        countryname: countryname ?? _countryname,
        title: title ?? _title,
        slug: slug ?? _slug,
        daily: daily ?? _daily,
        dailysale: dailysale ?? _dailysale,
        weekly: weekly ?? _weekly,
        weeklysale: weeklysale ?? _weeklysale,
        monthly: monthly ?? _monthly,
        monthlysale: monthlysale ?? _monthlysale,
        summary: summary ?? _summary,
        make: make ?? _make,
        model: model ?? _model,
        transmission: transmission ?? _transmission,
        year: year ?? _year,
        warranty: warranty ?? _warranty,
        regionalSpecification: regionalSpecification ?? _regionalSpecification,
        bodytype: bodytype ?? _bodytype,
        fueltype: fueltype ?? _fueltype,
        cylinder: cylinder ?? _cylinder,
        color: color ?? _color,
        bodyCondition: bodyCondition ?? _bodyCondition,
        door: door ?? _door,
        seat: seat ?? _seat,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get countryname => _countryname;

  String? get title => _title;

  String? get slug => _slug;

  String? get daily => _daily;

  String? get dailysale => _dailysale;

  String? get weekly => _weekly;

  String? get weeklysale => _weeklysale;

  String? get monthly => _monthly;

  String? get monthlysale => _monthlysale;

  String? get summary => _summary;

  String? get make => _make;

  String? get model => _model;

  String? get transmission => _transmission;

  String? get year => _year;

  String? get warranty => _warranty;

  String? get regionalSpecification => _regionalSpecification;

  String? get bodytype => _bodytype;

  String? get fueltype => _fueltype;

  String? get cylinder => _cylinder;

  String? get color => _color;

  String? get bodyCondition => _bodyCondition;

  String? get door => _door;

  String? get seat => _seat;

  Media? get media => _media;

  String? get carRentalLink => _carRentalLink;

  String? get carCategory => _carCategory;

  int? get bookNow => _bookNow;

  bool get isBookEnabled => _bookNow == 1;

  bool get isDailyActive => _dailyActive == 1;

  bool get isWeeklyActive => _weeklyActive == 1;

  bool get isMonthlyActive => _monthlyActive == 1;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['countryname'] = _countryname;
    map['title'] = _title;
    map['slug'] = _slug;
    map['daily'] = _daily;
    map['dailysale'] = _dailysale;
    map['weekly'] = _weekly;
    map['weeklysale'] = _weeklysale;
    map['monthly'] = _monthly;
    map['monthlysale'] = _monthlysale;
    map['summary'] = _summary;
    map['make'] = _make;
    map['model'] = _model;
    map['transmission'] = _transmission;
    map['year'] = _year;
    map['warranty'] = _warranty;
    map['regional_specification'] = _regionalSpecification;
    map['bodytype'] = _bodytype;
    map['fueltype'] = _fueltype;
    map['cylinder'] = _cylinder;
    map['color'] = _color;
    map['body_condition'] = _bodyCondition;
    map['door'] = _door;
    map['seat'] = _seat;
    map['car_category'] = _carCategory;
    map['book_now'] = _bookNow;

    map['dailyactive'] = _dailyActive;
    map['weeklyactive'] = _weeklyActive;
    map['monthlyactive'] = _monthlyActive;

    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    map['rental_car_link'] = _carRentalLink;
    return map;
  }
}

class Media {
  Media({
    String? title,
    String? alt,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
  }

  Media.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _path;

  Media copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      Media(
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
