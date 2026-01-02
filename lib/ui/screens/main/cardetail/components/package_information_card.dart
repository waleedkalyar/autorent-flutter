

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/intro/legal/legal_info_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PackageInformationCard extends StatefulWidget {
  const PackageInformationCard({super.key});

  @override
  State<PackageInformationCard> createState() => _PackageInformationCardState();
}

class _PackageInformationCardState extends State<PackageInformationCard> {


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
                    "${AppLocalizations.of(context)?.legalInformation}",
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

              InkWell(
                onTap: () =>  Navigator.of(context).pushNamed(
                    LegalInfoScreen.route,
                    arguments: {
                      "slug": "terms-and-conditions",
                      "url": PreferenceManager.getInstance().getCurrentCountry().termsConditionLink.toString()
                    }),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Text(
                      "${AppLocalizations.of(context)?.termsAndConditions}",
                      style: Theme.of(context).textTheme.labelLarge,),
                    3.height,
                    Text(
                      "${AppLocalizations.of(context)?.carRentalTermsConditions}",
                      maxLines: 2,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: appGray,
                      ),
                    ),
                  ],),
                    SvgPicture.asset(Assets.iconsArrowRight, width: 20, height: 20, colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),),
                ],),
              ),
              const Divider(
                thickness: 0.7,
                color: appGrayLight,
              ),
              InkWell(
                onTap: () =>  Navigator.of(context).pushNamed(
                    LegalInfoScreen.route,
                    arguments: {
                      "slug": "privacy-policy",
                      "url": PreferenceManager.getInstance().getCurrentCountry().privacyPolicyLink.toString()
                    }),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${AppLocalizations.of(context)?.privacyPolicy}",
                          style: Theme.of(context).textTheme.labelLarge,),
                        3.height,
                        Text(
                          "${AppLocalizations.of(context)?.autorentPrivacyPolicy}",
                          maxLines: 2,
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            color: appGray,
                          ),
                        ),
                      ],),
                     SvgPicture.asset(Assets.iconsArrowRight, width: 20, height: 20, colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),),
                  ],),
              ),
              // const Divider(
              //   thickness: 0.7,
              //   color: appGrayLight,
              // ),
              // Row(
              //   mainAxisSize: MainAxisSize.max,
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     Column(
              //       mainAxisAlignment: MainAxisAlignment.start,
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text(
              //           "Cancellation and Refund Policy",
              //           style: Theme.of(context).textTheme.labelLarge,),
              //         3.height,
              //         Text(
              //           "Free Cancellation and refund",
              //           maxLines: 2,
              //           softWrap: true,
              //           overflow: TextOverflow.ellipsis,
              //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
              //             fontSize: 11,
              //             color: appGray,
              //           ),
              //         ),
              //       ],),
              //     SvgPicture.asset(Assets.iconsArrowRight, width: 20, height: 20, colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),),
              //   ],),
              // const Divider(
              //   thickness: 0.7,
              //   color: appGrayLight,
              // ),
              // Row(
              //   mainAxisSize: MainAxisSize.max,
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   crossAxisAlignment: CrossAxisAlignment.center,
              //   children: [
              //     Column(
              //       mainAxisAlignment: MainAxisAlignment.start,
              //       crossAxisAlignment: CrossAxisAlignment.start,
              //       children: [
              //         Text(
              //           "Confirmation Policy",
              //           style: Theme.of(context).textTheme.labelLarge,),
              //         3.height,
              //         Text(
              //           "Instant Confirmation",
              //           maxLines: 2,
              //           softWrap: true,
              //           overflow: TextOverflow.ellipsis,
              //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
              //             fontSize: 11,
              //             color: appGray,
              //           ),
              //         ),
              //       ],),
              //     SvgPicture.asset(Assets.iconsArrowRight, width: 20, height: 20, colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),),
              //   ],),

            ],
          ),
        ),
      ),
    );
  }
}
