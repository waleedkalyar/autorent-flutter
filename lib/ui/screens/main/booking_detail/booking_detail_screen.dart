import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/order_documents_card.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/order_extensions_card.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/order_information_card.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/order_invoice_card.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/request_for_collection_card.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/selected_services_card.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'components/order_cancellation_card.dart';
import 'components/order_payment_detail_card.dart';

class BookingDetailScreen extends StatelessWidget {
  static const String route = "booking-detail";

  const BookingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, Object?>;
    int orderId = int.parse(arguments["orderId"].toString());
    bool forceRefresh = arguments["forceRefresh"]== null ? false : arguments["forceRefresh"] as bool;
    OfficeLocations locations = OfficeLocations.fromJson(
        arguments["locations"] as Map<String, dynamic>);

    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
          child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: const BoxDecoration(color: appSlate),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 22,
                        color: appBlack,
                      ),
                    )),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.bookingDetails}",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              color: appBlack,
                              fontWeight: FontWeight.w700,
                              fontSize: 20),
                    ),
                  ],
                ),
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.all(6.0),
                    child: Icon(
                      Icons.more_vert,
                      size: 24,
                      color: appTransparent,
                    ),
                  ),
                )
              ],
            ),
          ),
          6.height,
          Flexible(
            fit: FlexFit.loose,
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: FutureBuilder(
                    future: context
                        .read<MyBookingsViewModel>()
                        .getOrdersDetail(orderId,forceRefresh),
                    builder: (ctx, snapshots) {
                      if (snapshots.connectionState ==
                              ConnectionState.waiting &&
                          context.read<MyBookingsViewModel>().detailLoading) {
                        return const Center(
                          child: LoadingView(),
                        );
                      } else {
                        if (snapshots.hasData) {
                          OrderDetailModel order =
                              snapshots.data ?? OrderDetailModel();
                          debugPrint(
                              "Extras -> ${order.additionalCharges?.length}");
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Card(
                                color: appWhite,
                                elevation: 0.00,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${order.car?.title}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall
                                            ?.copyWith(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w600),
                                      ),
                                      //8.height,
                                      Hero(
                                        tag:
                                            "car_image_view_${arguments["index"]}",
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                          child: AppNetworkImage.network(
                                            "$baseUrlWithProtocol/${order.car?.media?.path}",
                                            height: 150,
                                            width: double.infinity,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      5.height,
                                      // const Divider(
                                      //   color: appGrayLight,
                                      //   thickness: 0.7,
                                      // ),
                                      5.height,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Flexible(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    "${AppLocalizations.of(context)?.pickupDate}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                            fontSize: 12,
                                                            color: appGray),
                                                  ),
                                                  2.height,
                                                  Text(
                                                    "${order.order?.pickupDate?.toString().toDateTimeYear()}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .headlineSmall
                                                        ?.copyWith(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                  ),
                                                  Text(
                                                    "${order.order?.pickupDate?.toString().toHhMmA()}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                            fontSize: 14,
                                                            color: appBlack),
                                                  ),
                                                ],
                                              )),
                                          Flexible(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "${order.order?.pickupDate?.toString().toDurationWithText("${order.order?.dropoffDate}",context)}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                            fontSize: 13,
                                                            color: appGray),
                                                  ),
                                                  3.height,
                                                  Image.asset(
                                                    Assets.imagesCarIndicator,
                                                  )
                                                ],
                                              )),
                                          Flexible(
                                              flex: 1,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "${AppLocalizations.of(context)?.dropOffDate}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                            fontSize: 12,
                                                            color: appGray),
                                                  ),
                                                  2.height,
                                                  Text(
                                                    "${order.order?.dropoffDate?.toString().toDateTimeYear()}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .headlineSmall
                                                        ?.copyWith(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                  ),
                                                  Text(
                                                    "${order.order?.dropoffDate?.toString().toHhMmA()}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                            fontSize: 14,
                                                            color: appBlack),
                                                  ),
                                                ],
                                              )),
                                        ],
                                      ),
                                      8.height,
                                      RichText(
                                          text: TextSpan(children: [
                                        TextSpan(
                                          text: "${AppLocalizations.of(context)?.pickup}: - ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14),
                                        ),
                                        TextSpan(
                                          text: "${locations.pickup}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium,
                                        ),
                                      ])),
                                      5.height,
                                      RichText(
                                          text: TextSpan(children: [
                                        TextSpan(
                                          text: "${AppLocalizations.of(context)?.dropOff}: - ",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14),
                                        ),
                                        TextSpan(
                                          text: "${locations.dropoff}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium,
                                        ),
                                      ])),
                                      2.height,
                                      Text(
                                        "${AppLocalizations.of(context)?.noteAllTimesLocal}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(color: appGray),
                                      ),
                                      8.height,
                                    ],
                                  ),
                                ),
                              ),
                              6.height,

                              order.orderExtensions?.isNotEmpty == true
                                  ? OrderExtensionsCard(
                                      extensions: order.orderExtensions ?? [],
                                      currency: order.order?.currency ?? "",
                                      currencyPosition:
                                          order.order?.currencyPosition ?? "",
                                    )
                                  : 0.height,
                              order.orderExtensions?.isNotEmpty == true
                                  ? 6.height
                                  : 0.height,

                              order.additionalCharges?.isNotEmpty == true
                                  ? SelectedServicesCard(
                                      extras: order.additionalCharges ?? [],
                                      currency: order.order?.currency ?? "",
                                      currencyPosition:
                                          order.order?.currencyPosition ?? "",
                                      priceMode: order.order?.priceMode ??
                                          PriceMode.DAILY.name,
                                    )
                                  : 0.height,
                              order.additionalCharges?.isNotEmpty == true
                                  ? 6.height
                                  : 0.height,

                              OrderInformationCard(
                                order: order,
                              ),
                              6.height,
                              OrderPaymentDetailCard(
                                order: order,
                              ),
                               order.order?.isInvoiced == true
                                   ? 6.height
                                  : 0.height,
                              order.order?.isInvoiced == true ?
                              OrderInvoiceCard(
                                orderId: orderId.toString(),
                              )
                                  : 0.height,
                              order.order?.isOrderExtendable == true
                                  ? 6.height
                                  : 0.height,
                              order.order?.isOrderExtendable == true
                                  ?
                              const RequestForCollectionCard()
                                  : 0.height,
                              6.height,
                              order.documentCategories != null &&
                                      order.documentCategories!.isNotEmpty
                                  ? OrderDocumentsCard(
                                      documentCategories:
                                          order.documentCategories ?? [],
                                    )
                                  : 0.height,
                              order.documentCategories != null &&
                                      order.documentCategories!.isNotEmpty
                                  ? 6.height
                                  : 0.height,
                              // const OrderCancellationCard(),
                              //  16.height,
                              //  AppOutlinedButton(
                              //      color: appBlue,
                              //      borderStroke: 1.5,
                              //      onPressed: () {},
                              //      child: Text(
                              //        "Share Receipt",
                              //        style: Theme.of(context)
                              //            .textTheme
                              //            .labelLarge
                              //            ?.copyWith(
                              //                color: appBlue,
                              //                fontWeight: FontWeight.w700),
                              //      )),
                              //  16.height,
                              //  AppOutlinedButton(
                              //      color: appRed,
                              //      borderStroke: 1.5,
                              //      onPressed: () {},
                              //      child: Text(
                              //        "Cancel Booking",
                              //        style: Theme.of(context)
                              //            .textTheme
                              //            .labelLarge
                              //            ?.copyWith(
                              //                color: appRed,
                              //                fontWeight: FontWeight.w700),
                              //      )),
                              16.height,
                            ],
                          );
                        } else {
                          return const Center(
                            child: NoDataView(),
                          );
                        }
                      }
                    }),
              ),
            ),
          )
        ],
      )),
    );
  }
}
