import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/components/payment_methods_list_view.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class PaymentMethodsSheet extends StatelessWidget {
  final Function onPayMethodSelect;
  final bool isFromExtra;
  final bool isFromInvoice;

  const PaymentMethodsSheet(
      {super.key, required this.onPayMethodSelect, this.isFromExtra = false, this.isFromInvoice = false});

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
            "${AppLocalizations.of(context)?.paymentMethod}",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: PaymentMethodsListView(
                onPaymentSelected: onPayMethodSelect,
                isFromExtra: isFromExtra,
                isFromInvoice: isFromInvoice,
              )),
        ),
        Material(
          elevation: 2,
          child: Container(
            decoration: BoxDecoration(color: appWhite, boxShadow: [
              BoxShadow(
                color: appGray.withValues(alpha: 0.1),
                spreadRadius: 1.3,
                blurRadius: 6,
                offset: const Offset(0, -3), // changes position of shadow
              ),
            ]),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                AppFilledButton(
                    child: Text(
                      "${AppLocalizations.of(context)?.ok}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appWhite),
                    ),
                    onPressed: () {
                      onPayMethodSelect();
                      Navigator.of(context).pop();
                    }),
                15.height,
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
