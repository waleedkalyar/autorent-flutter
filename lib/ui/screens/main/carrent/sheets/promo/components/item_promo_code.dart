import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ItemPromoCode extends StatelessWidget {
  final bool isSelected;
  final Function onSelect;
  final CouponModel coupon;

  const ItemPromoCode(
      {super.key, this.isSelected = false, required this.onSelect, required this.coupon});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: appWhite,
          border: Border.all(color: appYellow, width: isSelected ? 2.1 : 0)),
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        onTap: () => onSelect(),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: const EdgeInsets.only(left: 0, right: 12),
        style: ListTileStyle.list,
        leading: CircleAvatar(
          radius: 38,
          backgroundColor: appYellow,
          child: SvgPicture.asset(
            Assets.iconsPromoFilled,
            width: 30,
            height: 30,
            colorFilter: const ColorFilter.mode(appWhite, BlendMode.srcIn),
          ),
        ),
        title: Text(
          "${coupon.title?.toUpperCase()}: ${coupon.value}${coupon.type == CouponType.PERCENTAGE ? "% OFF" : "${PreferenceManager.getInstance().getCurrentCountry().currency} OFF"}",
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Text.rich(TextSpan(children: [
          WidgetSpan(child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 2),
              constraints: const BoxConstraints(minWidth: 50, maxWidth: 80),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: appGreen, width: 1),
              ),
              child: Text("${coupon.code?.toUpperCase()}", style:  Theme.of(context).textTheme.bodySmall?.copyWith(color: appGreen),))),
          WidgetSpan(child: 8.width),
        ])),

        // Text(
        //   "${coupon.code} - ${coupon.quantity}. available - valid till 12/11/2024",
        //   style:
        //       Theme.of(context).textTheme.bodySmall?.copyWith(color: appGray),
        //   maxLines: 2,
        //   overflow: TextOverflow.ellipsis,
        // ),
        trailing: isSelected
            ? const Icon(
                Icons.check,
                size: 18,
                color: appYellow,
              )
            : null,
      ),
    );
  }
}
