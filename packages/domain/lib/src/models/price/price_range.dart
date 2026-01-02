import '../../enums/enums.dart';
import '../../utils/extensions.dart';

class PriceRange {
  PriceRange({
    Daily? daily,
    Weekly? weekly,
    Monthly? monthly,
  }) {
    _daily = daily;
    _weekly = weekly;
    _monthly = monthly;
  }

  PriceRange.fromJson(dynamic json) {
    _daily = json['daily'] != null ? Daily.fromJson(json['daily']) : null;
    _weekly = json['weekly'] != null ? Weekly.fromJson(json['weekly']) : null;
    _monthly =
        json['monthly'] != null ? Monthly.fromJson(json['monthly']) : null;
  }

  MapEntry<double, double> toMinMaxFromMode(PriceMode mode) {
    switch (mode) {
      case PriceMode.DAILY:
        return MapEntry(
            daily?.min?.toSafeDouble() ?? 0, daily?.max?.toSafeDouble() ?? 0);
      case PriceMode.WEEKLY:
        return MapEntry(
            weekly?.min?.toSafeDouble() ?? 0, weekly?.max?.toSafeDouble() ?? 0);
      case PriceMode.MONTHLY:
        return MapEntry(
            monthly?.min?.toSafeDouble() ?? 0, monthly?.max?.toSafeDouble() ?? 0);
    }
  }

  Daily? _daily;
  Weekly? _weekly;
  Monthly? _monthly;

  PriceRange copyWith({
    Daily? daily,
    Weekly? weekly,
    Monthly? monthly,
  }) =>
      PriceRange(
        daily: daily ?? _daily,
        weekly: weekly ?? _weekly,
        monthly: monthly ?? _monthly,
      );

  Daily? get daily => _daily;

  Weekly? get weekly => _weekly;

  Monthly? get monthly => _monthly;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_daily != null) {
      map['daily'] = _daily?.toJson();
    }
    if (_weekly != null) {
      map['weekly'] = _weekly?.toJson();
    }
    if (_monthly != null) {
      map['monthly'] = _monthly?.toJson();
    }
    return map;
  }
}

class Monthly {
  Monthly({
    String? min,
    String? max,
  }) {
    _min = min;
    _max = max;
  }

  Monthly.fromJson(dynamic json) {
    _min = json['min'];
    _max = json['max'];
  }

  String? _min;
  String? _max;

  Monthly copyWith({
    String? min,
    String? max,
  }) =>
      Monthly(
        min: min ?? _min,
        max: max ?? _max,
      );

  String? get min => _min;

  String? get max => _max;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['min'] = _min;
    map['max'] = _max;
    return map;
  }
}

class Weekly {
  Weekly({
    String? min,
    String? max,
  }) {
    _min = min;
    _max = max;
  }

  Weekly.fromJson(dynamic json) {
    _min = json['min'];
    _max = json['max'];
  }

  String? _min;
  String? _max;

  Weekly copyWith({
    String? min,
    String? max,
  }) =>
      Weekly(
        min: min ?? _min,
        max: max ?? _max,
      );

  String? get min => _min;

  String? get max => _max;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['min'] = _min;
    map['max'] = _max;
    return map;
  }
}

class Daily {
  Daily({
    String? min,
    String? max,
  }) {
    _min = min;
    _max = max;
  }

  Daily.fromJson(dynamic json) {
    _min = json['min'];
    _max = json['max'];
  }

  String? _min;
  String? _max;

  Daily copyWith({
    String? min,
    String? max,
  }) =>
      Daily(
        min: min ?? _min,
        max: max ?? _max,
      );

  String? get min => _min;

  String? get max => _max;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['min'] = _min;
    map['max'] = _max;
    return map;
  }
}
