import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CarPropertiesView extends StatelessWidget {
  final CarDetail car;
  const CarPropertiesView({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.2,
      color: appSlateBlue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 12),
        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.start,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: appBlue10
                        ),
                        child: SvgPicture.asset(
                          Assets
                              .iconsCarOutlined,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      6.width,
                      Flexible(
                        child: Text(
                          "${car.bodytype}",
                          overflow: TextOverflow.ellipsis,
                          style:
                          Theme.of(context)
                              .textTheme
                              .bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  12.height,
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: appBlue10
                        ),
                        child: SvgPicture.asset(
                          Assets
                              .iconsCarSeatOutlined,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      6.width,
                      Text(
                        "${car.seat} Seats",
                        style:
                        Theme.of(context)
                            .textTheme
                            .bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            12.width,
            Expanded(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.start,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: appBlue10
                        ),
                        child: SvgPicture.asset(
                          Assets
                              .iconsPaintDropOutlined,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      6.width,
                      Flexible(
                        child: Text(
                          "${car.color}",
                         overflow: TextOverflow.ellipsis,
                          style:
                          Theme.of(context)
                              .textTheme
                              .bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  12.height,
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: appBlue10
                        ),
                        child: SvgPicture.asset(
                          Assets
                              .iconsPistonOutlined,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      6.width,
                      Text(
                        "${car.cylinder} Cylinder",
                        style:
                        Theme.of(context)
                            .textTheme
                            .bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            12.width,
            Expanded(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.start,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: appBlue10
                        ),
                        child: SvgPicture.asset(
                          car.transmission ==
                              "Automatic"
                              ? Assets
                              .iconsAutomaticeOutlined
                              : Assets
                              .iconsManualGearboxOutlined,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      6.width,
                      Text(
                        "${car.transmission}",
                        style:
                        Theme.of(context)
                            .textTheme
                            .bodyMedium,
                      ),
                    ],
                  ),
                  12.height,
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            color: appBlue10
                        ),
                        child: SvgPicture.asset(
                          Assets
                              .iconsGasolineOutlined,
                          width: 18,
                          height: 18,
                          colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      6.width,
                      Text(
                        "${car.fueltype}",
                        style:
                        Theme.of(context)
                            .textTheme
                            .bodyMedium,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
