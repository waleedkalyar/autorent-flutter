import 'dart:io';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';





class SelectToPaySheet extends StatelessWidget {
 final Function(SelectToPay pay) onSelect;
  const SelectToPaySheet({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 16.allPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Container(
              width: 80,
              height: 4,
              decoration: BoxDecoration(
                  color: appGrayLight, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          12.height,
          Align(
            alignment: AlignmentDirectional.center,
            child: Text(
              "${AppLocalizations.of(context)?.selectToPay}",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
            ),
          ),
          8.height,
          const Divider(
            thickness: 0.7,
            color: appGrayLight,
          ),
          Column(
            children: [
              ListTile(
                onTap: () => onSelect(SelectToPay.card),
                //AppLocalizations.supportedLocales[index]
                leading: SvgPicture.asset(
                  Assets.iconsPaymentCard,
                  width: 28,
                  height: 22,
                  fit: BoxFit.fill,
                  colorFilter:
                      const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
                title: Text(
                  "Pay by Your Card",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ),
            const Divider(height: 0.7,color: appGrayLight,),
            Platform.isIOS?  ListTile(
              onTap: () => onSelect(SelectToPay.applePay),
                leading: Container(
                  width: 28,
                  height: 22,
                  padding: 1.allPadding,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: appBlack, width: 1)),
                  child: SvgPicture.asset(
                    Assets.iconsApplePay,
                    width: 28,
                    height: 20,
                    colorFilter:
                    const ColorFilter.mode(appBlack, BlendMode.srcIn),
                  ),
                ),
                title: Text(
                  "Pay By Apple",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ) : Platform.isAndroid? ListTile(
              onTap: () => onSelect(SelectToPay.googlePay),
              leading: Container(
                width: 28,
                height: 22,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: appBlack, width: 1)),
                child: SvgPicture.asset(
                  Assets.iconsGooglePay,
                  width: 28,
                  height: 20,
                  colorFilter:
                  const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
              ),
              title: Text(
                "Pay by Google Pay",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
              ),
            ) : 0.height,
            ],
          )
        ],
      ),
    );
  }
}
