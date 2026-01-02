import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';

class OrderInformationCard extends StatelessWidget {
  final OrderDetailModel order;

  const OrderInformationCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
   // print("Transaction Id -> ${order.order?.transactionId}");
    //print("Transaction Id -> ${order.order?.transactionId?.isNotEmpty}");
    return Card(
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      borderOnForeground: true,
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
                  "${AppLocalizations.of(context)?.status}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                            color:
                                HexColor(order.order?.statusColor ?? "#000000"),
                            width: 1)),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: Text(
                      "${order.order?.statusName}",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color:
                              HexColor(order.order?.statusColor ?? "#000000")),
                    )),
              ],
            ),
            12.height,
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.paymentState}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.paymentStatusName}",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: HexColor(
                          order.order?.paymentStatusColor ?? "#000000")),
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
                  "${AppLocalizations.of(context)?.date}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.createdDate?.toDateTimeYear()}",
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
                  "${AppLocalizations.of(context)?.time}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Text(
                  "${order.order?.createdDate?.toHhMmA()}",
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
                  "${AppLocalizations.of(context)?.transactionId}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Row(
                  children: [
                    Text(
                      (order.order?.transactionId == null ||
                              order.order?.transactionId?.isEmpty == true)
                          ? "----- --- ----"
                          : "${order.order?.transactionId}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                    3.width,
                    InkWell(
                      customBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                      onTap: (order.order?.transactionId == null ||
                          order.order?.transactionId?.isEmpty == true)
                          ? null
                          : () {
                        Clipboard.setData(ClipboardData(
                            text: "${order.order?.transactionId}"));
                        context.showSnack(
                          message: "${AppLocalizations.of(context)?.transactionIdCopied}",
                        );
                      },
                      child: SvgPicture.asset(
                        Assets.iconsCopyOutlined,
                        width: 18,
                        height: 18,
                        colorFilter:
                             ColorFilter.mode((order.order?.transactionId == null ||
                                order.order?.transactionId?.isEmpty == true) ? appGray :appBlack, BlendMode.srcIn),
                      ),
                    )
                  ],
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
                  "${AppLocalizations.of(context)?.bookingId}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGray),
                ),
                Row(
                  children: [
                    Text(
                      "${order.order?.bookingId}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                    3.width,
                    InkWell(
                      customBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                      onTap: () {
                        Clipboard.setData(
                            ClipboardData(text: "${order.order?.bookingId}"));
                        context.showSnack(
                          message: "${AppLocalizations.of(context)?.bookingIdCopied}",
                        );
                      },
                      child: SvgPicture.asset(
                        Assets.iconsCopyOutlined,
                        width: 18,
                        height: 18,
                        colorFilter:
                            const ColorFilter.mode(appBlack, BlendMode.srcIn),
                      ),
                    )
                  ],
                ),
              ],
            ),
            10.height,
          ],
        ),
      ),
    );
  }
}
