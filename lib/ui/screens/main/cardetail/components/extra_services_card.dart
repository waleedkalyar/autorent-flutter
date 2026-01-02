import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/cardetail/vm/car_detail_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'extra_service_item.dart';

class ExtraServicesCard extends StatelessWidget {
  final CarDetail car;
  final PriceMode mode;

  const ExtraServicesCard({super.key, required this.car, required this.mode});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: appGrayLight, width: 0.7)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.extraServices}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  color: appTransparent,
                )
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            Selector2<CarDetailViewModel, CarRentBookViewModel,
                (PriceMode?, double)>(
              selector: (_, carVm, bookingVm) =>
                  (carVm.priceMode, bookingVm.extraServicesTotal),
              builder: (_, data, __) {
                final priceMode = data.$1;
                 final selectedCount = data.$2;
                final selectedExtras = context.watch<CarRentBookViewModel>().extraServices;
                final filteredList = car.getFilteredDisplayableRentalAdditional(selectedExtras)!;

                debugPrint("selectedCount: count change detected: -> $selectedCount");
                return ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (c, index) {
                      return ExtraServiceItem(
                        extraService:  filteredList[index],
                        mode: priceMode ?? mode,
                      );
                    },
                    separatorBuilder: (ctz, index) {
                      return
                        //car.rentalAdditional![index].isHideByDefault && !context.read<CarRentBookViewModel>().isAlreadyHaveExtraService(car.rentalAdditional![index])
                          //? const SizedBox.shrink()
                      //    :
                      const Divider(
                              thickness: 0.7,
                              color: appGrayLight,
                            );
                    },
                    itemCount: filteredList.length);
              },
            ),
          ],
        ),
      ),
    );
  }
}
