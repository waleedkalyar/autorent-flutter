import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/dialogs/app_verify_email_dialog.dart';
import 'package:autorent/ui/screens/auth/login/login_screen.dart';
import 'package:autorent/ui/screens/main/cardetail/components/car_details_view.dart';
import 'package:autorent/ui/screens/main/cardetail/components/car_price_tab_view.dart';
import 'package:autorent/ui/screens/main/cardetail/components/car_properties_view.dart';
import 'package:autorent/ui/screens/main/cardetail/components/detail_images_slider.dart';
import 'package:autorent/ui/screens/main/cardetail/components/extra_services_card.dart';
import 'package:autorent/ui/screens/main/cardetail/components/package_information_card.dart';
import 'package:autorent/ui/screens/main/cardetail/shimmer/car_detail_shimmer_view.dart';
import 'package:autorent/ui/screens/main/cardetail/vm/car_detail_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/car_rent_book_screen.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/vm/promo_codes_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/screens/main/home/screens/services/corporate_lease_screen.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/edit/profile_edit_details_screen.dart';
import 'package:autorent/ui/screens/main/search/components/search_card_view.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:dart_scope_functions/dart_scope_functions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CarDetailScreen extends StatelessWidget {
  static const String route = "car-detail";

  const CarDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, Object>;
    var listCar =
        CarResponse.fromJson(arguments["car"] as Map<String, dynamic>);
    PriceMode priceMode =
        PriceMode.fromValue(arguments["priceMode"].toString());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CarDetailViewModel>().let((detailVM) {
        // print("price mode set");
        detailVM.setInitPriceMode(priceMode);
        detailVM.getCarDetails(listCar.slug ?? "");
      });


      // context.read<CarRentBookViewModel>().let((vm) {
      //   // vm.setPriceMode(priceMode);
      //   // vm.clearExtraServices();
      // });
    });

    //var url = arguments["carUrl"].toString();
    return Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
          bottom: false,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: const BoxDecoration(color: appWhite),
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
                          "${AppLocalizations.of(context)?.rentalDetails}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  color: appBlack,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20),
                        ),
                        InkWell(
                          onTap: () => context.showMyTopModelBottomSheet(
                              bottomSheet: SearchCardView(
                                  dateModeOnly: true,
                                  activeModes: context.read<CarDetailViewModel>().getActiveModes(),
                                  onSearchClick: (start, end) {
                                    context
                                        .read<AppViewModel>()
                                        .setStartEndDates(start, end);
                                    context
                                        .read<CarRentBookViewModel>()
                                        .setStartEndDates(start, end);
                                  }),
                              dismissible: true),
                          child: Row(
                            children: [
                              ValueListenableBuilder<DateTimeRange>(
                                valueListenable: context
                                    .read<AppViewModel>()
                                    .dateRangeNotifier,
                                builder: (_, dateRange, __) {
                                  return Text(
                                    "${dateRange.start.toTime12MonthNameDate()} - ${dateRange.end.toTime12MonthNameDate()}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(fontSize: 12),
                                  );
                                },
                              ),
                              4.width,
                              const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 16,
                                color: appBlack,
                              ),
                            ],
                          ),
                        )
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
              Consumer<CarDetailViewModel>(
                builder: (_, viewModel, __) {
                  if (viewModel.isLoadingDetails) {
                    return const CarDetailShimmerView(); //LoadingView();
                  } else {
                    if (viewModel.carDetails == null) {
                      // print("error -> ${snapshots.error}");
                      return const NoDataView();
                    } else {
                      CarDetail car = viewModel.carDetails!;
                      context.read<CarRentBookViewModel>().setCarSelected(car);
                      return Expanded(
                        child: RefreshIndicator(
                          backgroundColor: appBlue,
                          color: appWhite,
                          onRefresh: () async {
                            await context
                                .read<CarDetailViewModel>()
                                .getCarDetails(listCar.slug ?? "");
                          },
                          child: Column(
                            children: [
                              Expanded(
                                  child: SingleChildScrollView(
                                physics: const ClampingScrollPhysics(),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    DetailImagesSlider(
                                      media: car.media ?? [],
                                      heroTag:
                                          "", //"car_image_view_${arguments["index"]}",
                                    ),
                                    16.height,
                                    // const Divider(
                                    //   thickness: 0.9,
                                    //   color: appGrayLight,
                                    // ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Hero(
                                              tag:
                                                  "car_name_text_${arguments["index"]}",
                                              child: Text(
                                                "${car.title}",
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                                softWrap: true,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineSmall
                                                    ?.copyWith(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w600),
                                              ),
                                            ),
                                          ),
                                          car.carCategory != null
                                              ? Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 8,
                                                      vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: appRed,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    //border: Border.all(color: appGreen, width: 1)
                                                  ),
                                                  child: Text(
                                                    "${car.carCategory}"
                                                        .toUpperCase(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .labelMedium
                                                        ?.copyWith(
                                                            color: appWhite,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ),
                                                )
                                              : 0.height
                                        ],
                                      ),
                                    ),
                                    8.height,

                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CarPriceTabView(
                                            car: car,
                                            mode: priceMode,
                                          ),
                                          12.height,
                                          CarPropertiesView(car: car),
                                          5.height,
                                          // const PickupDropoffView(),
                                          CarDetailsView(car: car),
                                          12.height,
                                          // const InsuranceCard(),
                                          // 12.height,
                                          car.rentalAdditional != null &&
                                                  car.rentalAdditional
                                                          ?.isNotEmpty ==
                                                      true
                                              ? ExtraServicesCard(
                                                  car: car,
                                                  mode: priceMode,
                                                )
                                              : 0.height,
                                          car.rentalAdditional != null &&
                                                  car.rentalAdditional
                                                          ?.isNotEmpty ==
                                                      true
                                              ? 12.height
                                              : 0.height,
                                          const PackageInformationCard(),
                                          viewModel.isNeedToShowBookingNote()
                                              ? 12.height
                                              : 0.height,
                                          viewModel.isNeedToShowBookingNote()
                                              ? Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 8,
                                                      vertical: 2),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    color: appYellow.withValues(
                                                        alpha: 0.04),
                                                    border: Border.all(
                                                        color: appYellow,
                                                        width: 1.5),
                                                  ),
                                                  child: Html(
                                                    data:
                                                        "${viewModel.getBookingNote()}",
                                                    shrinkWrap: true,
                                                    style: {
                                                      "*": Style(
                                                        color: appYellow,
                                                        fontSize: FontSize(11.0),
                                                        fontWeight: FontWeight.w600
                                                        //fontFamily: GoogleFonts.openSans().fontFamily.toString(),
                                                      ),
                                                    },
                                                  ),
                                                  // child: Text(
                                                  //   "${viewModel.getBookingNote()}",
                                                  //   style: Theme.of(context)
                                                  //       .textTheme
                                                  //       .labelMedium
                                                  //       ?.copyWith(
                                                  //           color: appYellow,
                                                  //           fontWeight:
                                                  //               FontWeight
                                                  //                   .w600),
                                                  // ),
                                                )
                                              : 0.height,
                                          12.height,
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                              Material(
                                elevation: 2,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8))),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: appWhite,
                                    borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8)),
                                    boxShadow: [
                                      BoxShadow(
                                        color: appGray.withOpacity(0.1),
                                        spreadRadius: 1.3,
                                        blurRadius: 6,
                                        offset: const Offset(0,
                                            -3), // changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      8.height,
                                      Selector<CarDetailViewModel, PriceMode?>(
                                        builder: (_, PriceMode? priceMod, __) {
                                          return Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Consumer2<CarRentBookViewModel,
                                                      AppViewModel>(
                                                  builder: (context, bookVm,
                                                      appVm, _) {
                                                // debugPrint("Extra services total -> ${bookVm.extraServicesTotal}");
                                                return Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Text.rich(TextSpan(
                                                        children: [
                                                          TextSpan(
                                                              text: "${AppLocalizations.of(context)?.total}",
                                                              style: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .headlineSmall
                                                                  ?.copyWith(
                                                                      fontSize:
                                                                          14,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600)),
                                                          const TextSpan(text: '\u00A0\u00A0'),
                                                          // WidgetSpan(
                                                          //     child: 6.width),
                                                          WidgetSpan(
                                                              child: Container(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          4,
                                                                      vertical:
                                                                          2),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color:
                                                                        appRed,
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .circular(4),
                                                                  ),
                                                                  child: Text(
                                                                      "${appVm.duration} ${appVm.duration == 1 ? "${AppLocalizations.of(context)?.day}" : "${AppLocalizations.of(context)?.days}"}",
                                                                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                                                          fontSize:
                                                                              12,
                                                                          color:
                                                                              appWhite,
                                                                          fontWeight:
                                                                              FontWeight.w600)))),
                                                        ])),
                                                    Text(
                                                        "${(calculateTotalPrice(appVm.duration, appVm.priceMode, double.parse(car.getPriceFromMode(appVm.priceMode) ?? "0")) + bookVm.extraServicesTotal).toString()
                                                            .toDisplayAfterVatAppliedAmount()
                                                            .toCurrencyWithPosition()}",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .headlineSmall
                                                            ?.copyWith(
                                                                fontSize: 20,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600)),
                                                  ],
                                                );
                                              }),
                                              16.width,
                                              Expanded(
                                                child: AppFilledButton(
                                                    child: Text(
                                                      car.isBookEnabled
                                                          ? "${AppLocalizations.of(context)?.continue_cap}"
                                                          : "${AppLocalizations.of(context)?.enquireNow}",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .labelLarge
                                                          ?.copyWith(
                                                              color: appWhite),
                                                    ),
                                                    onPressed: () {
                                                      if (!car.isBookEnabled) {
                                                        Navigator.of(context)
                                                            .pushNamed(
                                                                CorporateLeaseScreen
                                                                    .route);
                                                        return;
                                                      }
                                                      var carRentViewModel =
                                                          context.read<
                                                              CarRentBookViewModel>();
                                                      context
                                                          .read<
                                                              PromoCodesViewModel>()
                                                          .clearCoupon();
                                                      carRentViewModel
                                                          .setCarSelected(car);
                                                      // carRentViewModel
                                                      //     .setPriceMode(context
                                                      //             .read<
                                                      //                 CarDetailViewModel>()
                                                      //             .priceMode ??
                                                      //         priceMode);
                                                      if (context
                                                          .read<
                                                              CarDetailViewModel>()
                                                          .isLoggedIn()) {
                                                        if (context
                                                            .read<
                                                                CarDetailViewModel>()
                                                            .isVerifiedEmail()) {
                                                          if (viewModel
                                                              .isDocumentsVerified()) {
                                                            Navigator.of(
                                                                    context)
                                                                .pushNamed(
                                                                    CarRentBookScreen
                                                                        .route);
                                                          } else {
                                                            context
                                                                .showAppDialog(
                                                                    dismisable:
                                                                        true,
                                                                    dialog:
                                                                        AppSuccessDialog(
                                                                      assetIcon:
                                                                          Assets
                                                                              .iconsUploadFiles,
                                                                      iconColor:
                                                                          appWhite,
                                                                      iconCircleColor:
                                                                          appYellow,
                                                                      title:
                                                                          "${AppLocalizations.of(context)?.uploadYourDocs}",
                                                                      message:
                                                                          "${AppLocalizations.of(context)?.uploadYourDocsMsg}",
                                                                      buttonText:
                                                                          "${AppLocalizations.of(context)?.uploadDocs}",
                                                                      onButtonClick:
                                                                          () {
                                                                        Navigator.of(context)
                                                                            .pushNamed(ProfileEditDetailsScreen.route);
                                                                      },
                                                                    ));
                                                          }
                                                        } else {
                                                          context.showAppDialog(
                                                              dialog:
                                                                  const AppVerifyEmailDialog());
                                                        }
                                                      } else {
                                                        Navigator.of(context)
                                                            .pushNamed(
                                                                LoginScreen
                                                                    .route);
                                                      }
                                                    }),
                                              )
                                            ],
                                          );
                                        },
                                        selector: (_, vm) => vm.priceMode,
                                      ),
                                      32.height,
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          )),
    );
  }

  double calculateTotalPrice(
      int duration, PriceMode priceMode, double carPrice) {
    //debugPrint("Car Price mode is -> ${priceMode.name}");
    if (duration < 7) {
      //debugPrint("Car Price mode is -> ${priceMode.name}");
      double perDayPrice = carPrice;
      return perDayPrice * duration;
    } else if (duration >= 7 && duration < 30 && PreferenceManager.getInstance().getCurrentCountry().isWeeklyPriceActive) {
     // debugPrint("Car Price mode is -> ${priceMode.name}");
      double perWeekPrice = carPrice;
      //  debugPrint("per week price is -> $perWeekPrice");
      double perDayPrice = perWeekPrice / 7;
      return perDayPrice * duration;
    } else if(duration >= 30 && PreferenceManager.getInstance().getCurrentCountry().isMonthlyPriceActive) {
     // debugPrint("Car Price mode is -> ${priceMode.name}");
      double perMonthPrice = carPrice;
      double perDayPrice = perMonthPrice / 30;
      return perDayPrice * duration;
    } else {
     // debugPrint("Car Price mode is -> going to default daily with duration of $duration");
      double perDayPrice = carPrice;
      return perDayPrice * duration;
    }
  }


}
