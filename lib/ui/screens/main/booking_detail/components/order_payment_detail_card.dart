import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class OrderPaymentDetailCard extends StatelessWidget {
  final OrderDetailModel order;

  const OrderPaymentDetailCard({super.key, required this.order});


  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      elevation: 0.00,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.durationDays}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.pickupDate?.toString().toDurationWithText("${order.order?.dropoffDate}",context)}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appBlack),
                ),
              ],
            ),
            10.height,
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.rentalCharges}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.carTotalPrice?.toCurrencyWithPositionParams(order.order?.currency ?? "", order.order?.currencyPosition ?? "")}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appBlack),
                ),
              ],
            ),
            10.height,
            (order.order?.couponPrice != null && double.parse(order.order?.couponPrice ?? "0") > 0)   ?   Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.discount}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.couponPrice?.toCurrencyWithPositionParams(order.order?.currency ?? "", order.order?.currencyPosition ?? "")}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appBlack),
                ),
              ],
            ) : 0.width,
            (order.order?.couponPrice != null && double.parse(order.order?.couponPrice ?? "0") > 0) ?  10.height : 0.width,
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.extraServicesCharges}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  " ${order.order?.additionalTotal?.toCurrencyWithPositionParams(order.order?.currency ?? "", order.order?.currencyPosition ?? "")}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appBlack),
                ),
              ],
            ),
            5.height,
            (order.order?.taxAmount != null && double.parse(order.order?.taxAmount ?? "0") > 0)   ?   Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${order.order?.taxLabel} (${order.order?.taxRate}${AppLocalizations.of(context)?.percentSymbol})",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.taxAmount?.toCurrencyWithPositionParams(order.order?.currency ?? "", order.order?.currencyPosition ?? "")}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appBlack),
                ),
              ],
            ) : 0.width,
            (order.order?.couponPrice != null && double.parse(order.order?.couponPrice ?? "0") > 0) ?  5.height : 0.width,
            Divider(
              thickness: 0.7,
              color: appGray.withValues(alpha: 0.4),
            ),
            5.height,
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.total}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray, fontSize: 14),
                ),
                Text(
                  "${double.parse(order.order?.totalAmount ?? "0").to2DecimalString().toCurrencyWithPositionParams(order.order?.currency ?? "", order.order?.currencyPosition ?? "")}",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: appBlack,
                      fontSize: 16,
                      fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
