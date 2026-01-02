import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/configs/payment_configurations.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/main/booking_detail/booking_detail_screen.dart';
import 'package:autorent/ui/screens/main/bookings/extra/components/price_details_shimmer.dart';
import 'package:autorent/ui/screens/main/bookings/extra/extra_incremental_view.dart';
import 'package:autorent/ui/screens/main/bookings/extra/vm/booking_extra_time_view_model.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';

import '../../../../../generated/assets.dart';
import 'components/car_details_shimmer.dart';
import 'components/pay_extra_online_view.dart';

class BookingExtraTimeSheet extends StatelessWidget {
  final OrderModel order;

  const BookingExtraTimeSheet({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTransparent,
      body: Container(
        padding: 16.allPadding,
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.center,
              child: Container(
                width: 80,
                height: 4,
                decoration: BoxDecoration(
                    color: appGrayLight,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            12.height,
            Align(
              alignment: AlignmentDirectional.center,
              child: Text(
                "Add Extra Time",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
              ),
            ),
            8.height,
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            Flexible(
              fit: FlexFit.loose,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    FutureBuilder(
                        future: context
                            .read<BookingExtraTimeViewModel>()
                            .getOrdersDetail(),
                        builder: (context, snapshots) {
                          OrderDetailModel? orderDetail;
                          if (snapshots.hasData) {
                            orderDetail = snapshots.data as OrderDetailModel;
                          }

                          return Column(
                            children: [
                              12.height,
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: AppNetworkImage.network(
                                      "$baseUrlWithProtocol/${order.carMedia?.path}",
                                      height: 85,
                                      width: 125,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  12.width,
                                  Expanded(
                                    child: snapshots.connectionState ==
                                            ConnectionState.waiting
                                        ? const CarDetailsShimmer()
                                        : snapshots.hasError
                                            ? Center(
                                                child: Text(
                                                "Something went wrong!",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium,
                                              ))
                                            : Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              SvgPicture.asset(
                                                                Assets
                                                                    .iconsCarOutlined,
                                                                width: 18,
                                                                height: 18,
                                                              ),
                                                              6.width,
                                                              Text(
                                                                "${orderDetail?.car?.bodyType}",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                              ),
                                                            ],
                                                          ),
                                                          12.height,
                                                          Row(
                                                            children: [
                                                              SvgPicture.asset(
                                                                Assets
                                                                    .iconsCarSeatOutlined,
                                                                width: 18,
                                                                height: 18,
                                                              ),
                                                              6.width,
                                                              Text(
                                                                "${orderDetail?.car?.seat} Seats",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                              ),
                                                            ],
                                                          ),
                                                          12.height,
                                                          Row(
                                                            children: [
                                                              SvgPicture.asset(
                                                                orderDetail
                                                                            ?.car
                                                                            ?.transmission ==
                                                                        "Automatic"
                                                                    ? Assets
                                                                        .iconsAutomaticeOutlined
                                                                    : Assets
                                                                        .iconsManualGearboxOutlined,
                                                                width: 18,
                                                                height: 18,
                                                              ),
                                                              6.width,
                                                              Text(
                                                                "${orderDetail?.car?.transmission}",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                              ),
                                                            ],
                                                          )
                                                        ],
                                                      ),
                                                      12.width,
                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            children: [
                                                              SvgPicture.asset(
                                                                Assets
                                                                    .iconsPaintDropOutlined,
                                                                width: 18,
                                                                height: 18,
                                                              ),
                                                              6.width,
                                                              Text(
                                                                "${orderDetail?.car?.color}",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                              ),
                                                            ],
                                                          ),
                                                          12.height,
                                                          Row(
                                                            children: [
                                                              SvgPicture.asset(
                                                                Assets
                                                                    .iconsPistonOutlined,
                                                                width: 18,
                                                                height: 18,
                                                              ),
                                                              6.width,
                                                              Text(
                                                                "${orderDetail?.car?.cylinder} Cylinder",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                              ),
                                                            ],
                                                          ),
                                                          12.height,
                                                          Row(
                                                            children: [
                                                              SvgPicture.asset(
                                                                Assets
                                                                    .iconsGasolineOutlined,
                                                                width: 18,
                                                                height: 18,
                                                              ),
                                                              6.width,
                                                              Text(
                                                                "${orderDetail?.car?.fueltype}",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                              ),
                                                            ],
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              ),
                                  ),
                                ],
                              ),
                              12.height,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${order.carTitle}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall
                                            ?.copyWith(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                          orderDetail?.order?.bookingId == null
                                              ? "--- -- -- -- ---"
                                              : "${orderDetail?.order?.bookingId}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall),
                                    ],
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 4),
                                    decoration: BoxDecoration(
                                        color: appBlue,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Text(
                                      "${order.orderPrice.toString().toCurrencyWithPositionParams(order.currency.toString(), order.currencyPosition.toString().toUpperCase())}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: appWhite),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ),
                              12.height,
                            ],
                          );
                        }),
                    Row(
                      children: [
                        Text(
                          "Duration",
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
                    5.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: appSlate),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Delivery Date",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 12, color: appGray),
                              ),
                              2.height,
                              Text(
                                "${order.orderExtensions.isEmpty ? order.dropoffDate?.toString().toDateTimeYear() : order.orderExtensions.last.dropoffDate?.toString().toDateTimeYear()}",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                              ),
                              Text(
                                "${order.orderExtensions.isEmpty ? order.dropoffDate?.toHhMmA() : order.orderExtensions.last.dropoffDate?.toString().toHhMmA()}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 14, color: appBlack),
                              ),
                            ],
                          ),
                        ),
                        12.width,
                        const Icon(Icons.arrow_forward),
                        12.width,
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 16),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: appSlate),
                          child: Consumer<BookingExtraTimeViewModel>(
                            builder: (_, viewModel, __) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "New Delivery Date",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                            fontSize: 12, color: appGray),
                                  ),
                                  2.height,
                                  InkWell(
                                    onTap: () {
                                      showCapDatePicker(
                                          context: context,
                                          initDateTime: order.dropoffDate !=
                                                  null
                                              ? DateTime.parse(order.dropoffDate
                                                      .toString())
                                                  .add(const Duration(days: 1))
                                              : DateTime.now()
                                                  .add(const Duration(days: 1)),
                                          currentDate:
                                              viewModel.newDeliveryDate,
                                          onValueSelect: (value) {
                                            viewModel.setDeliveryDate(value);
                                          });
                                    },
                                    child: Text(
                                      viewModel.newDeliveryDate
                                          .toDateTimeYear(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      showCapTimerPicker(
                                          context: context,
                                          initDateTime:
                                              viewModel.newDeliveryDate,
                                          onValueSelect: (value) {
                                            viewModel.setDeliveryDate(value);
                                          });
                                    },
                                    child: Text(
                                      viewModel.newDeliveryDate.toHhMmA(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                              fontSize: 14, color: appBlack),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    8.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Extra Duration",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                        const ExtraIncrementalView(),
                      ],
                    ),
                    12.height,
                    const PayExtraOnlineView(),
                    6.height,
                    Row(
                      children: [
                        Text(
                          "Bill Information",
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
                    Consumer<BookingExtraTimeViewModel>(
                        builder: (_, viewModel, __) {
                      return viewModel.isLoadingPrices
                          ? const PriceDetailsShimmer()
                          : Column(
                              children: [
                                5.height,
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Amount (${viewModel.priceMode.value})",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(color: appGray),
                                    ),
                                    Text(
                                      "${viewModel.unitPricePerMode.toStringAsFixed(2)} ${order.currency}", // todo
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Duration Extra(days)",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(color: appGray),
                                    ),
                                    Text(
                                      "x${viewModel.duration}", // todo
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Extra on Rental",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(color: appGray),
                                    ),
                                    Text(
                                      "+${viewModel.extraSubTotal.toStringAsFixed(2)} ${order.currency}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(color: appBlack),
                                    ),
                                  ],
                                ),
                                10.height,
                                // Row(
                                //   mainAxisSize: MainAxisSize.max,
                                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //   crossAxisAlignment: CrossAxisAlignment.center,
                                //   children: [
                                //     Text(
                                //       "Extra on Services",
                                //       style: Theme.of(context)
                                //           .textTheme
                                //           .labelLarge
                                //           ?.copyWith(color: appGray),
                                //     ),
                                //     Text(
                                //       "+${viewModel.extraServicesTotal.toStringAsFixed(2)} ${order.currency}",
                                //       style: Theme.of(context)
                                //           .textTheme
                                //           .labelLarge
                                //           ?.copyWith(color: appBlack),
                                //     ),
                                //   ],
                                // ),
                                5.height,
                                Divider(
                                  thickness: 0.7,
                                  color: appGray.withValues(alpha: 0.4),
                                ),
                                5.height,
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Total Extra",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                              color: appGray, fontSize: 14),
                                    ),
                                    Text(
                                      "+${viewModel.extraTotal.toStringAsFixed(2)} ${order.currency}",
                                      //"${viewModel.total.to2DecimalString().toCurrencyWithPosition()}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                              color: appBlack,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                                24.height,
                              ],
                            );
                    }),

                    Consumer<PaymentMethodsViewModel>(builder: (ctx, viewModel,_){
                      //debugPrint("Select to pay -> ${viewModel.selectToPay?.name}");
                      if(viewModel.selectToPay == SelectToPay.applePay){
                        return ApplePayButton(
                            width: double.infinity,
                            height: 43,
                            cornerRadius: 6,
                            type: ApplePayButtonType.plain,
                            margin: 4.horizontalPadding,
                            style: ApplePayButtonStyle.black,
                            onPaymentResult: (data) =>  onApplePayResult(context,data),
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
                            amount: context
                                .read<BookingExtraTimeViewModel>().extraTotal.toStringAsFixed(2),
                      label: "total",
                      status: PaymentItemStatus.final_price)
                      ]);
                      }
                     return AppFilledButton(
                        onPressed: () {
                          context.showProgressDialog(
                              dialog: const WaitingDialog(
                                  status: "Submitting Request"));
                          context
                              .read<BookingExtraTimeViewModel>()
                              .submitExtraRequest()
                              .then((booking) {
                            if (context.mounted) {
                              Navigator.of(context).pop();
                              // debugPrint(
                              //     "Data received -> ${booking.toJson().toString()}");
                              context
                                  .read<BookingExtraTimeViewModel>()
                                  .submitPayment(context, booking,null)
                                  .then((v) {
                                if (context.mounted) {
                                  context
                                      .read<MyBookingsViewModel>()
                                      .orderDetailModel = null;
                                  context
                                      .read<PaymentMethodsViewModel>()
                                      .selectedMethod = null;
                                  context
                                      .read<PaymentMethodsViewModel>()
                                      .selectToPay = null;
                                  context.read<MyBookingsViewModel>().refreshOrdersList();
                                  Navigator.of(context).popAndPushNamed(
                                      BookingDetailScreen.route,
                                      arguments: {
                                        "index": 0,
                                        "orderId": context
                                            .read<BookingExtraTimeViewModel>()
                                            .order
                                            .orderId ??
                                            0,
                                        "locations": context
                                            .read<BookingExtraTimeViewModel>()
                                            .order
                                            .officeLocations
                                            ?.toJson(),
                                        "forceRefresh": true,
                                      });
                                }
                              });
                            }
                          }, onError: (e) {
                            if (context.mounted) {
                              Navigator.of(context).pop();
                              context.showSnack(
                                  message: e.toString(), backgroundColor: appRed);
                            }
                          });
                        },
                        child: Text(
                          "Pay and Confirm",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: appWhite),
                        ),
                      );
                    }),


                    40.height,
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }


  void onApplePayResult(BuildContext context,Map<String, dynamic> paymentResult) {
    // Send the resulting Apple Pay token to your server / PSP
    debugPrint("Apple payment result -> $paymentResult");

    ApplePayResponse applePayResponse =
    ApplePayResponse.fromJson(paymentResult);

    context.showProgressDialog(
        dialog: const WaitingDialog(
            status: "Submitting Request"));
    context
        .read<BookingExtraTimeViewModel>()
        .submitExtraRequest()
        .then((booking) {
      if (context.mounted) {
        Navigator.of(context).pop();
        // debugPrint(
        //     "Data received -> ${booking.toJson().toString()}");
        context
            .read<BookingExtraTimeViewModel>()
            .submitPayment(context, booking,applePayResponse.toApplePayCCAvenueRequest())
            .then((v) {
          if (context.mounted) {
            context
                .read<MyBookingsViewModel>()
                .orderDetailModel = null;
            context
                .read<PaymentMethodsViewModel>()
                .selectedMethod = null;
            context
                .read<PaymentMethodsViewModel>()
                .selectToPay = null;
            context.read<MyBookingsViewModel>().refreshOrdersList();
            Navigator.of(context).popAndPushNamed(
                BookingDetailScreen.route,
                arguments: {
                  "index": 0,
                  "orderId": context
                      .read<BookingExtraTimeViewModel>()
                      .order
                      .orderId ??
                      0,
                  "locations": context
                      .read<BookingExtraTimeViewModel>()
                      .order
                      .officeLocations
                      ?.toJson(),
                  "forceRefresh": true,
                });
          }
        });
      }
    }, onError: (e) {
      if (context.mounted) {
        Navigator.of(context).pop();
        context.showSnack(
            message: e.toString(), backgroundColor: appRed);
      }
    });

  }

  void showCapTimerPicker(
      {required BuildContext context,
      required DateTime initDateTime,
      required Function(DateTime time) onValueSelect}) {
    showModalBottomSheet(
        context: context,
        backgroundColor: appWhite,
        shape: const RoundedRectangleBorder(),
        builder: (BuildContext builder) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppBar(
                backgroundColor: appWhite,
                surfaceTintColor: appWhite,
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
                  "Select Drop Off Time",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: appBlack,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 200,
                child: CupertinoDatePicker(
                  maximumDate: initDateTime.copyWith(hour: 19, minute: 0),
                  minimumDate: initDateTime.copyWith(hour: 8, minute: 0),
                  backgroundColor: appWhite,
                  showDayOfWeek: false,
                  dateOrder: DatePickerDateOrder.dmy,
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: initDateTime,
                  onDateTimeChanged: (value) {
                    onValueSelect(value);
                  },
                ),
              ),
              8.height,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: AppFilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "Done",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: appWhite, fontWeight: FontWeight.w600),
                    )),
              ),
              45.height,
            ],
          );
        });
  }



  void showCapDatePicker(
      {required BuildContext context,
      required DateTime initDateTime,
      required DateTime currentDate,
      required Function(DateTime time) onValueSelect}) {
    showModalBottomSheet(
        context: context,
        backgroundColor: appWhite,
        shape: const RoundedRectangleBorder(),
        builder: (BuildContext builder) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppBar(
                backgroundColor: appWhite,
                surfaceTintColor: appWhite,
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
                  "Select Drop Off Date",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: appBlack,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 200,
                child: CupertinoDatePicker(
                  minimumDate: initDateTime,
                  backgroundColor: appWhite,
                  showDayOfWeek: true,
                  dateOrder: DatePickerDateOrder.dmy,
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: currentDate,
                  onDateTimeChanged: (value) {
                    onValueSelect(value);
                  },
                ),
              ),
              8.height,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: AppFilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "Done",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: appWhite, fontWeight: FontWeight.w600),
                    )),
              ),
              45.height,
            ],
          );
        });
  }
}
