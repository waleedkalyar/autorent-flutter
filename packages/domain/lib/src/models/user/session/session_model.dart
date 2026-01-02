import 'package:json_annotation/json_annotation.dart';

part 'session_model.g.dart';

@JsonSerializable()
class SessionModel {
  String plainTextToken;
  DateTime expiresAt;
  bool isVerified;
  bool isDocumentsVerified;
  final int customerId;
  String name;
  String email;
  String phone;

  SessionModel(
      {required this.plainTextToken,
      required this.expiresAt,
      this.isVerified = false,
      this.isDocumentsVerified = false,
      required this.customerId,
      required this.name,
      required this.email,
      required this.phone});

  bool isValidSession() =>
      expiresAt.millisecondsSinceEpoch >
          DateTime.now().millisecondsSinceEpoch &&
      plainTextToken.isNotEmpty;

  void setVerified(bool verified) {
    isVerified = verified;
  }

  factory SessionModel.fromJson(Map<String, dynamic> json) =>
      _$SessionModelFromJson(json);

  static var empty = SessionModel(
      customerId: 0,
      plainTextToken: "",
      expiresAt: DateTime.now(),
      isVerified: false,
      name: "",
      email: "",
      phone: "");

  Map<String, dynamic> toJson() => _$SessionModelToJson(this);

  SessionModel copyWith(
      {String? plainTextToken,
      String? expiresAt,
      String? name,
      String? phone}) {
    this.plainTextToken = plainTextToken ?? this.plainTextToken;
    this.expiresAt =
        expiresAt != null ? DateTime.parse(expiresAt) : this.expiresAt;
    this.name = name ?? this.name;
    this.phone = phone ?? this.phone;
    return this;
  }
}
