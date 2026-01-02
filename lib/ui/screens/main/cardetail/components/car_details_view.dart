import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/label_chips.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class CarDetailsView extends StatelessWidget {
  final CarDetail car;
  final bool showAttributes;

  const CarDetailsView(
      {super.key, required this.car, this.showAttributes = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        5.height,
        Text(
          "${AppLocalizations.of(context)?.description}",
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        2.height,
        Text(
          "${car.summary}",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 12, color: appGray),
        ),
        8.height,
        showAttributes
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  (car.carattributesAttr?.features != null &&
                          car.carattributesAttr!.features!.isNotEmpty)
                      ? Text(
                    "${AppLocalizations.of(context)?.features}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                        )
                      : 0.height,
                  (car.carattributesAttr?.features != null &&
                      car.carattributesAttr!.features!.isNotEmpty)? 4.height : 0.height,
                  (car.carattributesAttr?.features != null &&
                          car.carattributesAttr!.features!.isNotEmpty)
                      ? LabelChips(
                    color: appBlue,
                          labels: car.carattributesAttr?.features
                                  ?.map((feature) => feature.title.toString())
                                  .toList() ??
                              [],

                        )
                      : 0.height,
                  (car.carattributesAttr?.features != null &&
                          car.carattributesAttr!.features!.isNotEmpty)
                      ? 12.height
                      : 0.height,
                  // (car.carattributesAttr?.generals != null &&
                  //         car.carattributesAttr!.generals!.isNotEmpty)
                  //     ? Text(
                  //         "General",
                  //         style: Theme.of(context)
                  //             .textTheme
                  //             .headlineSmall
                  //             ?.copyWith(
                  //                 fontSize: 14, fontWeight: FontWeight.w600),
                  //       )
                  //     : 0.height,
                  // (car.carattributesAttr?.generals != null &&
                  //         car.carattributesAttr!.generals!.isNotEmpty)
                  //     ? LabelChips(
                  //   color: appBlack,
                  //         labels: car.carattributesAttr?.generals
                  //                 ?.map((feature) => feature.title.toString())
                  //                 .toList() ??
                  //             [],
                  //       )
                  //     : 0.height,
                  // (car.carattributesAttr?.generals != null &&
                  //         car.carattributesAttr!.generals!.isNotEmpty)
                  //     ? 12.height
                  //     : 0.height,
                  // (car.carattributesAttr?.specifications != null &&
                  //         car.carattributesAttr!.specifications!.isNotEmpty)
                  //     ? Text(
                  //         "Specifications",
                  //         style: Theme.of(context)
                  //             .textTheme
                  //             .headlineSmall
                  //             ?.copyWith(
                  //                 fontSize: 14, fontWeight: FontWeight.w600),
                  //       )
                  //     : 0.height,
                  // (car.carattributesAttr?.specifications != null &&
                  //         car.carattributesAttr!.specifications!.isNotEmpty)
                  //     ? LabelChips(
                  //   color: appGrayDark,
                  //         labels: car.carattributesAttr?.specifications
                  //                 ?.map((feature) => feature.title.toString())
                  //                 .toList() ??
                  //             [],
                  //       )
                  //     : 0.height,
                  // (car.carattributesAttr?.specifications != null &&
                  //         car.carattributesAttr!.specifications!.isNotEmpty)
                  //     ? 8.height
                  //     : 0.height,
                ],
              )
            : 0.height,
      ],
    );
  }
}
