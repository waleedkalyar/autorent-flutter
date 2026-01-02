import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/ottu/ottu_checkout_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
//import 'package:ottu_flutter_checkout/ottu_flutter_checkout.dart';
import 'package:provider/provider.dart';

class OttuCheckoutSheet extends StatefulWidget {
  const OttuCheckoutSheet({super.key});

  @override
  State<OttuCheckoutSheet> createState() => _OttuCheckoutSheetState();
}

class _OttuCheckoutSheetState extends State<OttuCheckoutSheet> {
  //late CheckoutArguments checkoutArguments;
  late OttuCheckoutViewModel viewModel;

  @override
  void initState() {
    viewModel = context.read<OttuCheckoutViewModel>();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      body: Column(mainAxisSize: MainAxisSize.max, children: [
        45.height,
        AppBar(
          backgroundColor: appSlate,
          surfaceTintColor: appSlate,
          leading: InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              customBorder: const CircleBorder(),
              child: const Icon(
                Icons.close,
                size: 24,
              )),
          title: Text(
            "Ottu Checkout",
            style: Theme
                .of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(
                color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        15.height,
        FutureBuilder(
            future:viewModel.createOttuSessionId(amount: "200"),
            builder: (ctx, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else {
                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                } else {
                  print("sheet session Id -> ${snapshot.data}");
                  return const SizedBox(
                      height: 500,
                      // child: OttuCheckoutWidget(arguments: CheckoutArguments(
                      //   merchantId: dotenv.env['ottuMerchantId'] ?? '',
                      //   apiKey: dotenv.env['ottuAPIKey'] ?? '',
                      //   sessionId: snapshot.data.toString(),
                      //   amount: 200,
                      //   showPaymentDetails: false,
                      //   apiTransactionDetails: "transaction details",
                      //   formsOfPayment: ['card_onsite','stc_pay','redirect'],
                      // ),),
                  );
                }
              }
            }
        ),
      ]),);
  }
}
