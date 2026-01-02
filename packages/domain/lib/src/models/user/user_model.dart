class UserModel {
  UserModel({
    int? id,
    String? firstName,
    String? lastName,
    String? phone,
    String? email,
    String? emailVerifiedAt,
    String? country,
    String? city,
    String? address,
    String? state,
    String? postalCode,
    String? visaStatus,
    String? emiratesId,
    String? residentPlace,
    String? residentExpiry,
    String? licenseNumber,
    String? licenseExpiry,
    String? licensePlace,
    String? passportNumber,
    String? passportExpiry,
    String? passportPlace,
    int? validLicense,
    int? validVisa,
    int? validCc,
    int? validAge,
    int? newsletter,
    int? terms,
    License? licenseFront,
    License? licenseBack,
    License? residentFront,
    License? residentBack,
    Passport? passport,
    String? statusId,
  }) {
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _phone = phone;
    _email = email;
    _emailVerifiedAt = emailVerifiedAt;
    _country = country;
    _city = city;
    _address = address;
    _state = state;
    _postalCode = postalCode;
    _visaStatus = visaStatus;
    _emiratesId = emiratesId;
    _residentPlace = residentPlace;
    _residentExpiry = residentExpiry;
    _licenseNumber = licenseNumber;
    _licenseExpiry = licenseExpiry;
    _licensePlace = licensePlace;
    _passportNumber = passportNumber;
    _passportExpiry = passportExpiry;
    _passportPlace = passportPlace;
    _validLicense = validLicense;
    _validVisa = validVisa;
    _validCc = validCc;
    _validAge = validAge;
    _newsletter = newsletter;
    _terms = terms;
    _licenseFront = licenseFront;
    _licenseBack = licenseBack;
    _residentFront = residentFront;
    _residentBack = residentBack;
    _passport = passport;
    _statusId = statusId;
  }

  UserModel.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['first_name'];
    _lastName = json['last_name'];
    _phone = json['phone'];
    _email = json['email'];
    _emailVerifiedAt = json['email_verified_at'];
    _country = json['country'];
    _city = json['city'];
    _address = json['address'];
    _state = json['state'];
    _postalCode = json['postal_code'];
    _visaStatus = json['visa_status'];
    _emiratesId = json['emirates_id'];
    _residentPlace = json['resident_place'];
    _residentExpiry = json['resident_expiry'];
    _licenseNumber = json['license_number'];
    _licenseExpiry = json['license_expiry'];
    _licensePlace = json['license_place'];
    _passportNumber = json['passport_number'];
    _passportExpiry = json['passport_expiry'];
    _passportPlace = json['passport_place'];
    _validLicense = json['valid_license'];
    _validVisa = json['valid_visa'];
    _validCc = json['valid_cc'];
    _validAge = json['valid_age'];
    _newsletter = json['newsletter'];
    _terms = json['terms'];
    _licenseFront =
        json['license_front'] != null ? License.fromJson(json['license_front']) : null;
    if(_licenseFront == null){
      _licenseFront =  json['license'] != null ? License.fromJson(json['license']) : null;
    }
    _licenseBack =
    json['license_back'] != null ? License.fromJson(json['license_back']) : null;
    _residentFront =
    json['resident_front'] != null ? License.fromJson(json['resident_front']) : null;
    _residentBack =
    json['resident_back'] != null ? License.fromJson(json['resident_back']) : null;
    _passport =
        json['passport'] != null ? Passport.fromJson(json['passport']) : null;
    _statusId = json['status_id'];
  }

  int? _id;
  String? _firstName;
  String? _lastName;
  String? _phone;
  String? _email;
  String? _emailVerifiedAt;
  String? _country;
  String? _city;
  String? _address;
  String? _state;
  String? _postalCode;
  String? _visaStatus;
  String? _emiratesId;
  String? _residentPlace;
  String? _residentExpiry;
  String? _licenseNumber;
  String? _licenseExpiry;
  String? _licensePlace;
  String? _passportNumber;
  String? _passportExpiry;
  String? _passportPlace;
  int? _validLicense;
  int? _validVisa;
  int? _validCc;
  int? _validAge;
  int? _newsletter;
  int? _terms;
  License? _licenseFront;
  License? _licenseBack;
  License? _residentFront;
  License? _residentBack;
  Passport? _passport;
  String? _statusId;

  UserModel copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? phone,
    String? email,
    String? emailVerifiedAt,
    String? country,
    String? city,
    String? address,
    String? state,
    String? postalCode,
    String? visaStatus,
    String? emiratesId,
    String? licenseNumber,
    String? licenseExpiry,
    String? licensePlace,
    String? passportNumber,
    String? passportExpiry,
    String? passportPlace,
    int? validLicense,
    int? validVisa,
    int? validCc,
    int? validAge,
    int? newsletter,
    int? terms,
    Passport? passport,
    String? statusId,
  }) =>
      UserModel(
        id: id ?? _id,
        firstName: firstName ?? _firstName,
        lastName: lastName ?? _lastName,
        phone: phone ?? _phone,
        email: email ?? _email,
        emailVerifiedAt: emailVerifiedAt ?? _emailVerifiedAt,
        country: country ?? _country,
        city: city ?? _city,
        address: address ?? _address,
        state: state ?? _state,
        postalCode: postalCode ?? _postalCode,
        visaStatus: visaStatus ?? _visaStatus,
        emiratesId: emiratesId ?? _emiratesId,
        licenseNumber: licenseNumber ?? _licenseNumber,
        licenseExpiry: licenseExpiry ?? _licenseExpiry,
        licensePlace: licensePlace ?? _licensePlace,
        passportNumber: passportNumber ?? _passportNumber,
        passportExpiry: passportExpiry ?? _passportExpiry,
        passportPlace: passportPlace ?? _passportPlace,
        validLicense: validLicense ?? _validLicense,
        validVisa: validVisa ?? _validVisa,
        validCc: validCc ?? _validCc,
        validAge: validAge ?? _validAge,
        newsletter: newsletter ?? _newsletter,
        terms: terms ?? _terms,
        passport: passport ?? _passport,
        statusId: statusId ?? _statusId,
      );

  int? get id => _id;

  String? get firstName => _firstName;

  String? get lastName => _lastName;

  String? get phone => _phone;

  String? get email => _email;

  String? get emailVerifiedAt => _emailVerifiedAt;

  String? get country => _country;

  String? get city => _city;

  String? get address => _address;

  String? get state => _state;

  String? get postalCode => _postalCode;

  String? get visaStatus => _visaStatus;

  String? get emiratesId => _emiratesId;

  String? get residentPlace => _residentPlace;

  String? get residentExpiry => _residentExpiry;

  String? get licenseNumber => _licenseNumber;

  String? get licenseExpiry => _licenseExpiry;

  String? get licensePlace => _licensePlace;

  String? get passportNumber => _passportNumber;

  String? get passportExpiry => _passportExpiry;

  String? get passportPlace => _passportPlace;

  int? get validLicense => _validLicense;

  int? get validVisa => _validVisa;

  int? get validCc => _validCc;

  int? get validAge => _validAge;

  int? get newsletter => _newsletter;

  int? get terms => _terms;

  License? get licenseFront => _licenseFront;
  License? get licenseBack => _licenseBack;

  License? get residentFront => _residentFront;
  License? get residentBack => _residentBack;

  Passport? get passport => _passport;

  String? get statusId => _statusId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['first_name'] = _firstName;
    map['last_name'] = _lastName;
    map['phone'] = _phone;
    map['email'] = _email;
    map['email_verified_at'] = _emailVerifiedAt;
    map['country'] = _country;
    map['city'] = _city;
    map['address'] = _address;
    map['state'] = _state;
    map['postal_code'] = _postalCode;
    map['visa_status'] = _visaStatus;
    map['emirates_id'] = _emiratesId;
    map['resident_place'] = _residentPlace;
    map['resident_expiry'] = _residentExpiry;
    map['license_number'] = _licenseNumber;
    map['license_expiry'] = _licenseExpiry;
    map['license_place'] = _licensePlace;
    map['passport_number'] = _passportNumber;
    map['passport_expiry'] = _passportExpiry;
    map['passport_place'] = _passportPlace;
    map['valid_license'] = _validLicense;
    map['valid_visa'] = _validVisa;
    map['valid_cc'] = _validCc;
    map['valid_age'] = _validAge;
    map['newsletter'] = _newsletter;
    map['terms'] = _terms;
    if (_licenseFront != null) {
      map['license_front'] = _licenseFront?.toJson();
    }
    if (_licenseBack != null) {
      map['license_back'] = _licenseBack?.toJson();
    }

    if (_residentFront != null) {
      map['resident_front'] = _residentFront?.toJson();
    }

    if (_residentBack != null) {
      map['resident_back'] = _residentBack?.toJson();
    }

    if (_passport != null) {
      map['passport'] = _passport?.toJson();
    }
    map['status_id'] = _statusId;
    return map;
  }



  double getProfileProgress() {
    int totalFields = 0;
    int completedFields = 0;

    void checkField(dynamic field) {
      totalFields++;
      if (field != null) {
        if (field is String && field.trim().isNotEmpty) {
          completedFields++;
        } else if (field is! String) {
          completedFields++;
        }
      }
    }

    // Always included fields (excluding int and emailVerifiedAt)
    checkField(_firstName);
    checkField(_lastName);
    checkField(_phone);
    checkField(_email);
    checkField(_country);
    checkField(_city);
    checkField(_address);
    checkField(_state);
    checkField(_postalCode);
    checkField(_licenseNumber);
    checkField(_licenseExpiry);
    checkField(_licensePlace);
    checkField(_passportNumber);
    checkField(_passportExpiry);
    checkField(_passportPlace);
    checkField(_licenseFront?.path);
    checkField(_licenseBack?.path);
    checkField(_passport?.path);

    // Conditionally include residency fields if emiratesId is filled
    if (_visaStatus != null && _visaStatus != "visit") {
      checkField(_emiratesId);
      checkField(_residentPlace);
      checkField(_residentExpiry);
      checkField(_residentFront?.path);
      checkField(_residentBack?.path);
    }

    if (totalFields == 0) return 0.0;

    return completedFields / totalFields;
  }





}

