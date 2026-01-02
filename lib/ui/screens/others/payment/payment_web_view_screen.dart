import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/others/payment/components/payment_web_view.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class PaymentWebViewScreen extends StatelessWidget {
  static const String route = "payment-screen";

  const PaymentWebViewScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, Object?>;
    String title = arguments["title"]?.toString() ?? "Payment";
    String paymentUrl = arguments["payment_url"]?.toString() ?? "";
    String? successRedirectUrl =
        arguments["success_redirect_url"] as String? ?? "";

    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
          child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: const BoxDecoration(color: appSlate),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 22,
                        color: appBlack,
                      ),
                    )),
                //12.width,
                Flexible(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: appBlack,
                        fontWeight: FontWeight.w700,
                        fontSize: 18),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(6.0),
                  child: Icon(
                    Icons.more_vert,
                    size: 24,
                    color: appTransparent,
                  ),
                )
              ],
            ),
          ),
          6.height,
          Expanded(
              child: PaymentWebView(
            paymentUrl: paymentUrl,
            successRedirectUrl: successRedirectUrl,
          ))
        ],
      )),
    );
  }
}
