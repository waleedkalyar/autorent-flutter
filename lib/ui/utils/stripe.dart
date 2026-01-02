// import 'package:flutter_stripe/flutter_stripe.dart';

class StripePaymentResult {
  String? paymentIntentId;
  String? amount;
  String? currency;
  String? message;
  bool? status;
  String? stripeErrorCode;

  StripePaymentResult(
      {this.paymentIntentId,
      this.amount,
      this.currency,
      this.message,
      this.status,
      this.stripeErrorCode});

  toJson() => {
        'paymentIntentId': paymentIntentId,
        'amount': amount,
        'currency': currency,
        'message': message,
        'status': status?.toString() ?? 'false',
        'stripeErrorCode': stripeErrorCode
      };
}

// extension StripeExtensions on BuildContext {
//   Future<void> makeStripePayment(
//       String amount, String currency,
//       Function(StripePaymentResult) onResult) async {
//     StripePaymentResult result = StripePaymentResult();
//     Map<String, dynamic>? paymentIntentData;
//     try {
//       paymentIntentData = await read<AppViewModel>()
//           .createStripePaymentIntent(amount, currency);
//       result.paymentIntentId = paymentIntentData['id'].toString();
//       result.amount = paymentIntentData['amount'].toString();
//       result.currency = paymentIntentData['currency'].toString();
//       //debugPrint("parendata: ${paymentIntentData['client_secret']}");
//       PreferenceManager manager = PreferenceManager.getInstance();
//       await Stripe.instance
//           .initPaymentSheet(
//               paymentSheetParameters: SetupPaymentSheetParameters(
//         // Set to true for custom flow
//         customFlow: false,
//         allowsDelayedPaymentMethods: true,
//         customerId: manager.getSession().customerId.toString(),
//         billingDetails: BillingDetails(
//             email: manager.getSession().email,
//             address: Address(
//                 city: manager.getCurrentUser().city,
//                 country: manager.getCurrentUser().country,
//                 line1: manager.getCurrentUser().address,
//                 line2: manager.getCurrentUser().address,
//                 postalCode: manager.getCurrentUser().postalCode,
//                 state: manager.getCurrentUser().state),
//             phone: manager.getSession().phone),
//
//         // Main params
//         merchantDisplayName: 'AutoRent',
//
//         paymentIntentClientSecret: paymentIntentData['client_secret'],
//
//         //extras------------
//         primaryButtonLabel: 'Pay now',
//         // applePay: const PaymentSheetApplePay(
//         //   merchantCountryCode: 'AE',
//         // ),
//         // googlePay: const PaymentSheetGooglePay(
//         //   merchantCountryCode: 'AE',
//         //   testEnv: true,
//         // ),
//         appearance: const PaymentSheetAppearance(
//           colors: PaymentSheetAppearanceColors(
//             background: appWhite,
//             primary: appBlue,
//             componentBorder: appGrayLight,
//           ),
//           shapes: PaymentSheetShape(
//             borderWidth: 1.5,
//             shadow: PaymentSheetShadowParams(color: appWhite),
//           ),
//           primaryButton: PaymentSheetPrimaryButtonAppearance(
//             shapes: PaymentSheetPrimaryButtonShape(blurRadius: 8),
//             colors: PaymentSheetPrimaryButtonTheme(
//               light: PaymentSheetPrimaryButtonThemeColors(
//                 background: appBlue,
//                 text: appWhite,
//               ),
//             ),
//           ),
//         ),
//         style: ThemeMode.light,
//         //--------------
//       ))
//           .then((value) async {
//        var sheetResult = await displayPaymentSheet(paymentIntentData, result, onResult);
//        if(sheetResult)
//         debugPrint("paid successfully: $value");
//         result.message = "Stripe payment done successfully";
//         result.status = true;
//          onResult(result);
//       }).onError((error, stackTrace) {
//         result.message =
//             (error as LocalizedErrorMessage).localizedMessage.toString();
//         result.status = false;
//          onResult(result);
//         debugPrint("Error makePayment: ${result.message}");
//       });
//     } on StripeException catch (e) {
//       // if (e is StripeException) {
//       debugPrint("Making/Confirming payment code ${e.error.code.name}");
//       debugPrint(
//           "Making/Confirming payment localized message ${e.error.localizedMessage}");
//       debugPrint("Making/Confirming payment message ${e.error.message}");
//       ScaffoldMessenger.of(this).showSnackBar(
//         SnackBar(
//           content: Text('Error from Stripe: ${e.error.localizedMessage}'),
//         ),
//       );
//
//       result.message = e.error.localizedMessage.toString();
//       result.stripeErrorCode = e.error.stripeErrorCode;
//       result.status = false;
//        onResult(result);
//     } catch (error) {
//       paymentIntentData = null;
//      // debugPrint("Error makePayment: ${error.runtimeType}");
//      // debugPrint("Error makePayment: $error");
//       if(error is StripeException){
//         final stripeError = error.error;
//         result.message = stripeError.localizedMessage ?? "Unknown error";
//         result.stripeErrorCode = stripeError.stripeErrorCode ?? "unknown_error";
//       } else {
//         //debugPrint("Stripe decline code: ${error}");
//         result.message = "Payment is cancelled by you!";
//         result.stripeErrorCode = "payment_canceled";
//       }
//
//       result.status = false;
//
//      // onResult(result);
//     }
// //4000000000009995
//     // result.message = "Something went wrong!";
//     // result.status = false;
//     //return Future.value(result);
//   }
//
//   Future displayPaymentSheet(dynamic paymentIntentData, StripePaymentResult result, Function(StripePaymentResult) onResult) async {
//     try {
//        await Stripe.instance.presentPaymentSheet();
//       await Stripe.instance.confirmPaymentSheetPayment();
//       debugPrint("Paid successfully");
//       result.status = true;
//       result.message = "Paid successfully";
//       onResult(result);
//      // return true;  // Explicitly return true when payment is successful
//     } on StripeException catch (error) {
//       //debugPrint("Stripe exception: $error");
//       final stripeError = error.error;
//       result.message = stripeError.localizedMessage ?? "Unknown error";
//       result.stripeErrorCode = stripeError.stripeErrorCode ?? "unknown_error";
//       result.status = false;
//       onResult(result);
//      // return Future.error(error);
//     } catch (error) {
//      // debugPrint("Error: $error");
//       result.message = "Payment is cancelled by you!";
//       result.stripeErrorCode = "payment_canceled";
//       result.status = false;
//       onResult(result);
//      // return false;  // Explicitly return false if there's any error
//     }
//   }
// }
