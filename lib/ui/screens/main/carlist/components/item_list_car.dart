import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ItemListCar extends StatelessWidget {
  final Function onItemClick;
  final int index;
  final CarResponse car;
  final PriceMode priceMode;

  const ItemListCar(
      {super.key,
      required this.index,
      required this.onItemClick,
      required this.car,
      required this.priceMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
      child: Card(
        color: appSlateBlue,
        elevation: 0.01,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: InkWell(
          customBorder:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onTap: () {
            onItemClick();
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: "car_name_text_$index",
                  child: Text(
                    "${car.title}",
                    //"${car.make?.toUpperCase()} ${car.model?.toUpperCase()} ${car.year}", //${car.id}
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Hero(
                      tag: "car_image_view_$index",
                      child: ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(6)),
                        child: Image.network(
                          "$baseUrlWithProtocol${car.media?.path}",
                          height: 100,
                          width: 100,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    12.width,
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        Assets.iconsCarOutlined,
                                        width: 18,
                                        height: 18,
                                      ),
                                      6.width,
                                      Text(
                                        "${car.bodytype}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                  12.height,
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        Assets.iconsCarSeatOutlined,
                                        width: 18,
                                        height: 18,
                                      ),
                                      6.width,
                                      Text(
                                        "${car.seat} Seats",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                  12.height,
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        car.transmission == "Automatic"
                                            ? Assets.iconsAutomaticeOutlined
                                            : Assets.iconsManualGearboxOutlined,
                                        width: 18,
                                        height: 18,
                                      ),
                                      6.width,
                                      Text(
                                        "${car.transmission}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              12.width,
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        Assets.iconsPaintDropOutlined,
                                        width: 18,
                                        height: 18,
                                      ),
                                      6.width,
                                      Text(
                                        "${car.color}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                  12.height,
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        Assets.iconsPistonOutlined,
                                        width: 18,
                                        height: 18,
                                      ),
                                      6.width,
                                      Text(
                                        "${car.cylinder} Cylinder",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                  12.height,
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        Assets.iconsGasolineOutlined,
                                        width: 18,
                                        height: 18,
                                      ),
                                      6.width,
                                      Text(
                                        "${car.fueltype}",
                                        style: Theme.of(context)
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
                5.height,
                const Divider(
                  color: appBlueLight,
                  thickness: 0.7,
                ),
                5.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                        text: TextSpan(children: [
                      TextSpan(
                          text: "From ",
                          style: Theme.of(context).textTheme.bodyMedium),
                      TextSpan(
                          text: "${car.getPriceFromMode(priceMode)}"
                              .toCurrencyWithPosition(),
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: appBlue)),
                      TextSpan(
                          text: " ${priceMode.per}",
                          style: Theme.of(context).textTheme.bodyMedium),
                    ])),
                    RichText(
                        text: TextSpan(children: [
                      TextSpan(
                        text: car.getNoDiscountPriceFromMode(priceMode)
                                    ?.isNotEmpty ==
                                true
                            ? "${car.getNoDiscountPriceFromMode(priceMode)?.toCurrencyWithPosition()}"
                            : "",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            decoration: TextDecoration.lineThrough,
                            fontWeight: FontWeight.w700),
                      ),
                      WidgetSpan(child: 5.width),
                      WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: car
                                  .getNoDiscountPriceFromMode(priceMode)!
                                  .isNotEmpty
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: const BoxDecoration(
                                      color: appRed,
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(8),
                                          topRight: Radius.circular(8),
                                          bottomLeft: Radius.circular(8))),
                                  child: Text(
                                      car.getPercentageDiscount(priceMode)!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: appWhite)),
                                )
                              : 0.height),
                    ])),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
