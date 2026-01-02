import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/payment_methods_sheet.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class PaymentOnlineCard extends StatelessWidget {
  const PaymentOnlineCard({super.key});

  @override
  Widget build(BuildContext context) {
    var bookViewModel = context.read<CarRentBookViewModel>();
    return Consumer<PaymentMethodsViewModel>(
      builder: (_, viewModel, __) {
        debugPrint("selected ${viewModel.selectToPay?.name}, method ${viewModel.selectedMethod?.method}");
        return Card(
          color: appWhite,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
          child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                  children: [
              InkWell(
              customBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8)),
          onTap: () {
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
            context.showMyModelBottomSheet(
                  bottomSheet: PaymentMethodsSheet(
                    onPayMethodSelect: () {
                      context.read<CarRentBookViewModel>().paymentMethod(
                          context
                              .read<PaymentMethodsViewModel>()
                              .selectedMethod);
                    },
                  ),
                  dismissible: true);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      Assets.iconsPaymentCardOutlined,
                      height: 24,
                      width: 24,
                    ),
                    8.width,
                    Text(
                      "${AppLocalizations.of(context)?.paymentMethod}",
                      style: Theme
                          .of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 14),
                    )
                  ],
                ),
                InkWell(
                    customBorder: const CircleBorder(),
                    radius: 28,
                    onTap: () {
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
                      context.showMyModelBottomSheet(
                            bottomSheet: PaymentMethodsSheet(
                              onPayMethodSelect: () {
                                context
                                    .read<CarRentBookViewModel>()
                                    .paymentMethod(context
                                    .read<PaymentMethodsViewModel>()
                                    .selectedMethod);
                              },
                            ),
                            dismissible: true);
                    },
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                    )),
              ],
            ),
          ),
        ),
       viewModel.selected > -1
        ? Divider(
        thickness: 0.7,
        color: appGray.withValues(alpha: 0.4),
        )
            : const SizedBox(),
        viewModel.selectedMethod != null
        ? Column(
          children: [
            ListTile(
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.only(
            left: 0, right: 12, top: 0, bottom: 0),
            visualDensity: const VisualDensity(vertical: -4),
            style: ListTileStyle.list,
            leading: Image.asset(
              viewModel.selectedMethod?.method == "cod"
            ? Assets.imagesCashOnDelivery
                : viewModel.selectedMethod?.type == PaymentType.FULL
            ? Assets.imagesFullPayCard
                : viewModel.selectedMethod?.type == PaymentType.PARTIAL
            ? Assets.imagesPartialPaymentCard
                : Assets.imagesCashOnDelivery,
            width: 28,
            height: 28,
            ),
            title: Text(
            "${viewModel.selectedMethod?.name?.toUpperCase()}",
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(
            fontSize: 14, fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
            viewModel.selectedMethod?.description ?? "",
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: appGray),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            ),
            // trailing: InkWell(
            //   customBorder: const CircleBorder(),
            //   onTap: () {
            //     context.showMyModelBottomSheet(
            //         useSafeArea: true,
            //         dismissible: true,
            //         bottomSheet: AppDecisionSheet(
            //           buttonColor: appRed,
            //           assetIcon: Assets.iconsPaymentCardOutlined,
            //           iconCircleColor: appGreen,
            //           title: "Remove Payment Method?",
            //           message:
            //               "Are you sure you want to remove this payment method. Payment method must be selected to submit booking",
            //           buttonText: "Remove",
            //           cancelColor: appBlue,
            //           showCancelButton: true,
            //           onButtonClick: () {
            //             viewModel.clearMethods();
            //           },
            //         ));
            //   },
            //   child: SvgPicture.asset(
            //     Assets.iconsDeleteOutlined,
            //     width: 20,
            //     height: 20,
            //     colorFilter:
            //         const ColorFilter.mode(appRed, BlendMode.srcIn),
            //   ),
            // ),
            ),
            viewModel.selectedMethod?.type == PaymentType.PARTIAL
                ? Container(
              width: double.infinity,
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                 color:  appBlue.withValues(alpha: 0.1),
                  borderRadius:  BorderRadius.circular(2)),
              child: Text(
                "${AppLocalizations.of(context)?.payOnly} ${viewModel.selectedMethod?.percentage}${AppLocalizations.of(context)?.percentAndGetRentalNow}",
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: appBlue),
              ),
            )
                : 0.height,



            viewModel.selectToPay == SelectToPay.applePay && viewModel.selectedMethod?.method != "cod"?
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  margin: const EdgeInsets.only(bottom: 4),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius:  BorderRadius.circular(8),
                    border: Border.all(color: appGray, width: 1),
                  ),
                  child: ListTile(
                  contentPadding: 6.horizontalPadding,
                  visualDensity: const VisualDensity(vertical: -4),
                  dense: true,
                  leading: Container(
                    width: 24,
                    height: 18,
                    padding: 1.allPadding,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: appBlack, width: 1)),
                    child: SvgPicture.asset(
                      Assets.iconsApplePay,
                      width: 28,
                      height: 20,
                      colorFilter:
                      const ColorFilter.mode(appBlack, BlendMode.srcIn),
                    ),
                  ),
                  title: Text(
                    "Apple Pay",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                  trailing: const CupertinoRadio<SelectToPay>(
                    activeColor: appBlue,
                    value: SelectToPay.applePay,
                    groupValue: SelectToPay.applePay,
                    inactiveColor: appBlue,
                    onChanged: null,
                  ),
                ),)
                : 0.height,
            viewModel.selectToPay == SelectToPay.card && viewModel.selectedMethod?.method != "cod" ?
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              margin: const EdgeInsets.only(bottom: 4),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius:  BorderRadius.circular(8),
                border: Border.all(color: appGray, width: 1),
              ),
              child: ListTile(
                contentPadding: 6.horizontalPadding,
                visualDensity: const VisualDensity(vertical: -4),
                dense: true,
                leading: SvgPicture.asset(
                  Assets.iconsPaymentCard,
                  width: 28,
                  height: 19,
                  fit: BoxFit.fill,
                  colorFilter: const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
                title: Text(
                  "Debit/Credit Card",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                ),
                trailing: const CupertinoRadio<SelectToPay>(
                  activeColor: appBlue,
                  value: SelectToPay.card,
                  groupValue: SelectToPay.card,
                  onChanged: null,
                ),
              ),)
                : 0.height,
          ],
        )
            : const SizedBox(),
        ],
        )
        ,
        )
        ,
        );
      },
      //selector: (_, vm) => vm.selected,
    );
  }
}
