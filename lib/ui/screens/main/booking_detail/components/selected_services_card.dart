import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SelectedServicesCard extends StatelessWidget {
  final List<AdditionalCharges> extras;
  final String currency;
  final String currencyPosition;
  final String priceMode;

  const SelectedServicesCard(
      {super.key, required this.extras, required this.currency, required this.currencyPosition, required this.priceMode,});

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
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      Assets.iconsSheildOutline,
                      width: 24,
                      height: 20,
                      fit: BoxFit.fitWidth,
                    ),
                    5.width,
                    Text(
                      "${AppLocalizations.of(context)?.services}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (ctx, index) {
                return Theme(
                  data: ThemeData(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                  ),
                  child: CheckboxListTile(
                    title: Transform(
                        transform: Matrix4.translationValues(-8, 0, 0),
                        child: Text(
                          "${extras[index].title}",
                          style: Theme.of(context).textTheme.labelLarge,
                        )),
                    subtitle: extras[index].description!= null ? Transform(
                      transform: Matrix4.translationValues(-8, 0, 0),
                      child: Text(
                        "${extras[index].description}",
                        maxLines: 2,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              color: appGray,
                            ),
                      ),
                    ):null,
                    dense: true,
                    controlAffinity: ListTileControlAffinity.leading,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: const VisualDensity(
                        horizontal: VisualDensity.minimumDensity,
                        vertical: VisualDensity.minimumDensity),
                    value: true,
                    checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    secondary: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                         "${extras[index].price?.toCurrencyWithPositionParams(currency,currencyPosition)}",
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700, fontSize: 12, color: appBlue),
                        ),
                        Text(
                        PreferenceManager.getInstance().getCurrentLocale().languageCode == "ar" ? PriceMode.fromValue(priceMode).perAr :  PriceMode.fromValue(priceMode).per,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w500, fontSize: 8),
                        ),
                      ],
                    ),
                    isThreeLine: false,
                    activeColor: appBlue,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (b) {},
                  ),
                );
              },
              itemCount: extras.length,
            ),
          ],
        ),
      ),
    );
  }
}
