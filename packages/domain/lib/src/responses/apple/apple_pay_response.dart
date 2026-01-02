import 'dart:convert';

import 'package:flutter/cupertino.dart';

import '../../requests/apple/apple_pay_ccavenue_request.dart';
class ApplePayResponse {
  ApplePayResponse({
      this.paymentMethod, 
      this.token, 
      this.transactionIdentifier,});

  ApplePayResponse.fromJson(dynamic json) {
    paymentMethod = json['paymentMethod'] != null ? PaymentMethod.fromJson(json['paymentMethod']) : null;
    final tokenRaw = json['token'];
    if (tokenRaw is String) {
      // Decode JSON string into Map
      token = Token.fromJson(jsonDecode(tokenRaw));
    } else if (tokenRaw is Map) {
      // Already a parsed map
      token = Token.fromJson(tokenRaw);
    }
    transactionIdentifier = json['transactionIdentifier'];
  }
  PaymentMethod? paymentMethod;
  Token? token;
  String? transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (paymentMethod != null) {
      map['paymentMethod'] = paymentMethod?.toJson();
    }
    if (token != null) {
      map['token'] = token?.toJson();
    }
    map['transactionIdentifier'] = transactionIdentifier;
    return map;
  }


  ApplePayCcavenueRequest toApplePayCCAvenueRequest() {
    return ApplePayCcavenueRequest(
      transactionIdentifier: transactionIdentifier,
      paymentMethod: paymentMethod != null
          ? PaymentMethodRequest(
        displayName: paymentMethod?.displayName?.toString(),
        network: paymentMethod?.network?.toString(),
        type: paymentMethod?.type?.toString(),
      )
          : null,
      paymentData: token != null
          ? PaymentDataRequest(
        version: token?.version,
        data: token?.data,
        signature: token?.signature,
        header: token?.header != null
            ? HeaderRequest(
          ephemeralPublicKey: token?.header?.ephemeralPublicKey ?? token?.header?.wrappedKey, // ApplePayResponse doesn’t have this
          publicKeyHash: token?.header?.publicKeyHash,
          transactionId: token?.header?.transactionId,
        )
            : null,
      )
          : null,
    );
  }


}

Token tokenFromJson(String str) => Token.fromJson(json.decode(str));
String tokenToJson(Token data) => json.encode(data.toJson());
class Token {
  Token({
      this.version, 
      this.data, 
      this.signature, 
      this.header,});

  Token.fromJson(dynamic json) {
    try {
      version = json['version']?.toString();
      data = json['data']?.toString();
      signature = json['signature']?.toString();
      header = json['header'] != null ? Header.fromJson(json['header']) : null;
    } catch (e, stack) {
      debugPrint('Error parsing Token: $e\nStack: $stack');
      debugPrint('Token JSON: ${jsonEncode(json)}');
    }
  }
  String? version;
  String? data;
  String? signature;
  Header? header;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['version'] = version;
    map['data'] = data;
    map['signature'] = signature;
    if (header != null) {
      map['header'] = header?.toJson();
    }
    return map;
  }

}

Header headerFromJson(String str) => Header.fromJson(json.decode(str));
String headerToJson(Header data) => json.encode(data.toJson());
class Header {
  Header({
      this.publicKeyHash, 
      this.transactionId, 
      this.wrappedKey,
  this.ephemeralPublicKey});

  Header.fromJson(dynamic json) {
    publicKeyHash = json['publicKeyHash'];
    transactionId = json['transactionId'];
    wrappedKey = json['wrappedKey'];
    ephemeralPublicKey = json['ephemeralPublicKey'];
  }
  String? publicKeyHash;
  String? transactionId;
  String? wrappedKey;
  String? ephemeralPublicKey;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['publicKeyHash'] = publicKeyHash;
    map['transactionId'] = transactionId;
    map['wrappedKey'] = wrappedKey;
    map['ephemeralPublicKey'] = ephemeralPublicKey;
    return map;
  }

}

PaymentMethod paymentMethodFromJson(String str) => PaymentMethod.fromJson(json.decode(str));
String paymentMethodToJson(PaymentMethod data) => json.encode(data.toJson());
class PaymentMethod {
  PaymentMethod({
      this.displayName, 
      this.type,
      this.network,});

  PaymentMethod.fromJson(dynamic json) {
    displayName = json['displayName'];
    type = json['type'];
    network = json['network'];
  }
  String? displayName;
  int? type;
  String? network;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['displayName'] = displayName;
    map['type'] = type;
    map['network'] = network;
    return map;
  }

}