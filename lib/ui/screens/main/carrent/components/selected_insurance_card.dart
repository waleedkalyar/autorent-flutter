
import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class SelectedInsuranceCard extends StatelessWidget {
  final bool showEdit;

  const SelectedInsuranceCard({super.key, this.showEdit = true});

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
                      "Insurance",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
               showEdit ? SvgPicture.asset(
                  Assets.iconsEditOutlined,
                  colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                  height: 20,
                  width: 20,
                ) : 0.height
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            CheckboxListTile(
              title: Transform(
                  transform: Matrix4.translationValues(-8, 0, 0),
                  child: Text(
                    "Standard Coverage",
                    style: Theme.of(context).textTheme.labelLarge,
                  )),
              subtitle: Transform(
                transform: Matrix4.translationValues(-8, 0, 0),
                child: Text(
                  "Basic Insurance package that will covers damage to the rental vehicle and driver.",
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: appGray,
                      ),
                ),
              ),
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                  vertical: VisualDensity.minimumDensity),
              value: true,
              checkboxShape: const CircleBorder(),
              secondary: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "100 AED",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  Text(
                    "/ 4 days",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontWeight: FontWeight.w500, fontSize: 8),
                  ),
                ],
              ),
              isThreeLine: false,
              activeColor: appBlue,
              contentPadding: EdgeInsets.zero,
              onChanged: (b) {},
            ),
          ],
        ),
      ),
    );
  }
}
