import 'dart:io';

import 'package:autorent/ui/screens/others/payment/payment_web_view_screen.dart';
import 'package:autorent/ui/utils/cc_avenue.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/file_extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class MyBookingsViewModel extends ChangeNotifier {
  final BookingRepo _bookingRepo;

  MyBookingsViewModel({required BookingRepo bookingRepo})
      : _bookingRepo = bookingRepo;

  OrderDetailModel? orderDetailModel;
  bool detailLoading = false;

  List<OrderModel>? _orders;

  List<OrderModel>? get orders => _orders;



  Future<List<OrderModel>> fetchOrdersList() async {
    var data = await _bookingRepo.fetchOrdersList();
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      debugPrint("network success");
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<OrderModel> orders = [];
      for (var entry in list) {
        try {
          orders.add(OrderModel.fromJson(entry));
        } catch (e) {
          debugPrint(e.toString());
        }
      }
      // debugPrint("cars list size is -> ${cars.length}");
      _orders = orders;
      notifyListeners();
      return Future.value(orders);
    } else {
      return [];
    }
  }

  Future<OrderDetailModel> getOrdersDetail(
      int orderId, bool forceRefresh) async {
    // if (orderDetailModel != null &&
    //     orderDetailModel?.order?.orderId == orderId &&
    //     forceRefresh == false) {
    //   return Future.value(orderDetailModel!);
    // }
    if (orderDetailModel == null) {
      detailLoading = true;
    }
    var data = await _bookingRepo.fetchOrderDetails(orderId);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      detailLoading = false;
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      debugPrint("network success");
      var json = ((data as NetworkSuccess).data) as Map<String, dynamic>;
      OrderDetailModel model = OrderDetailModel.fromJson(json);
      orderDetailModel = model;
      detailLoading = false;
      return Future.value(model);
    } else {
      detailLoading = false;
      return Future.error("Something went wrong!");
    }
  }

  Future<InvoiceModel> fetchInvoice(String orderId) async {
    var data = await _bookingRepo.fetchInvoice(orderId);
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      debugPrint("network success");
      var json = ((data as NetworkSuccess).data) as Map<String, dynamic>;
      InvoiceModel model = InvoiceModel.fromJson(json);
     // debugPrint("invoice -> ${model.toJson()}");
      return Future.value(model);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<String> requestForCollection(String remarks) async {
    var data = await _bookingRepo.requestForCollection(
        orderDetailModel?.order?.orderId ?? 0,
        remarks,
        DateTime.now().toServerUploadTime());
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      debugPrint("network success ${(data as NetworkSuccess).data}");
      var baseResponse = ((data as NetworkSuccess).data) as BaseResponse;
      return Future.value(baseResponse.message ?? "");
    } else {
      return Future.error("Something went wrong!");
    }
  }

  Future<void> downloadPdfWithNotification(String url, String filename) async {
    try {
      //todo move this function to the repository
      final response = await _bookingRepo.fetchFileFromUrl(url);

      if (response.$2 == 200) {
        if (Platform.isAndroid) {
          const androidChannel = MethodChannel('plugin_ccavenue');
          final result =
              await androidChannel.invokeMethod('saveFileToDownloads', {
            'filename': filename,
            'bytes': response.$1,
            'mimeType': 'application/pdf',
          });

          if (result != null) {
            debugPrint('PDF saved to Downloads successfully. $result');
            await showDownloadNotification(result);
          } else {
            return Future.error(
                "Something went wrong! Please try again later.");
            debugPrint('Failed to save PDF.');
          }
        } else {
          // IOS implementation
          final dir = await getApplicationDocumentsDirectory();
          final filePath = '${dir.path}/$filename.${url.split('.').last}';
          final file = File(filePath);
          await file.writeAsBytes(response.$1);
          await showDownloadNotification(file.path);

          debugPrint('Downloaded to: $filePath');
        }
        // Show notification
      } else {
        debugPrint('Download failed: ${response.$2}');
        return Future.error("Something went wrong! Please try again later.");
      }
    } catch (e) {
      debugPrint('Error downloading: $e');
      return Future.error("Something went wrong! Please try again later.");
    }
  }

  Future<void> payInvoice(PayMethodModel? method, BuildContext context,
      Total? total, Organization? organization, ApplePayCcavenueRequest? applePayResult) async {
    var paySubmitResult = await _bookingRepo.paymentSubmit(
        orderDetailModel?.order?.orderId ?? -1, method?.id ?? -1, 2);


    if (paySubmitResult is NetworkSuccess) {
    var paymentUrl =  (paySubmitResult as NetworkSuccess).data.toString();
      if (method != null && method.method == "ccavenue") {
        var result = await context.payWithCCAvenue(
          orderId: orderDetailModel?.order?.orderId.toString() ?? "0",
          customerId: PreferenceManager.getInstance()
              .getSession()
              .customerId
              .toString(),
          amount: double.parse(total?.totalDue ?? "0.0"),
          extensionId: "2",
          // 2 means invoice payment
          currencyCode: organization?.currency ?? "",
          redirectUrl: "${method.responseUrl}",
          cancelUrl: "${method.cancelUrl}",
          rentalCarId: orderDetailModel?.car?.id.toString() ?? "0",
          isFromExtension: 2,
          paymentId: method.id ?? -1,
          applePayResult: applePayResult,
        );

        if (result != null) {
          return Future.value();
        } else {
          return Future.error("Something went wrong!");
        }
      } else if(method!= null && method.method == "nbo"){
          if(paymentUrl.isEmpty ||  !paymentUrl.isValidHttpUrl()){
            return Future.error("Something went wrong!");
          }
        try {
          var result = await Navigator.of(context)
              .pushNamed(PaymentWebViewScreen.route, arguments: {
            "title": "NBO Payment",
            "payment_url": paymentUrl,
            "success_redirect_url": method.responseUrl
          });

          if (result == true) {
            return Future.value();
          } else {
            return Future.error("Something went wrong!");
          }
        }catch (e) {
          debugPrint("Error: $e");
          return Future.error("Something went wrong!");
        }
      }
      else if(method!= null && method.method == "clickpay"){
        if(paymentUrl.isEmpty ||  !paymentUrl.isValidHttpUrl()){
          return Future.error("Something went wrong!");
        }
        try {
          var result = await Navigator.of(context)
              .pushNamed(PaymentWebViewScreen.route, arguments: {
            "title": "ClickPay Payment",
            "payment_url": paymentUrl,
            "success_redirect_url": method.responseUrl
          });

          if (result == true) {
            return Future.value();
          } else {
            return Future.error("Something went wrong!");
          }
        }catch (e) {
          debugPrint("Error: $e");
          return Future.error("Something went wrong!");
        }
      }
      else if(method!= null && method.method == "credimax"){
        if(paymentUrl.isEmpty ||  !paymentUrl.isValidHttpUrl()){
          return Future.error("Something went wrong!");
        }
        try {
          var result = await Navigator.of(context)
              .pushNamed(PaymentWebViewScreen.route, arguments: {
            "title": "Credimax Payment",
            "payment_url": paymentUrl,
            "success_redirect_url": method.responseUrl
          });

          if (result == true) {
            return Future.value();
          } else {
            return Future.error("Something went wrong!");
          }
        }catch (e) {
          debugPrint("Error: $e");
          return Future.error("Something went wrong!");
        }
      }

    } else if (paySubmitResult is NetworkError) {
      return Future.error((paySubmitResult as NetworkError).message);
    } else {
      return Future.error("Something went wrong!");
    }
  }

  void refreshOrdersList() {
    notifyListeners();
  }
}
