import 'dart:convert';

AccountDelete accountDeleteFromJson(String str) =>
    AccountDelete.fromJson(json.decode(str));

String accountDeleteToJson(AccountDelete data) => json.encode(data.toJson());

class AccountDelete {
  AccountDelete({
    this.title,
    this.subtitle,
    this.description,
    this.note,
    this.options,
  });

  AccountDelete.fromJson(dynamic json) {
    title = json['title'];
    subtitle = json['subtitle'];
    note = json['note'];
    description = json['description'];
    options = json['options'] != null ? json['options'].cast<String>() : [];
  }

  String? title;
  String? subtitle;
  String? description;
  String? note;
  List<String>? options;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['subtitle'] = subtitle;
    map['note'] = note;
    map['description'] = description;
    map['options'] = options;
    return map;
  }
}
