import 'package:domain/lib.dart';

abstract class GeneralRepo {

  Future<NetworkResult<List<CountryModel>>> fetchAllCountries();

  Future<NetworkResult<Map<String,dynamic>>> fetchOfficeLocations();

  Future<NetworkResult<LegalInfoModel>> fetchLegalInfoBySlug(String slug);

  Future<NetworkResult<List<SplashResponse>>> fetchSplash();

  Future<NetworkResult<List<SpecialOfferResponse>>> fetchSpecialOffer();

  Future<NetworkResult<PageDetailModel>> fetchPageDetails(String slug);

  Future<Map<String,dynamic>> createStripePaymentIntent(String amount, String currency, String secretKey);

  Future<NetworkResult<String>> createOttuSessionId(String merchantId, String apiKey, CreateTransactionRequest request);


  Future<NetworkResult<String>> encryptData(String data);
  Future<NetworkResult<String>> decryptData(String data);

  Future<NetworkResult<CcAvenueTrackModel>> getCCAvenueTrackingId(String accessCode,String merchantId, String orderId, String transactionId,String currency, double amount);
  Future<NetworkResult<String?>> submitApplePayTransaction(String applePayRequest, String accessCode);

  Future<NetworkResult<List<AppUpdateModel>>> getAppVersionInfoFromServer();

}