import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_expandable_container.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay/select_to_pay_sheet.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/components/item_payment_option.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ItemPaymentMethod extends StatelessWidget {
  final bool isSelected;
  final Function onSelect;
  final bool isFromExtra;
  final PayMethodModel method;
  final int index;

  const ItemPaymentMethod(
      {super.key,
      this.isSelected = false,
      required this.onSelect,
      required this.method,
      required this.isFromExtra,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return AppExpandableContainer(
      onHeaderClick: onSelect,
      isSelected: isSelected,
      index: index,
      header: Container(
        decoration: BoxDecoration(
          borderRadius: isSelected
              ? const BorderRadius.only(
                  topRight: Radius.circular(8), topLeft: Radius.circular(8))
              : BorderRadius.circular(8),
          color: isSelected ? appBlue : appWhite,
          // border: isSelected ? Border.all(color: appBlue.withValues(alpha: 0.0), width: isSelected ? 1.5 : 0): null),
        ),
        margin: EdgeInsets.only(top: 4, bottom: isSelected ? 0 : 4),
        child: Column(
          children: [
            ListTile(
              shape: RoundedRectangleBorder(
                  borderRadius: isSelected
                      ? const BorderRadius.only(
                          topRight: Radius.circular(8),
                          topLeft: Radius.circular(8))
                      : BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.only(left: 12, right: 12),
              style: ListTileStyle.list,
              leading: Image.asset(
                method.method == "cod"
                    ? Assets.imagesCashOnDelivery
                    : method.type == PaymentType.FULL
                        ? Assets.imagesFullPayCard
                        : method.type == PaymentType.PARTIAL
                            ? Assets.imagesPartialPaymentCard
                            : Assets.imagesCashOnDelivery,
                width: 28,
                height: 28,
              ),
              title: Text(
                "${method.name?.toUpperCase()}",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? appWhite : appBlack),
              ),
              subtitle: Text(
                method.description ?? "",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color:
                        isSelected ? appWhite.withValues(alpha: 0.7) : appGray),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              // Text(
              //   "${coupon.code} - ${coupon.quantity}. available - valid till 12/11/2024",
              //   style:
              //       Theme.of(context).textTheme.bodySmall?.copyWith(color: appGray),
              //   maxLines: 2,
              //   overflow: TextOverflow.ellipsis,
              // ),
              trailing: isSelected
                  ? InkWell(
                      onTap: () {
                        onSelect();
                        Navigator.of(context).pop();
                      },
                      child: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 18,
                        color: appWhite,
                      ),
                    )
                  : null,
            ),
            method.type == PaymentType.PARTIAL
                ? Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                        color: isSelected
                            ? appWhite.withValues(alpha: 0.2)
                            : appBlue.withValues(alpha: 0.1),
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(8),
                            bottomRight: Radius.circular(8))),
                    child: Text(
                      "${AppLocalizations.of(context)?.payOnly} ${method.percentage}%${isFromExtra ? ' ${AppLocalizations.of(context)?.ofExtraAndConfirm}' : ' ${AppLocalizations.of(context)?.andGetRentalNow}'}",
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(color: isSelected ? appWhite : appBlue),
                    ),
                  )
                : 0.height,
          ],
        ),
      ),
      child: method.method == "cod"
          ? null
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              margin: const EdgeInsets.only(bottom: 4),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(8),
                    bottomRight: Radius.circular(8)),
                border: Border.all(color: appBlue, width: 1.5),
              ),
              child: ItemPaymentOption(
                initialValue: context
                        .read<PaymentMethodsViewModel>()
                        .selectedMethod
                        ?.selectedPayment ??
                    SelectToPay.card,
                onChanged: (value) {
                  context
                      .read<PaymentMethodsViewModel>()
                      .setSelectedMethodPayType(value);
                },
              ),
            ),
    );
  }
}
