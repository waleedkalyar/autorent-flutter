import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/components/payment_methods_list_view.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class InvoicePaymentMethodsSheet extends StatelessWidget {
  final Function() onPaymentSelected;
  const InvoicePaymentMethodsSheet({super.key, required this.onPaymentSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 16.allPadding,
      child: Wrap(children: [
        Align(
          alignment: AlignmentDirectional.center,
          child: Container(
            width: 80,
            height: 4,
            decoration: BoxDecoration(
                color: appGrayLight, borderRadius: BorderRadius.circular(2)),
          ),
        ),
        12.height,
        Align(
          alignment: AlignmentDirectional.center,
          child: Text(
            "Pay With",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
          ),
        ),
        8.height,
        const Divider(
          thickness: 0.7,
          color: appGrayLight,
        ),
        PaymentMethodsListView(
          isFromInvoice: true,
          onPaymentSelected: () {
            onPaymentSelected();
            Navigator.pop(context);
            // Future.delayed(const Duration(milliseconds: 500),() => {
            //
            // });


          },
        ),
        // Column(children: [
        //   8.height,
        //   Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 12.0),
        //     child: AppFilledButton(
        //         onPressed: () {
        //           Navigator.of(context).pop();
        //         },
        //         child: Text(
        //           "Pay Now",
        //           style: Theme.of(context).textTheme.labelLarge?.copyWith(
        //               color: appWhite, fontWeight: FontWeight.w600),
        //         )),
        //   ),
        //   15.height,
        // ],)

      ]),
    );
  }
}
