import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/components/app_outlined_button.dart';
import 'package:autorent/ui/screens/main/bookings/extra/booking_extra_time_sheet.dart';
import 'package:autorent/ui/screens/main/bookings/extra/vm/booking_extra_time_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent/ui/utils/file_extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';
import 'package:super_tooltip/super_tooltip.dart';

class ItemBooking extends StatelessWidget {
  final int index;
  final OrderModel order;
  final Function onBookingClick;
  //final SuperTooltipController tooltipController = SuperTooltipController();

  const ItemBooking(
      {super.key,
      required this.index,
      required this.onBookingClick,
      required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: appBlueLight,
            spreadRadius: 0.4,
            blurRadius: 2,
            offset: Offset(0, 1.5), // changes position of shadow
          ),
        ],
      ),
      child: Material(
        color: appWhite,
        elevation: 0.3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: InkWell(
          customBorder:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onTap: () async {
          //  await tooltipController.hideTooltip();
            onBookingClick();
          },
         // onLongPress: () => tooltipController.hideTooltip(),
         // onDoubleTap: () => tooltipController.hideTooltip(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Flexible(
                    flex: 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Hero(
                          tag: "car_image_view_$index",
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: AppNetworkImage.network(
                              "$baseUrlWithProtocol/${order.carMedia?.path}",
                              height: 70,
                              width: 115,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        const Divider(
                          thickness: 0.7,
                          color: appGrayLight,
                        ),
                        Column(
                          children: [
                            Text(
                              "${order.orderPrice.toString().toCurrencyWithPositionParams(order.currency.toString(), order.currencyPosition.toString().toUpperCase())}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                            order.orderExtensions.isNotEmpty
                                ? 5.height
                                : 0.height,
                            order.orderExtensions.isNotEmpty
                                ? Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2.5),
                                    decoration: BoxDecoration(
                                      color: appGreen.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "+${order.orderExtensions.length} ${order.orderExtensions.length > 1 ? '${AppLocalizations.of(context)?.extensions}' : '${AppLocalizations.of(context)?.extension}'}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                              color: appGreen,
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: VerticalDivider(
                      thickness: 0.7,
                      color: appSlate,
                    ),
                  ),
                  Flexible(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Hero(
                                tag: "car_name_text_$index",
                                child: Text(
                                  "${order.carTitle}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            // SuperTooltip(
                            //   content: Text(
                            //     "Status: ${order.statusName}",
                            //     style: Theme.of(context)
                            //         .textTheme
                            //         .labelSmall
                            //         ?.copyWith(
                            //             color: appWhite,
                            //             fontWeight: FontWeight.w600),
                            //   ),
                            //   popupDirection: TooltipDirection.up,
                            //   backgroundColor: appBlue,
                            //   elevation: 0.5,
                            //   controller: tooltipController,
                            //   minimumOutsideMargin: 10,
                            //   arrowLength: 12,
                            //   bubbleDimensions: const EdgeInsets.symmetric(
                            //       horizontal: 8, vertical: 6),
                            //   showBarrier: false,
                            //   hasShadow: false,
                            //   showOnTap: true,
                            //   hideTooltipOnTap: true,
                            //   borderRadius: 8,
                            //   onShow: () => Future.delayed(
                            //       const Duration(seconds: 2),
                            //       () => tooltipController.hideTooltip()),
                            //   child: Container(
                            //     decoration: BoxDecoration(
                            //         shape: BoxShape.circle,
                            //         color:
                            //             HexColor(order.statusColor ?? "#000000")
                            //                 .withValues(alpha: 0.1)),
                            //     padding: const EdgeInsets.symmetric(
                            //         horizontal: 4, vertical: 4),
                            //     child: SvgPicture.asset(
                            //       order.statusName != null
                            //           ? order.statusName!.statusToIconSVG()
                            //           : Assets.iconsPendingOrder,
                            //       width: 16,
                            //       height: 16,
                            //       colorFilter: ColorFilter.mode(
                            //           HexColor(order.statusColor ?? "#000000"),
                            //           BlendMode.srcIn),
                            //     ),
                            //   ),
                            // ),
                            // todo: in case need just a text for status
                            // Container(
                            //     decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(4),
                            //         border: Border.all(color: HexColor(order.statusColor ?? "#000000"), width: 1)),
                            //     padding:
                            //     const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            //     child: Text(
                            //       "${order.statusName}",
                            //       style: Theme.of(context)
                            //           .textTheme
                            //           .labelSmall
                            //           ?.copyWith(color: HexColor(order.statusColor ?? "#000000"), fontSize: 6),
                            //     )),
                          ],
                        ),
                        5.height,
                        Row(children: [
                          SvgPicture.asset(
                            Assets.iconsMyLocationOutlined,
                            width: 16,
                            height: 16,
                            colorFilter: const ColorFilter.mode(
                                appGray, BlendMode.srcIn),
                          ),
                          3.width,
                          Expanded(
                            child: Text(
                              "${AppLocalizations.of(context)?.pickupTitle} : ${order.officeLocations?.pickup}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: appGray),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          )
                        ]),
                        5.height,
                        Row(children: [
                          SvgPicture.asset(
                            Assets.iconsLocationOutlined,
                            width: 16,
                            height: 16,
                            colorFilter: const ColorFilter.mode(
                                appGray, BlendMode.srcIn),
                          ),
                          3.width,
                          Expanded(
                            child: Text(
                              "${AppLocalizations.of(context)?.dropOffTitle} : ${order.officeLocations?.dropoff}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: appGray),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          )
                        ]),
                        8.height,
                        Row(children: [
                          SvgPicture.asset(
                            Assets.iconsCalendarDottedOutlined,
                            width: 16,
                            height: 16,
                            colorFilter: const ColorFilter.mode(
                                appGray, BlendMode.srcIn),
                          ),
                          3.width,
                          Expanded(
                            child: Text(
                              "${order.orderPickupdate.toString().toDateTimeYear()} -  ${order.orderExtensions.isEmpty ? order.dropoffDate.toString().toDateTimeYear() : order.orderExtensions.last.dropoffDate.toString().toDateTimeYear()}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: appGray),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          )
                        ]),
                        8.height,
                        Row(children: [
                          SvgPicture.asset(
                            order.statusName != null
                                ? order.statusName!.statusToIconSVG()
                                : Assets.iconsPendingOrder,
                            width: 16,
                            height: 16,
                            colorFilter: ColorFilter.mode(
                                HexColor(order.statusColor ?? "#000000"),
                                BlendMode.srcIn),
                          ),
                          3.width,
                          Expanded(
                            child: Text(
                              "${AppLocalizations.of(context)?.status} : ${order.statusName}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: HexColor(order.statusColor ?? "#000000")),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          )
                        ]),
                      order.hasBookingId ?  8.height : 0.height,
                        order.hasBookingId ?  Row(children: [
                          SvgPicture.asset(
                             Assets.iconsNumberOutlined,
                            width: 16,
                            height: 16,
                            colorFilter: const ColorFilter.mode(
                               appGray,
                                BlendMode.srcIn),
                          ),
                          3.width,
                          Expanded(
                            child: Text(
                              "${AppLocalizations.of(context)?.bookingId}: ${order.bookingId}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: appGray),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          )
                        ]): 0.height,

                        order.isExtendable ? 8.height : 0.height,
                       order.isExtendable ? AppOutlinedButton(
                            height: 30,
                            color: appBlue,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.add,
                                  size: 18,
                                  color: appBlue,
                                ),
                                3.width,
                                Text(
                                  "${AppLocalizations.of(context)?.addExtraTime}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                          color: appBlue,
                                          fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            onPressed: () {
                              context
                                  .read<BookingExtraTimeViewModel>()
                                  .setOrder(order);
                              context
                                  .read<PaymentMethodsViewModel>()
                                  .clearMethods();
                              context.showMyModelBottomSheet(
                                  backgroundColor: appWhite,
                                  bottomSheet:
                                      BookingExtraTimeSheet(order: order),
                                  useSafeArea: true,
                                  dismissible: true);
                            }) : 0.height,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
