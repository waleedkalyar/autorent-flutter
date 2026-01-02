import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OttuCheckoutViewModel extends ChangeNotifier {
  final GeneralRepo _generalRepo;

  OttuCheckoutViewModel({required GeneralRepo generalRepo})
      : _generalRepo = generalRepo;

  //String? sessionId;

  Future<String> createOttuSessionId({required String amount}) async {
    PreferenceManager manager = PreferenceManager.getInstance();
    var request = CreateTransactionRequest(
        amount: amount,
        currencyCode:'KWD',// manager.getCurrentCountry().currency?.toLowerCase() ?? 'aed',
        pgCodes: [dotenv.env["ottuPGCode"].toString()],
        type: "e_commerce",
        includeSdkSetupPreload: true,
        language: "en",
        customerFirstName: manager.getCurrentUser().firstName ?? 'unknown',
        customerLastName: manager.getCurrentUser().lastName ?? 'unknown',
        customerEmail: manager.getCurrentUser().email ?? 'user@unknown.com',
        customerPhone: manager.getCurrentUser().phone ?? 'unknown',
        customerId: manager.getSession().customerId.toString(),
        billingAddress: BillingAddress(
          country: manager.getCurrentCountry().iso2,
          city: manager.getCurrentUser().city ?? 'Dubai',
          line1: manager.getCurrentUser().address ??
              'Al barsha 1, desert charm building apartment 107',
        ));

    var result = await _generalRepo.createOttuSessionId(
        dotenv.env["ottuMerchantId"].toString(),
        dotenv.env["ottuAPIKey"].toString(),
        request);
    if (result is NetworkSuccess) {
      var sessionId = (result as NetworkSuccess).data.toString();
      return Future.value(sessionId);
    } else {
      return Future.error((result as NetworkError).message);
    }
    // notifyListeners();
  }


}
