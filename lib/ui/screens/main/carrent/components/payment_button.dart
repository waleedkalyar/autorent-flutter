import 'dart:io';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/configs/payment_configurations.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay/select_to_pay_sheet.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';

class PaymentButton extends StatefulWidget {
  final Function(ApplePayCcavenueRequest? applePayResult) submitBooking;

  const PaymentButton({super.key, required this.submitBooking});

  @override
  State<PaymentButton> createState() => _PaymentButtonState();
}

class _PaymentButtonState extends State<PaymentButton> {
  late CarRentBookViewModel bookViewModel;

  late SelectToPay _pay;

  @override
  void initState() {
    bookViewModel = context.read<CarRentBookViewModel>();
    _pay = SelectToPay.none;
    // first time to detect of user not changed
    bookViewModel.addListener(_onPaymentMethodListener);
    bookViewModel.paymentMethod(
        context.read<PaymentMethodsViewModel>().selectedMethod);

    super.initState();
  }




  @override
  void dispose() {
    bookViewModel.removeListener(_onPaymentMethodListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_pay == SelectToPay.applePay) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ApplePayButton(
                  width: double.infinity,
                  height: 43,
                  cornerRadius: 6,
                  type: ApplePayButtonType.book,
                  margin: 4.horizontalPadding,
                  style: ApplePayButtonStyle.black,
                  onPaymentResult: onApplePayResult,
                  onPressed: () {
                    bookViewModel.paymentMethod(
                        context.read<PaymentMethodsViewModel>().selectedMethod);
                  },
                  onError: (e) {
                    debugPrint("error $e");
                  },
                  childOnError: Text(
                    "${AppLocalizations.of(context)?.noCardAttachedApplePay}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  paymentConfiguration:
                      PaymentConfiguration.fromJsonString(defaultApplePay),
                  paymentItems: [
                      PaymentItem(
                          amount: bookViewModel.getTotalAmountByPaymentMethod(),
                          label: "AutoRent Car Rental",
                          type: PaymentItemType.total,
                          status: PaymentItemStatus.final_price)
                    ])

        ],
      );
    }

    //debugPrint("select to pay in build  -> ${_pay.name}");

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppFilledButton(
            child: Text(
              _pay == SelectToPay.none
                  ? "${AppLocalizations.of(context)?.bookNow}"
                  : _pay == SelectToPay.card
                      ? "${AppLocalizations.of(context)?.payByCardAndBookNow}"
                      : "${AppLocalizations.of(context)?.bookNow}",
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: appWhite),
            ),
            onPressed: () {
              bookViewModel.paymentMethod(
                  context.read<PaymentMethodsViewModel>().selectedMethod);
              // if(viewModel.isSelfPickUp()) viewModel.setDropOffLocation(null);
              // if(viewModel.isSelfDropOff()) viewModel.setPickUpLocation(null);

              if (bookViewModel.pickUpLocation == null &&
                  bookViewModel.selfPickUp == null) {
                context.showSnack(
                    message:
                        "${AppLocalizations.of(context)?.enterPickupLocationError}");
                return;
              }
              if (bookViewModel.dropOffLocation == null &&
                  bookViewModel.selfDropOff == null) {
                context.showSnack(
                    message:
                        "${AppLocalizations.of(context)?.enterDropoffLocationError}");
                return;
              }
              if (bookViewModel.paymentMethodSelected == null) {
                context.showSnack(
                    message:
                        "${AppLocalizations.of(context)?.selectPaymentMethodError}");
                return;
              }

              if (bookViewModel.isPartialAndLessThen10()) {
                context.showAppDialog(
                    dialog: AppSuccessDialog(
                  assetIcon: Assets.iconsPaymentWarning,
                  iconColor: appWhite,
                  iconCircleColor: appRed,
                  title: "${AppLocalizations.of(context)?.minPayRequirement}",
                  message:
                      "${AppLocalizations.of(context)?.toProceedMinPayment10} ${PreferenceManager.getInstance().getCurrentCountry().currency}. ${AppLocalizations.of(context)?.minPaymentMsg}",
                  buttonText: "${AppLocalizations.of(context)?.iUnderstand}",
                  buttonColor: appRed,
                ));
              } else {
                if (_pay == SelectToPay.none) {
                  context.showAppDialog(
                      dismisable: true,
                      dialog: AppSuccessDialog(
                          assetIcon: Assets.iconsConfirm,
                          title:
                              "${AppLocalizations.of(context)?.confirmCarRentalBooking}",
                          message:
                              "${AppLocalizations.of(context)?.confirmRentalMsg}",
                          buttonText:
                              "${AppLocalizations.of(context)?.confirmBooking}",
                          onButtonClick: () {
                            widget.submitBooking(null);
                          }));
                } else {
                  widget.submitBooking(null);
                }
              }
            }),
      ],
    );
  }

  void _onPaymentMethodListener() {
   // debugPrint("payment method listener ${bookViewModel.paymentMethodSelected}");
    // debugPrint(
    //     "payment method listener ${bookViewModel.paymentMethodSelected?.isApplePayEnabled}");
    if (bookViewModel.paymentMethodSelected == null) {
      setState(() {
        _pay = SelectToPay.none;
      });
      return;
    }
    setState(() {
      _pay = bookViewModel.paymentMethodSelected?.selectedPayment ??
          SelectToPay.none;
    });
  }

  void onApplePayResult(Map<String, dynamic> paymentResult) {
    // Send the resulting Apple Pay token to your server / PSP
    debugPrint("Apple payment result -> $paymentResult");

    ApplePayResponse applePayResponse =
        ApplePayResponse.fromJson(paymentResult);
    // String urlEncoded = applePayResponse.toApplePayCCAvenueRequest().toUrlEncodedJsonAsDataParam();
    //debugPrint("Apple payment result -> $urlEncoded");
    widget.submitBooking(applePayResponse.toApplePayCCAvenueRequest());
  }
}
