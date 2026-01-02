import 'dart:io';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/screens/main/carlist/pages/car_enquiry_screen.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class CarTile extends StatelessWidget {
  final CarResponse car;
  final int index;
  final Function onClick;

  const CarTile(
      {super.key,
      required this.car,
      required this.onClick,
      required this.index});

  @override
  Widget build(BuildContext context) {
    // debugPrint("daily price -> ${PreferenceManager.getInstance().getCurrentCountry().isDailyPriceActive}");
    // debugPrint("weekly price -> ${PreferenceManager.getInstance().getCurrentCountry().isWeeklyPriceActive}");
    // debugPrint("monthly price -> ${PreferenceManager.getInstance().getCurrentCountry().isMonthlyPriceActive}");
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: appBlueLight,
            spreadRadius: 0.4,
            blurRadius: 9,
            offset: Offset(0, 1.5), // changes position of shadow
          ),
        ],
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Material(
        elevation: 0.3,
        color: appWhite,
        borderRadius: BorderRadius.circular(8),
        child: GestureDetector(
          onTap: () {
            context.read<CarRentBookViewModel>().clearExtraServices();
            context.read<PaymentMethodsViewModel>().clearMethods();
            onClick();
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(8),
                          topLeft: Radius.circular(8)),
                      child: AppNetworkImage.network(
                          "$baseUrlWithProtocol/${car.media?.path}",
                          height: 200,
                          fit: BoxFit.cover,
                          width: double.infinity),

                      // AppNetworkImage.network(
                      //   "$baseUrlWithProtocol/${car.media?.path}",
                      //   height: 200,
                      //   width: double.infinity,
                      //   fit: BoxFit.fill,
                      // ),
                    ),
                    Positioned(
                        right: 12,
                        top: 12,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () async {
                            var url = "${car.carRentalLink}";
                            var message = PreferenceManager.getInstance()
                                    .getCurrentCountry()
                                    .shareText ??
                                "Hi, check the car available for rent.";
                            //print("Share text -> $message");
                            // print(PreferenceManager.getInstance()
                            //     .getCurrentCountry()
                            //     .shareText);
                            await Share.share("$message\n\n$url");
                          },
                          child: CircleAvatar(
                              radius: 16,
                              backgroundColor: appBlue,
                              child: SvgPicture.asset(
                                Assets.iconsShare,
                                width: 20,
                                height: 20,
                                colorFilter: const ColorFilter.mode(
                                    appWhite, BlendMode.srcIn),
                              )),
                        )),
                    Positioned(
                        right: 12,
                        bottom: 12,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () {
                            whatsapp(context, car.slug.toString());
                          },
                          child: CircleAvatar(
                              radius: 16,
                              backgroundColor: appGreen,
                              child: SvgPicture.asset(Assets.iconsWhatsapp,
                                  width: 20,
                                  height: 20,
                                  colorFilter: const ColorFilter.mode(
                                      appWhite, BlendMode.srcIn))),
                        )),
                    car.carCategory != null
                        ? Positioned(
                            left: 12,
                            top: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: appRed,
                                borderRadius: BorderRadius.circular(12),
                                //border: Border.all(color: appGreen, width: 1)
                              ),
                              child: Text(
                                "${car.carCategory}".toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                        color: appWhite,
                                        fontWeight: FontWeight.bold),
                              ),
                            ))
                        : 0.height
                  ],
                ),
                5.height,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "${car.title}",
                      //"${car.make?.toUpperCase()} ${car.model?.toUpperCase()} ${car.year}", //${car.id}
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                5.height,
                5.height,
                if (PreferenceManager.getInstance()
                    .getCurrentCountry()
                    .isOnlyOnePriceActive)
                  IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          PreferenceManager.getInstance()
                                      .getCurrentLocale()
                                      .languageCode ==
                                  "ar"
                              ? PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .priceModeOfOnlyOnePriceActive
                                  .valueAr
                              : PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .priceModeOfOnlyOnePriceActive
                                  .value,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: appBlueDark),
                        ),
                        const VerticalDivider(
                          color: appBlueLight,
                          thickness: 0.7,
                        ),
                        Text(
                          "${car.getPriceFromMode(PreferenceManager.getInstance().getCurrentCountry().priceModeOfOnlyOnePriceActive)}"
                              .toDisplayAfterVatAppliedAmount()
                              .toCurrencyWithPosition(),
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                  color: appBlue,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14),
                        ),
                        if (car
                                .getNoDiscountPriceFromMode(
                                    PreferenceManager.getInstance()
                                        .getCurrentCountry()
                                        .priceModeOfOnlyOnePriceActive)
                                ?.isNotEmpty ==
                            true)
                          const VerticalDivider(
                            color: appBlueLight,
                            thickness: 0.7,
                          ),
                        if (car
                                .getNoDiscountPriceFromMode(
                                    PreferenceManager.getInstance()
                                        .getCurrentCountry()
                                        .priceModeOfOnlyOnePriceActive)
                                ?.isNotEmpty ==
                            true)
                          Text(
                            car
                                        .getNoDiscountPriceFromMode(
                                            PreferenceManager.getInstance()
                                                .getCurrentCountry()
                                                .priceModeOfOnlyOnePriceActive)
                                        ?.isNotEmpty ==
                                    true
                                ? "${car.getNoDiscountPriceFromMode(PreferenceManager.getInstance().getCurrentCountry().priceModeOfOnlyOnePriceActive)?.toDisplayAfterVatAppliedAmount().toCurrencyWithPosition()}"
                                : "",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                    color: appRed,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    decoration: TextDecoration.lineThrough,
                                    decorationColor: appRed),
                          )
                      ],
                    ),
                  )
                else
                  IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if (PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isDailyPriceActive &&
                              car.isDailyActive)
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "${AppLocalizations.of(context)?.daily}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: appBlueDark),
                                ),
                                2.height,
                                Text(
                                  "${car.getPriceFromMode(PriceMode.DAILY)}"
                                      .toDisplayAfterVatAppliedAmount()
                                      .toCurrencyWithPosition(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                          color: appBlue,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14),
                                ),
                                car
                                            .getNoDiscountPriceFromMode(
                                                PriceMode.DAILY)
                                            ?.isNotEmpty ==
                                        true
                                    ? Text(
                                        car
                                                    .getNoDiscountPriceFromMode(
                                                        PriceMode.DAILY)
                                                    ?.isNotEmpty ==
                                                true
                                            ? "${car.getNoDiscountPriceFromMode(PriceMode.DAILY)?.toDisplayAfterVatAppliedAmount().toCurrencyWithPosition()}"
                                            : "",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                                color: appRed,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                decorationColor: appRed),
                                      )
                                    : 0.height,
                              ],
                            ),
                          if (PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isDailyPriceActive &&
                              car.isDailyActive &&
                              PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isWeeklyPriceActive &&
                              car.isWeeklyActive)
                            SvgPicture.asset(
                              Assets.iconsSeperatorVertical,
                              height: 36,
                              width: 1,
                              fit: BoxFit.fill,
                              colorFilter: const ColorFilter.mode(
                                  appBlue, BlendMode.srcIn),
                            ),
                          if (PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isWeeklyPriceActive &&
                              car.isWeeklyActive)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "${AppLocalizations.of(context)?.weekly}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: appBlueDark),
                                ),
                                2.height,
                                Text(
                                  "${car.getPriceFromMode(PriceMode.WEEKLY)}"
                                      .toDisplayAfterVatAppliedAmount()
                                      .toCurrencyWithPosition(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                          color: appBlue,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14),
                                ),
                                PreferenceManager.getInstance()
                                            .getCurrentCountry()
                                            .isSalePriceActive &&
                                        car
                                                .getNoDiscountPriceFromMode(
                                                    PriceMode.WEEKLY)
                                                ?.isNotEmpty ==
                                            true
                                    ? Text(
                                        car
                                                    .getNoDiscountPriceFromMode(
                                                        PriceMode.WEEKLY)
                                                    ?.isNotEmpty ==
                                                true
                                            ? "${car.getNoDiscountPriceFromMode(PriceMode.WEEKLY)?.toDisplayAfterVatAppliedAmount().toCurrencyWithPosition()}"
                                            : "",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                                color: appRed,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                decorationColor: appRed),
                                      )
                                    : 0.height,
                              ],
                            ),
                          if (PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isDailyPriceActive &&
                              car.isDailyActive &&
                              (!PreferenceManager.getInstance()
                                      .getCurrentCountry()
                                      .isWeeklyPriceActive ||
                                  !car.isWeeklyActive) &&
                              PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isMonthlyPriceActive &&
                              car.isMonthlyActive)
                            SvgPicture.asset(
                              Assets.iconsSeperatorVertical,
                              height: 36,
                              width: 1,
                              fit: BoxFit.fill,
                              colorFilter: const ColorFilter.mode(
                                  appBlue, BlendMode.srcIn),
                            ),
                          if (PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isWeeklyPriceActive &&
                              car.isWeeklyActive &&
                              PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isMonthlyPriceActive &&
                              car.isMonthlyActive)
                            SvgPicture.asset(
                              Assets.iconsSeperatorVertical,
                              height: 36,
                              width: 6,
                              colorFilter: const ColorFilter.mode(
                                  appBlue, BlendMode.srcIn),
                            ),
                          if (PreferenceManager.getInstance()
                                  .getCurrentCountry()
                                  .isMonthlyPriceActive &&
                              car.isMonthlyActive)
                            Column(
                              children: [
                                Text(
                                  "${AppLocalizations.of(context)?.monthly}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: appBlueDark),
                                ),
                                2.height,
                                Text(
                                  "${car.getPriceFromMode(PriceMode.MONTHLY)}"
                                      .toDisplayAfterVatAppliedAmount()
                                      .toCurrencyWithPosition(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(
                                          color: appBlue,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14),
                                ),
                                PreferenceManager.getInstance()
                                            .getCurrentCountry()
                                            .isSalePriceActive &&
                                        car
                                                .getNoDiscountPriceFromMode(
                                                    PriceMode.MONTHLY)
                                                ?.isNotEmpty ==
                                            true
                                    ? Text(
                                        car
                                                    .getNoDiscountPriceFromMode(
                                                        PriceMode.MONTHLY)
                                                    ?.isNotEmpty ==
                                                true
                                            ? "${car.getNoDiscountPriceFromMode(PriceMode.MONTHLY)?.toDisplayAfterVatAppliedAmount().toCurrencyWithPosition()}"
                                            : "",
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                                color: appRed,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                decorationColor: appRed),
                                      )
                                    : 0.height,
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                4.height,
                const Divider(
                  color: appBlueLight,
                  thickness: 0.7,
                ),
                4.height,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        customBorder: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                        onTap: () {
                          Navigator.of(context).pushNamed(
                              CarEnquiryScreen.route,
                              arguments: {"car": car.toJson()});
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                                color: appBlue10,
                                borderRadius: BorderRadius.circular(4)),
                            // color: appSlateBlue,
                            child: Text(
                              "${AppLocalizations.of(context)?.enquireNow}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                      color: appBlue,
                                      fontWeight: FontWeight.w600),
                            )),
                      ),
                      InkWell(
                        customBorder: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                        onTap: () {
                          context
                              .read<CarRentBookViewModel>()
                              .clearExtraServices();
                          context
                              .read<PaymentMethodsViewModel>()
                              .clearMethods();
                          onClick();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                              color: appBlue,
                              borderRadius: BorderRadius.circular(4)),
                          // color: appSlateBlue,
                          child: Text(
                            car.isBookEnabled
                                ? "${AppLocalizations.of(context)?.bookNow}"
                                : "${AppLocalizations.of(context)?.viewDetails}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                    color: appWhite,
                                    fontWeight: FontWeight.w600),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  whatsapp(BuildContext context, String carSlug) async {
    var contact =
        PreferenceManager.getInstance().getCurrentCountry().whatsappNumber;

    var url = "${car.carRentalLink}";
    var message =
        "${PreferenceManager.getInstance().getCurrentCountry().whatsappText}\n$url";

    var androidUrl =
        "whatsapp://send?phone=$contact&text=${Uri.encodeComponent(message)}";
    var iosUrl = "https://wa.me/$contact?text=${Uri.encodeComponent(message)}";

    try {
      if (Platform.isIOS) {
        await launchUrl(Uri.parse(iosUrl),
            mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(Uri.parse(androidUrl),
            mode: LaunchMode.externalApplication);
      }
    } on Exception {
      if (context.mounted) {
        context.showSnack(message: 'WhatsApp is not installed.');
      }
    }
  }
}
