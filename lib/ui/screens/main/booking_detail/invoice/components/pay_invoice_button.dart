import 'package:autorent/app/res/colors.dart';
import 'package:autorent/configs/payment_configurations.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/booking_detail/invoice/components/pay_invoice_online_view.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:dart_scope_functions/dart_scope_functions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';

class PayInvoiceButton extends StatefulWidget {
  final Total? total;
  final Organization? organization;
  final bool showPayButton;

  const PayInvoiceButton(
      {super.key,
      required this.total,
      required this.organization,
      required this.showPayButton});

  @override
  State<PayInvoiceButton> createState() => _PayInvoiceButtonState();
}

class _PayInvoiceButtonState extends State<PayInvoiceButton> {
  late bool _showPayButton;

  @override
  void initState() {
    _showPayButton = widget.showPayButton;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32.0),
      child: _showPayButton
          ? Column(
              children: [
                const PayInvoiceOnlineView(),
                12.height,
                Consumer<PaymentMethodsViewModel>(builder: (ctx, viewModel, _) {
                  var method = viewModel.selectedMethod;
                  if (viewModel.selectToPay == SelectToPay.applePay) {
                    return ApplePayButton(
                        width: double.infinity,
                        height: 43,
                        cornerRadius: 6,
                        type: ApplePayButtonType.plain,
                        margin: 4.horizontalPadding,
                        style: ApplePayButtonStyle.black,
                        onPaymentResult: (data) =>  onApplePayResult(context,viewModel.selectedMethod,data),
                        onError: (e) {
                          debugPrint("error $e");
                        },
                        childOnError: Text(
                          "${AppLocalizations.of(context)?.noCardAttachedApplePay}",
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        paymentConfiguration:
                        PaymentConfiguration.fromJsonString(defaultApplePay), paymentItems: [
                      PaymentItem(
                          amount: widget.total?.totalDue ?? "0.0",
                          label: "total",
                          status: PaymentItemStatus.final_price)
                    ]);
                  }
                  return AppFilledButton(
                    color: appBlue,
                    onPressed: () {
                      if(viewModel.selectedMethod == null){
                        context.showSnack(message: "${AppLocalizations.of(context)?.selectPaymentMethodError}");
                        return;
                      }
                      context
                          .read<MyBookingsViewModel>()
                          .payInvoice(method, context, widget.total,
                          widget.organization, null)
                          .then((_) {
                        if (context.mounted) {
                          context.showAppDialog(
                              dialog: AppSuccessDialog(
                                title: "${AppLocalizations.of(context)?.paymentReceived}",
                                message:
                                "${AppLocalizations.of(context)?.paymentReceivedMessage}",
                                buttonText: "${AppLocalizations.of(context)?.ok}",
                                onButtonClick: () {
                                  context.read<PaymentMethodsViewModel>().let((vm)  {
                                    vm.clearMethods();
                                  });
                                  setState(() {
                                    _showPayButton = false;
                                  });
                                  Navigator.of(context).pop();
                                },
                              ));
                        }
                      }, onError: (e) {
                        if (context.mounted) {
                          context.showSnack(
                              message:
                              "${AppLocalizations.of(context)?.somethingWrongTryLater}");
                        }
                      });
                    },
                    child: Text(
                      '${AppLocalizations.of(context)?.payNow}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  );
                }),
              ],
            )
          : 0.height,
    );
  }

  void onApplePayResult(BuildContext context,PayMethodModel? method,Map<String, dynamic> paymentResult) {
    // Send the resulting Apple Pay token to your server / PSP
    //debugPrint("Apple payment result -> $paymentResult");
    ApplePayResponse applePayResponse =
    ApplePayResponse.fromJson(paymentResult);
    context
        .read<MyBookingsViewModel>()
        .payInvoice(method, context, widget.total,
        widget.organization,applePayResponse.toApplePayCCAvenueRequest())
        .then((_) {
      if (context.mounted) {
        context.showAppDialog(
            dialog: AppSuccessDialog(
              title: "${AppLocalizations.of(context)?.paymentReceived}",
              message:
              "${AppLocalizations.of(context)?.paymentReceivedMessage}",
              buttonText: "${AppLocalizations.of(context)?.ok}",
              onButtonClick: () {
                context.read<PaymentMethodsViewModel>().let((vm)  {
                  vm.clearMethods();
                });
                setState(() {
                  _showPayButton = false;
                });
                Navigator.of(context).pop();
              },
            ));
      }
    }, onError: (e) {
      if (context.mounted) {
        context.showSnack(
            message:
            "${AppLocalizations.of(context)?.somethingWrongTryLater}");
      }
    });

  }
}
