

import 'dart:convert';


import '../../models/cc_avenue/c_c_avenue_track_model.dart';

CcAvenueTrackResponse ccAvenueTrackResponseFromJson(String str) => CcAvenueTrackResponse.fromJson(json.decode(str));

String ccAvenueTrackResponseToJson(CcAvenueTrackResponse data) => json.encode(data.toJson());

class CcAvenueTrackResponse {
    CcAvenueTrackResponse({
        required this.data,
        required this.message,
        required this.status,
    });

    Data data;
    String message;
    String status;

    factory CcAvenueTrackResponse.fromJson(Map<dynamic, dynamic> json) => CcAvenueTrackResponse(
        data: Data.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
    );

    Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "message": message,
        "status": status,
    };
}

class Data {
    Data({
        required this.encResp,
    });

    String encResp;

    CcAvenueTrackModel toTrackModel(String privateKey, Function decryptionFunction){
        return CcAvenueTrackModel.fromJson(decryptionFunction(encResp, privateKey));
    }

    CcAvenueTrackModel toTrackModelFromDecryptedString(String decryptedResponse){
        return CcAvenueTrackModel.fromJson(jsonDecode(decryptedResponse));
    }




    factory Data.fromJson(Map<dynamic, dynamic> json) => Data(
        encResp: json["encResp"],
    );

    Map<dynamic, dynamic> toJson() => {
        "encResp": encResp,
    };
}
