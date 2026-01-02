import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/dialogs/app_decision_sheet.dart';
import 'package:autorent/ui/screens/main/bookings/extra/vm/booking_extra_time_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/payment_methods_sheet.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class PayExtraOnlineView extends StatelessWidget {
  const PayExtraOnlineView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PaymentMethodsViewModel>(
      builder: (_, viewModel, __) {
        return Column(
          children: [
            InkWell(
              customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              onTap: () => context.showMyModelBottomSheet(
                  bottomSheet: PaymentMethodsSheet(
                    isFromExtra: true,
                    onPayMethodSelect: () {
                      context.read<CarRentBookViewModel>().paymentMethod(context
                          .read<PaymentMethodsViewModel>()
                          .selectedMethod);
                    },
                  ),
                  dismissible: true),
              child: Row(
                children: [
                  Text(
                    "Payment Information",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontSize: 16),
                  ),
                  8.width,
                  const Expanded(
                    child: Divider(
                      thickness: 0.7,
                      color: appGrayLight,
                    ),
                  ),
                ],
              ),
            ),
            viewModel.selectedMethod != null
                ? Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: appSlate),
                    child: Column(
                      children: [
                        ListTile(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          contentPadding: const EdgeInsets.only(
                              left: 12, right: 12, top: 0, bottom: 0),
                          visualDensity: const VisualDensity(vertical: -4),
                          style: ListTileStyle.list,
                          leading: Image.asset(
                            viewModel.selectedMethod?.method == "cod"
                                ? Assets.imagesCashOnDelivery
                                : viewModel.selectedMethod?.type ==
                                        PaymentType.FULL
                                    ? Assets.imagesFullPayCard
                                    : viewModel.selectedMethod?.type ==
                                            PaymentType.PARTIAL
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
                            "${viewModel.selectedMethod?.description}",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: appGray),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => context.showMyModelBottomSheet(
                                bottomSheet: PaymentMethodsSheet(
                                  isFromExtra: true,
                                  onPayMethodSelect: () {
                                    context
                                        .read<CarRentBookViewModel>()
                                        .paymentMethod(context
                                            .read<PaymentMethodsViewModel>()
                                            .selectedMethod);
                                  },
                                ),
                                dismissible: true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 3),
                              decoration: BoxDecoration(
                                color: appBlue10,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "Change",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: appBlue),
                              ),
                            ),
                          ),
                        ),
                        viewModel.selectedMethod?.type == PaymentType.PARTIAL
                            ? Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 4),
                                decoration: BoxDecoration(
                                    color: appBlue.withValues(alpha: 0.1),
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(2),
                                      topRight: Radius.circular(2),
                                      bottomLeft: Radius.circular(8),
                                      bottomRight: Radius.circular(8),
                                    )),
                                child: Text(
                                  "Pay only ${viewModel.selectedMethod?.percentage}% of you extra and confirm.",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: appBlue),
                                ),
                              )
                            : 0.height,

                        viewModel.selectToPay == SelectToPay.applePay ?
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          margin: const EdgeInsets.only(bottom: 12, left: 12,right: 12),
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
                        viewModel.selectToPay == SelectToPay.card ?
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          margin: const EdgeInsets.only(bottom: 12, left: 12,right: 12),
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
                    ),
                  )
                : GestureDetector(
                    onTap: () => context.showMyModelBottomSheet(
                        bottomSheet: PaymentMethodsSheet(
                          isFromExtra: true,
                          onPayMethodSelect: () {
                            context
                                .read<BookingExtraTimeViewModel>()
                                .paymentMethod(context
                                    .read<PaymentMethodsViewModel>()
                                    .selectedMethod);
                          },
                        ),
                        dismissible: true),
                    child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                            color: appSlate,
                            borderRadius: BorderRadius.circular(8)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  Assets.iconsPaymentCardOutlined,
                                  width: 24,
                                  height: 24,
                                ),
                                8.width,
                                Text(
                                  "Select Payment Method",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ],
                            ),
                            InkWell(
                                customBorder: const CircleBorder(),
                                radius: 28,
                                onTap: () => context.showMyModelBottomSheet(
                                    bottomSheet: PaymentMethodsSheet(
                                      isFromExtra: true,
                                      onPayMethodSelect: () {
                                        context
                                            .read<CarRentBookViewModel>()
                                            .paymentMethod(context
                                                .read<PaymentMethodsViewModel>()
                                                .selectedMethod);
                                      },
                                    ),
                                    dismissible: true),
                                child: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 20,
                                )),
                          ],
                        )),
                  ),
          ],
        );
      },
    );
  }
}
