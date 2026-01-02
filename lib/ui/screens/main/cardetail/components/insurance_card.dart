import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/screens/main/cardetail/sheets/insurance/insurance_details_sheet.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class InsuranceCard extends StatefulWidget {
  const InsuranceCard({super.key});

  @override
  State<InsuranceCard> createState() => _InsuranceCardState();
}

enum InsuranceType { none, basic, full }

class _InsuranceCardState extends State<InsuranceCard> {
  InsuranceType? _insuranceType = InsuranceType.none;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: appGrayLight, width: 0.7)),
      child: Card(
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
                  Text(
                    "Insurance",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => context.showMyModelBottomSheet(
                        bottomSheet: const InsuranceDetailsSheet(),
                        dismissible: true),
                    child:  Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: SvgPicture.asset(
                        Assets.iconsArrowRight,
                        width: 20,
                        height: 20,
                        colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                      ),
                    ),
                  )
                ],
              ),
              const Divider(
                thickness: 0.7,
                color: appGrayLight,
              ),
              RadioListTile<InsuranceType>(
                title: Transform(
                    transform: Matrix4.translationValues(-8, 0, 0),
                    child: Text(
                      "No Insurance",
                      style: Theme.of(context).textTheme.labelLarge,
                    )),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-8, 0, 0),
                  child: Text(
                    "If the user chooses not to include insurance, they assume full responsibility",
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: appGray,
                        ),
                  ),
                ),
                toggleable: true,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity),
                value: InsuranceType.none,
                groupValue: _insuranceType,
                secondary: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Free",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700, color: appBlue),
                    ),
                  ],
                ),
                isThreeLine: false,
                activeColor: appBlue,
                contentPadding: EdgeInsets.zero,
                onChanged: (InsuranceType? value) {
                  setState(() {
                    _insuranceType = value!;
                  });
                },
              ),
              const Divider(
                thickness: 0.7,
                color: appGrayLight,
              ),
              RadioListTile<InsuranceType>(
                title: Transform(
                    transform: Matrix4.translationValues(-8, 0, 0),
                    child: Text(
                      "Standard Coverage",
                      style: Theme.of(context).textTheme.labelLarge,
                    )),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-8, 0, 0),
                  child: Text(
                    "Basic insurance package that covers damage to the rental vehicle and this package",
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: appGray,
                        ),
                  ),
                ),
                toggleable: true,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity),
                value: InsuranceType.basic,
                groupValue: _insuranceType,
                secondary: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "AED 100",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700, color: appBlue, fontSize: 12),
                    ),
                    Text(
                      "/4 days",
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(fontWeight: FontWeight.w700, color: appGray, fontSize: 9),
                    ),
                  ],
                ),
                isThreeLine: false,
                activeColor: appBlue,
                contentPadding: EdgeInsets.zero,
                onChanged: (InsuranceType? value) {
                  setState(() {
                    _insuranceType = value!;
                  });
                },
              ),
              const Divider(
                thickness: 0.7,
                color: appGrayLight,
              ),
              RadioListTile<InsuranceType>(
                title: Transform(
                    transform: Matrix4.translationValues(-8, 0, 0),
                    child: Text(
                      "Full Protection Package",
                      style: Theme.of(context).textTheme.labelLarge,
                    )),
                subtitle: Transform(
                  transform: Matrix4.translationValues(-8, 0, 0),
                  child: Text(
                    "Comprehensive coverage that accident coverage for the rental vehicle and driver",
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: appGray,
                        ),
                  ),
                ),
                toggleable: true,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity),
                value: InsuranceType.full,
                groupValue: _insuranceType,
                secondary: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "AED 160",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700, color: appBlue, fontSize: 12),
                    ),
                    Text(
                      "/4 days",
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(fontWeight: FontWeight.w700, color: appGray, fontSize: 9),
                    ),
                  ],
                ),
                isThreeLine: false,
                activeColor: appBlue,
                contentPadding: EdgeInsets.zero,
                onChanged: (InsuranceType? value) {
                  setState(() {
                    _insuranceType = value!;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
