import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_outlined_button.dart';
import 'package:autorent/ui/screens/main/booking_detail/sheets/collection_request_sheet.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class RequestForCollectionCard extends StatelessWidget {
  const RequestForCollectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      borderOnForeground: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  Assets.iconsCollected,
                  width: 24,
                  height: 24,
                  colorFilter:
                      const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
                8.width,
                Text(
                  "${AppLocalizations.of(context)?.collectionRequest}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            12.height,
            Text(
              context
                          .read<MyBookingsViewModel>()
                          .orderDetailModel
                          ?.order
                          ?.statusName ==
                      "Collection Requested"
                  ? "${AppLocalizations.of(context)?.collectionAlreadyRequestedMsg}"
                  : "${AppLocalizations.of(context)?.requestForCollectionMsg}",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, fontSize: 12),
            ),
            4.height,
            context
                        .read<MyBookingsViewModel>()
                        .orderDetailModel
                        ?.order
                        ?.statusName ==
                    "Collection Requested"
                ? 0.height
                : AppOutlinedButton(
                    color: appBlue,
                    borderStroke: 1.5,
                    onPressed: () {
                      context.showMyModelBottomSheet(
                          bottomSheet: const CollectionRequestSheet(),
                          useSafeArea: true,
                          dismissible: true);
                    },
                    child: Text(
                      "${AppLocalizations.of(context)?.requestForCollection}",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: appBlue, fontWeight: FontWeight.w700),
                    )),
          ],
        ),
      ),
    );
  }
}
