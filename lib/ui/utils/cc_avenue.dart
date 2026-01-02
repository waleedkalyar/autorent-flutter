import 'dart:async';
import 'dart:convert';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/vm/profile_detail_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:crypto/crypto.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

extension CCAvenuePaymentsExt on BuildContext {
  Future<String?> showHtmlWebViewDialog(
      BuildContext context, String htmlContent, String successUrl) async {
    final completer = Completer<String?>();
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(onPageFinished: (String url) {
        debugPrint("cca page finished -> $url");
        if(url == successUrl){
           completer.complete("success"); // or extract something from URL
          Navigator.of(context).pop();
        }
      }, onHttpError: (error) {
        debugPrint("cca http error -> ${error.response.toString()}");
        // completer.complete("error");
        // Navigator.of(context).pop();
      }, onWebResourceError: (error) {
        debugPrint("cca web resource error -> $error");
        // completer.complete("error");
        // Navigator.of(context).pop();
      }, onUrlChange: (change) {
        debugPrint("cca url change -> ${change.url}");
      }))
      ..loadHtmlString(htmlContent); // Use raw HTML directly

    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "CCAvenue Apple Payment",
      pageBuilder: (_, __, ___) {
        return SafeArea(
          child: Scaffold(
            backgroundColor: appGrayBackground,
            body: Stack(
              children: [
                WebViewWidget(controller: controller),
                // Positioned(
                //   bottom: 25,
                //   left: 12,
                //   right: 12,
                //   child: AppFilledButton(
                //       onPressed: () {
                //         Navigator.pop(context);
                //       },
                //       child: Text(AppLocalizations.of(context)?.ok ?? "Ok",
                //           style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appWhite))),
                // ),
              ],
            ),
          ),
        );
      },
    );

    return completer.future;
  }

  Future<CCAvenueResult?> payWithCCAvenue(
      {required String orderId,
      required String extensionId,
      required String customerId,
      required String redirectUrl,
      required String cancelUrl,
      required String currencyCode,
      required String rentalCarId,
      required int paymentId,
      int isFromExtension = 0,
      ApplePayCcavenueRequest? applePayResult,
      required double amount}) async {
    PreferenceManager manager = PreferenceManager.getInstance();
    if (manager.getCurrentUser().id == null) {
      await read<ProfileDetailViewModel>().fetchUserDetails();
    }

    UserModel user = manager.getCurrentUser();

    if (applePayResult != null && applePayResult.paymentData != null) {
      debugPrint("apple pay detected! processing....");
      //todo: handle apple pay result here
      Map<String, dynamic> applePayRequest = {
        "merchant_id": "${dotenv.env["ccAvenueMerchantId"]}",
        "order_id": orderId,
        "currency": currencyCode,
        "amount": amount.toStringAsFixed(2),
        "redirect_url": redirectUrl,
        "payment_option": "OPTAPLPY",
        "applePayMerchantId": "merchant.autorent-merchant",
        "card_type": "APLPY",
        "card_name": "Apple pay",
        "applePaySeamlessFlag": "Y",
        "applePayEncDATA": jsonEncode(applePayResult.toJson()),
        "billing_name": "${user.firstName} ${user.lastName}",
        "billing_address": "${user.address}",
        "billing_city": "${user.city}",
        "billing_state": "${user.state}",
        "billing_zip": "",
        "billing_country": "${manager.getCurrentCountry().name}",
        "billing_tel": "${user.phone}",
        "billing_email": "${user.email}",
        "delivery_name": "",
        "delivery_address": "",
        "delivery_city": "",
        "delivery_state": "",
        "delivery_zip": "",
        "delivery_country": "",
        "delivery_tel": "",
        "response_type":"JSON",
        "merchant_param1": "${manager.getCurrentCountry().id}",
        "merchant_param2": customerId,
        "merchant_param3": extensionId,
        "merchant_param4": "$paymentId",
        "merchant_param5": "$isFromExtension",
      };

      String urlEncodedRequest = applePayRequest.entries
          .map((e) =>
              '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeQueryComponent(e.value?.toString() ?? '')}')
          .join('&');

     // debugPrint("apple pay request -> $urlEncodedRequest");
      showProgressDialog(dialog: const WaitingDialog(status: "Submitting payment"));
      var applePayResponse = await FlutterInjections.get<GeneralRepo>()
          .submitApplePayTransaction(
              urlEncodedRequest, "${dotenv.env["ccAvenueAccessCode"]}");

      Navigator.of(this).pop();

      if (applePayResponse.isSuccess) {
        // debugPrint(
        //     "apple pay success -> ${(applePayResponse as NetworkSuccess).data}");
        String htmlData = (applePayResponse as NetworkSuccess).data.toString();
        var dialogResult = await showHtmlWebViewDialog(this, htmlData,redirectUrl);
        //debugPrint("Apple Pay ccAvenue Dialog Result: $dialogResult");
        if (dialogResult != null && dialogResult == "success") {
          return Future.value(CCAvenueResult(
            orderId: orderId,
            orderStatus: "success",
            orderDatetime: DateTime.now(),
            currency: "AED",
            amount: amount.toStringAsFixed(2),
            trackingId: 0,
          ));
        }
      } else if (applePayResponse.isError) {
        // debugPrint(
        //     "apple pay error -> ${(applePayResponse as NetworkError).message}");
      }

      return Future.value(null);
    } else {
      var trackingResponse = await FlutterInjections.get<GeneralRepo>()
          .getCCAvenueTrackingId(
              "${dotenv.env["ccAvenueAccessCode"]}",
              "${dotenv.env["ccAvenueMerchantId"]}",
              orderId,
              "",
              currencyCode,
              amount);

      CcAvenueTrackModel? trackingModel;

      if (trackingResponse.isSuccess) {
        trackingModel =
            (trackingResponse as NetworkSuccess).data as CcAvenueTrackModel;
      } else if (trackingResponse.isError) {
        debugPrint(
            "error tracking Id -> ${(trackingResponse as NetworkError).message}");
        if (mounted) {
          showSnack(message: (trackingResponse as NetworkError).message);
        }

        return Future.error((trackingResponse as NetworkError).message);
      }

      String hashReq =
          "${trackingModel?.trackingId}$currencyCode${amount.toStringAsFixed(2)}${dotenv.env["ccAvenueWorkingKey"]}";
      //debugPrint(hashReq);

      String requestHash = _generateSHA512(hashReq);
      //debugPrint("hash -> $requestHash");

      final Map<String, String> data = {};
      data["mId"] = "${dotenv.env["ccAvenueMerchantId"]}";
      data['accessCode'] = "${dotenv.env["ccAvenueAccessCode"]}";
      data['currency'] = currencyCode;
      data['amount'] = amount.toStringAsFixed(2);
      data['redirect_url'] = redirectUrl;
      data['cancel_url'] = cancelUrl;
      data['order_id'] = orderId;
      data['customer_id'] = customerId;
      data['tracking_id'] = "${trackingModel?.trackingId}";
      data['request_hash'] = requestHash;
      data['promo'] = "";
      data['billing_name'] = "${user.firstName} ${user.lastName}";
      data['billing_address'] = "${user.address}";
      data['billing_country'] = "${manager.getCurrentCountry().name}";
      data['billing_state'] = "${user.state}";
      data['billing_city'] = "${user.city}";
      data['billing_telephone'] = "${user.phone}";
      data['billing_email'] = "${user.email}";
      data['shipping_name'] = "${user.firstName} ${user.lastName}";
      data['shipping_address'] = "${user.address}";
      data['shipping_country'] = "${user.country}";
      data['shipping_state'] = "${user.state}";
      data['shipping_city'] = "${user.city}";
      data['shipping_telephone'] = "${user.phone}";
      data['merchantParam1'] = "${manager.getCurrentCountry().id}";
      data['merchantParam2'] = customerId;
      data['merchantParam3'] = extensionId;
      data['merchantParam4'] = "$paymentId";
      data['merchantParam5'] = "$isFromExtension";
      data['siType'] = "";
      data['siRef'] = "";
      data['siSetupAmount'] = "";
      data['siAmount'] = "";
      data['siStartDate'] = "";
      data['siFreqType'] = "";
      data['siFreq'] = "";
      data['siBillCycle'] = "";
      data['display_address'] = "N";

      // if (applePayResult != null) {
      //   data['payment_option'] = "OPTAPLPY";
      //   data['applePayMerchantId'] = "merchant.autorent-merchant";
      //   data['card_type'] = "APLPY";
      //   data['card_name'] = "Apple pay";
      //   data['applePaySeamlessFlag'] = "Y";
      //   data['applePayEncDATA'] = applePayResult;
      // }

      debugPrint(data.toString());

      final response = await _pay(data);
      // debugPrint("CCAVENUE RESPONSE: -->  $response");

      CcAvenueResponse ccAvenueResponse = ccAvenueResponseFromJson(response);
      if (ccAvenueResponse.status == "success") {
        return Future.value(ccAvenueResponse.data);
      } else {
        return Future.error(ccAvenueResponse.message);
      }
    }

    //authentication success
    /*
    * {"status":"success","message":"success","data":{"order_status":"Successful","amount":"100.00","order_datetime":"2025-04-03 15:38:03.767","currency":"AED","order_id":"13","tracking_id":114065142147}}
    * */
    // not authorized
    /*
    * {"status":"success","message":"success","data":{"order_status":"Unsuccessful","amount":"100.00","order_datetime":"2025-04-03 15:41:06.617","currency":"AED","order_id":"13","tracking_id":114065142260}}
    * */

    //handle response as per requirement
  }

  String _generateSHA512(String input) {
    // Convert input string to bytes
    List<int> bytes = utf8.encode(input);

    // Generate the SHA-512 hash
    var digest = sha512.convert(bytes);

    // Return the hash as a hexadecimal string
    return digest.toString();
  }

  Future<String> _pay(Map<String, String> data) async {
    const MethodChannel channel = MethodChannel('plugin_ccavenue');
    return await channel.invokeMethod('payCCAvenue', data);
  }
}