class Passport {
  Passport({
    String? title,
    String? alt,
    String? type,
    String? size,
    String? path,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
    _type = type;
    _size = size;
  }

  Passport.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
    _type = json['type'];
    _size = json['size'];
  }

  String? _title;
  String? _alt;
  String? _path;
  String? _type;
  String? _size;

  Passport copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      Passport(
        title: title ?? _title,
        alt: alt ?? _alt,
        path: path ?? _path,
      );

  String? get title => _title;

  String? get alt => _alt;

  String? get path => _path;

  String? get type => _type;

  String? get size => _size;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['alt'] = _alt;
    map['path'] = _path;
    map['type'] = _type;
    map['size'] = _size;
    return map;
  }
}

class License {
  License({
    String? title,
    String? alt,
    String? path,
    String? type,
    String? size,
  }) {
    _title = title;
    _alt = alt;
    _path = path;
    _type = type;
    _size = size;
  }

  License.fromJson(dynamic json) {
    _title = json['title'];
    _alt = json['alt'];
    _path = json['path'];
    _type = json['type'];
    _size = json['size'];
  }

  String? _title;
  String? _alt;
  String? _path;
  String? _type;
  String? _size;

  License copyWith({
    String? title,
    String? alt,
    String? path,
  }) =>
      License(
        title: title ?? _title,
        alt: alt ?? _alt,
        path: path ?? _path,
      );

  String? get title => _title;

  String? get alt => _alt;

  String? get path => _path;

  String? get type => _type;

  String? get size => _size;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['alt'] = _alt;
    map['path'] = _path;
    map['type'] = _type;
    map['size'] = _size;
    return map;
  }
}
