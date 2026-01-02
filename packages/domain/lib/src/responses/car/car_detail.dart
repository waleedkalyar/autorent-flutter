import 'rental_additional.dart';

class CarDetail {
  CarDetail({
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
    String? carCategory,
    String? cylinder,
    String? color,
    String? bodyCondition,
    String? door,
    String? seat,
    int? bookNow,
    int? dailyActive,
    int? weeklyActive,
    int? monthlyActive,
    List<DetailMedia>? media,
    CarattributesAttr? carattributesAttr,
    List<RentalAdditional>? rentalAdditional,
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
    _bookNow = bookNow;
    _dailyActive = dailyActive;
    _weeklyActive = weeklyActive;
    _monthlyActive = monthlyActive;
    _media = media;
    _carattributesAttr = carattributesAttr;
    _rentalAdditional = rentalAdditional;
    _carCategory = carCategory;
  }

  CarDetail.fromJson(dynamic json) {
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
    _bookNow = json['book_now'];
    _carCategory = json['car_category'];
    _bodyCondition = json['body_condition'];
    _door = json['door'];
    _seat = json['seat'];
    _dailyActive = json['dailyactive'];
    _weeklyActive = json['weeklyactive'];
    _monthlyActive = json['monthlyactive'];
    if (json['media'] != null) {
      if (json['media'] is List) {
        _media = [];
        json['media'].forEach((v) {
          _media?.add(DetailMedia.fromJson(v));
        });
      } else {
        _media = [];
        _media?.add(DetailMedia.fromJson(json['media']));
      }
    }
    _carattributesAttr = json['carattributes_attr'] != null
        ? CarattributesAttr.fromJson(json['carattributes_attr'])
        : null;
    if (json['rental_additional'] != null) {
      _rentalAdditional = [];
      json['rental_additional'].forEach((v) {
        _rentalAdditional?.add(RentalAdditional.fromJson(v));
      });
    } else {
      null;
    }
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
  String? _carCategory;
  String? _bodyCondition;
  String? _door;
  String? _seat;
  int? _bookNow;

  int? _dailyActive;
  int? _weeklyActive;
  int? _monthlyActive;

  List<DetailMedia>? _media;
  CarattributesAttr? _carattributesAttr;
  List<RentalAdditional>? _rentalAdditional;

  CarDetail copyWith({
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
    List<DetailMedia>? media,
    CarattributesAttr? carattributesAttr,
  }) =>
      CarDetail(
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
        carattributesAttr: carattributesAttr ?? _carattributesAttr,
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

  String? get carCategory => _carCategory;

  String? get bodyCondition => _bodyCondition;

  String? get door => _door;

  String? get seat => _seat;

  int? get bookNow => _bookNow;

  bool get isBookEnabled => _bookNow == 1;

  bool get isDailyActive => _dailyActive == 1;

  bool get isWeeklyActive => _weeklyActive == 1;

  bool get isMonthlyActive => _monthlyActive == 1;

  List<DetailMedia>? get media => _media;

  CarattributesAttr? get carattributesAttr => _carattributesAttr;

  List<RentalAdditional>? get rentalAdditional => _rentalAdditional;

  List<RentalAdditional>? getFilteredDisplayableRentalAdditional(
      List<RentalAdditional> selectedAdditionals) {
    if (rentalAdditional == null) return null;

    final Map<String?, List<RentalAdditional>> groupedByServiceType = {};

    for (final item in rentalAdditional!) {
      final serviceType = item.serviceType;
      groupedByServiceType.putIfAbsent(serviceType, () => []).add(item);
    }

    final List<RentalAdditional> result = [];

    for (final entry in groupedByServiceType.entries) {
      final serviceType = entry.key;
      final group = entry.value;

      // First try to find a selected item for this service type
      final selected = selectedAdditionals.firstWhere(
            (s) => s.serviceType == serviceType,
        orElse: () {
          // If not found, find one marked as default
          return group.firstWhere(
                (g) => g.isDefault,
            orElse: () => group.first, // fallback: return any
          );
        },
      );

      result.add(selected);
    }


    // 🔽 Sort by additionalId as integer
    result.sort((a, b) {
      final intA = int.tryParse(a.additionalId ?? '') ?? 0;
      final intB = int.tryParse(b.additionalId ?? '') ?? 0;
      return intA.compareTo(intB);
    });


    return result;
  }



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
    map['car_category'] = _carCategory;
    map['cylinder'] = _cylinder;
    map['color'] = _color;
    map['body_condition'] = _bodyCondition;
    map['door'] = _door;
    map['seat'] = _seat;
    map['book_now'] = _bookNow;
    map['dailyactive'] = _dailyActive;
    map['weeklyactive'] = _weeklyActive;
    map['monthlyactive'] = _monthlyActive;
    if (_media != null) {
      map['media'] = _media?.map((v) => v.toJson()).toList();
    }
    if (_carattributesAttr != null) {
      map['carattributes_attr'] = _carattributesAttr?.toJson();
    }
    if (_rentalAdditional != null) {
      map['rental_additional'] =
          _rentalAdditional?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class CarattributesAttr {
  CarattributesAttr({
    List<Features>? features,
    List<Generals>? generals,
    List<Specifications>? specifications,
  }) {
    _features = features;
    _generals = generals;
    _specifications = specifications;
  }

  CarattributesAttr.fromJson(dynamic json) {
    if (json['features'] != null) {
      _features = [];
      json['features'].forEach((v) {
        _features?.add(Features.fromJson(v));
      });
    }
    if (json['generals'] != null) {
      _generals = [];
      json['generals'].forEach((v) {
        _generals?.add(Generals.fromJson(v));
      });
    }
    if (json['specifications'] != null) {
      _specifications = [];
      json['specifications'].forEach((v) {
        _specifications?.add(Specifications.fromJson(v));
      });
    }
  }

  List<Features>? _features;
  List<Generals>? _generals;
  List<Specifications>? _specifications;

  CarattributesAttr copyWith({
    List<Features>? features,
    List<Generals>? generals,
    List<Specifications>? specifications,
  }) =>
      CarattributesAttr(
        features: features ?? _features,
        generals: generals ?? _generals,
        specifications: specifications ?? _specifications,
      );

  List<Features>? get features => _features;

  List<Generals>? get generals => _generals;

  List<Specifications>? get specifications => _specifications;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_features != null) {
      map['features'] = _features?.map((v) => v.toJson()).toList();
    }
    if (_generals != null) {
      map['generals'] = _generals?.map((v) => v.toJson()).toList();
    }
    if (_specifications != null) {
      map['specifications'] = _specifications?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Specifications {
  Specifications({
    int? id,
    String? title,
    dynamic media,
  }) {
    _id = id;
    _title = title;
    _media = media;
  }

  Specifications.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _media = json['media'];
  }

  int? _id;
  String? _title;
  dynamic _media;

  Specifications copyWith({
    int? id,
    String? title,
    dynamic media,
  }) =>
      Specifications(
        id: id ?? _id,
        title: title ?? _title,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get title => _title;

  dynamic get media => _media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['media'] = _media;
    return map;
  }
}

class Generals {
  Generals({
    int? id,
    String? title,
    dynamic media,
  }) {
    _id = id;
    _title = title;
    _media = media;
  }

  Generals.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _media = json['media'];
  }

  int? _id;
  String? _title;
  dynamic _media;

  Generals copyWith({
    int? id,
    String? title,
    dynamic media,
  }) =>
      Generals(
        id: id ?? _id,
        title: title ?? _title,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get title => _title;

  dynamic get media => _media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['media'] = _media;
    return map;
  }
}

class Features {
  Features({
    int? id,
    String? title,
    DetailMedia? media,
  }) {
    _id = id;
    _title = title;
    _media = media;
  }

  Features.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _media = json['media'] != null ? DetailMedia.fromJson(json['media']) : null;
  }

  int? _id;
  String? _title;
  DetailMedia? _media;

  Features copyWith({
    int? id,
    String? title,
    DetailMedia? media,
  }) =>
      Features(
        id: id ?? _id,
        title: title ?? _title,
        media: media ?? _media,
      );

  int? get id => _id;

  String? get title => _title;

  DetailMedia? get media => _media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    if (_media != null) {
      map['media'] = _media?.toJson();
    }
    return map;
  }
}

class DetailMedia {
  DetailMedia({
    String? title,
    String? alt,
    String? featured,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _featured = featured;
    _path = path;
  }

  DetailMedia.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _featured = json['featured'];
    _path = json['path'];
  }

  String? _title;
  String? _alt;
  String? _featured;
  String? _path;

  DetailMedia copyWith({
    String? title,
    String? alt,
    String? featured,
    String? path,
  }) =>
      DetailMedia(
        title: title ?? _title,
        alt: alt ?? _alt,
        featured: featured ?? _featured,
        path: path ?? _path,
      );

  String? get title => _title;

  String? get alt => _alt;

  String? get featured => _featured;

  String? get path => _path;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['alt'] = _alt;
    map['featured'] = _featured;
    map['path'] = _path;
    return map;
  }
}