CcAvenueResponse ccAvenueResponseFromJson(String str) =>
    CcAvenueResponse.fromJson(json.decode(str));

String ccAvenueResponseToJson(CcAvenueResponse data) =>
    json.encode(data.toJson());

class CcAvenueResponse {
  CcAvenueResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  CCAvenueResult data;
  String message;
  String status;

  factory CcAvenueResponse.fromJson(Map<dynamic, dynamic> json) =>
      CcAvenueResponse(
        data: CCAvenueResult.fromJson(json["data"]),
        message: json["message"],
        status: json["status"],
      );

  Map<dynamic, dynamic> toJson() => {
        "data": data.toJson(),
        "message": message,
        "status": status,
      };
}

class CCAvenueResult {
  CCAvenueResult({
    required this.orderStatus,
    required this.amount,
    required this.orderDatetime,
    required this.currency,
    required this.orderId,
    required this.trackingId,
  });

  String orderStatus;
  String amount;
  DateTime orderDatetime;
  String currency;
  String orderId;
  int trackingId;

  factory CCAvenueResult.fromJson(Map<dynamic, dynamic> json) => CCAvenueResult(
        orderStatus: json["order_status"],
        amount: json["amount"],
        orderDatetime: DateTime.parse(json["order_datetime"]),
        currency: json["currency"],
        orderId: json["order_id"],
        trackingId: json["tracking_id"],
      );

  Map<dynamic, dynamic> toJson() => {
        "order_status": orderStatus,
        "amount": amount,
        "order_datetime": orderDatetime.toIso8601String(),
        "currency": currency,
        "order_id": orderId,
        "tracking_id": trackingId,
      };
}
