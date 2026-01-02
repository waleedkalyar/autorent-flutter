import 'dart:convert';
class ApplePayCcavenueRequest {
  ApplePayCcavenueRequest({
      this.paymentData, 
      this.paymentMethod, 
      this.transactionIdentifier,});

  ApplePayCcavenueRequest.fromJson(dynamic json) {
    paymentData = json['paymentData'] != null ? PaymentDataRequest.fromJson(json['paymentData']) : null;
    paymentMethod = json['paymentMethod'] != null ? PaymentMethodRequest.fromJson(json['paymentMethod']) : null;
    transactionIdentifier = json['transactionIdentifier'];
  }
  PaymentDataRequest? paymentData;
  PaymentMethodRequest? paymentMethod;
  String? transactionIdentifier;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (paymentData != null) {
      map['paymentData'] = paymentData?.toJson();
    }
    if (paymentMethod != null) {
      map['paymentMethod'] = paymentMethod?.toJson();
    }
    map['transactionIdentifier'] = transactionIdentifier;
    return map;
  }


  String toUrlEncoded() {
    final Map<String, String> map = {};

    // Flatten and add root-level fields
    if (transactionIdentifier != null) {
      map['transactionIdentifier'] = transactionIdentifier!;
    }

    if (paymentMethod != null) {
      if (paymentMethod?.displayName != null) {
        map['paymentMethod[displayName]'] = paymentMethod!.displayName!;
      }
      if (paymentMethod?.network != null) {
        map['paymentMethod[network]'] = paymentMethod!.network!;
      }
      if (paymentMethod?.type != null) {
        map['paymentMethod[type]'] = paymentMethod!.type!;
      }
    }

    if (paymentData != null) {
      if (paymentData?.version != null) {
        map['paymentData[version]'] = paymentData!.version!;
      }
      if (paymentData?.data != null) {
        map['paymentData[data]'] = paymentData!.data!;
      }
      if (paymentData?.signature != null) {
        map['paymentData[signature]'] = paymentData!.signature!;
      }

      if (paymentData?.header != null) {
        if (paymentData!.header?.ephemeralPublicKey != null) {
          map['paymentData[header][ephemeralPublicKey]'] = paymentData!.header!.ephemeralPublicKey!;
        }
        if (paymentData!.header?.publicKeyHash != null) {
          map['paymentData[header][publicKeyHash]'] = paymentData!.header!.publicKeyHash!;
        }
        if (paymentData!.header?.transactionId != null) {
          map['paymentData[header][transactionId]'] = paymentData!.header!.transactionId!;
        }
      }
    }

    // Convert to URL-encoded string
    return map.entries
        .map((e) => '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value)}')
        .join('&');
  }

  String toUrlEncodedJsonAsDataParam() {
    // Convert the object to JSON
    final jsonString = jsonEncode(this.toJson());

    // URL encode the entire JSON string
    final encoded = Uri.encodeQueryComponent(jsonString);

    // Return in format: data=<encoded>
    return '$encoded';
  }



}

class PaymentMethodRequest {
  PaymentMethodRequest({
      this.displayName, 
      this.network, 
      this.type,});

  PaymentMethodRequest.fromJson(dynamic json) {
    displayName = json['displayName'];
    network = json['network'];
    type = json['type'];
  }
  String? displayName;
  String? network;
  String? type;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['displayName'] = displayName;
    map['network'] = network;
    map['type'] = type;
    return map;
  }

}

class PaymentDataRequest {
  PaymentDataRequest({
      this.version, 
      this.data, 
      this.signature, 
      this.header,});

  PaymentDataRequest.fromJson(dynamic json) {
    version = json['version'];
    data = json['data'];
    signature = json['signature'];
    header = json['header'] != null ? HeaderRequest.fromJson(json['header']) : null;
  }
  String? version;
  String? data;
  String? signature;
  HeaderRequest? header;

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

class HeaderRequest {
  HeaderRequest({
      this.ephemeralPublicKey, 
      this.publicKeyHash, 
      this.transactionId,});

  HeaderRequest.fromJson(dynamic json) {
    ephemeralPublicKey = json['ephemeralPublicKey'];
    publicKeyHash = json['publicKeyHash'];
    transactionId = json['transactionId'];
  }
  String? ephemeralPublicKey;
  String? publicKeyHash;
  String? transactionId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ephemeralPublicKey'] = ephemeralPublicKey;
    map['publicKeyHash'] = publicKeyHash;
    map['transactionId'] = transactionId;
    return map;
  }

}