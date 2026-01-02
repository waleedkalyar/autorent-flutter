
class Area {
  int id;
  String title;
  String city;
  String address;
  String mapframe;
  String phone;
  String fax;
  String email;
  String type;

  Area({
    required this.id,
    required this.title,
    required this.city,
    required this.address,
    required this.mapframe,
    required this.phone,
    required this.fax,
    required this.email,
    required this.type,
  });

  // From JSON to Area object
  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(
      id: json['id'],
      title: json['title'],
      city: json['city'],
      address: json['address'] ?? '',
      mapframe: json['mapframe'] ?? '',
      phone: json['phone'] ?? '',
      fax: json['fax'] ?? '',
      email: json['email'] ?? '',
      type: json['type'] ?? '',
    );
  }

  // Convert Area object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'city': city,
      'address': address,
      'mapframe': mapframe,
      'phone': phone,
      'fax': fax,
      'email': email,
      'type': type,
    };
  }
}

class City {
  String name;
  List<Area> areas;

  City({
    required this.name,
    required this.areas,
  });

  // From JSON to City object
  factory City.fromJson(Map<String, dynamic> json) {
    var areaList = (json['areas'] as List)
        .map((area) => Area.fromJson(area))
        .toList();

    return City(
      name: json['name'],
      areas: areaList,
    );
  }

  // Convert City object to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'areas': areas.map((area) => area.toJson()).toList(),
    };
  }
}