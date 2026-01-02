import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ItemCouponCode extends StatelessWidget {
  final bool isSelected;
  final Function onSelect;
  final CouponModel coupon;

  const ItemCouponCode(
      {super.key,
      required this.isSelected,
      required this.onSelect,
      required this.coupon});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text.rich(TextSpan(children: [
                    TextSpan(
                        text: "${coupon.title?.toUpperCase()}",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    TextSpan(
                        text: " ",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    TextSpan(
                        text:
                            "${coupon.value}${coupon.type == CouponType.PERCENTAGE ? "${AppLocalizations.of(context)?.percentSymbol}" : "${PreferenceManager.getInstance().getCurrentCountry().currency}"}",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: appBlue)),
                    TextSpan(
                        text: " ${AppLocalizations.of(context)?.discount}",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: appBlack)),
                  ])),
                ),
                Badge(
                  label: SvgPicture.asset(Assets.iconsScissor,
                      width: 18,
                      height: 18,
                      colorFilter:
                          const ColorFilter.mode(appGreen, BlendMode.srcIn)),
                  backgroundColor: appTransparent,
                  alignment: Alignment.topLeft,
                  offset: const Offset(0, -8),
                  child: DottedBorder(
                    borderType: BorderType.RRect,
                    radius: const Radius.circular(4),
                    color: appGreen,
                    strokeWidth: 1,
                    dashPattern: const [4, 2],
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      constraints:
                          const BoxConstraints(minWidth: 60, maxWidth: 80),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                       "${ coupon.code?.toUpperCase()}",
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: appGreen),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            8.height,
          coupon.description != null ?  Text(
              "${coupon.description}",
              style: Theme.of(context).textTheme.labelMedium,
            ):0.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "${AppLocalizations.of(context)?.noteYouHave} ${coupon.quantity} ${AppLocalizations.of(context)?.validCouponsTill} ${coupon.end?.toDayMonthNameYearDate()}.",
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10,
                        color: appRed,
                        fontWeight: FontWeight.normal),
                  ),
                ),
                SizedBox(
                    width: 80,
                    height: 30,
                    child: AppFilledButton(
                      color: isSelected ? appRed : appBlue,
                        child: Text(
                         isSelected ? "${AppLocalizations.of(context)?.applied}" : "${AppLocalizations.of(context)?.apply}",
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: appWhite),
                        ),
                        onPressed: () {
                         if(!isSelected) onSelect();
                        }))
              ],
            ),
          ],
        ),
      ),
    );
  }
}
