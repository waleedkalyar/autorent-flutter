import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppLogoutDialog extends StatelessWidget {
  final Function onLogout;
  const AppLogoutDialog({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12), color: appWhite),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              12.height,
              CircleAvatar(
                backgroundColor: appRed,
                radius: 40,
                child: SvgPicture.asset(
                  Assets.iconsLogoutSquare,
                  width: 50,
                  height: 50,
                  colorFilter:
                  const ColorFilter.mode(appWhite, BlendMode.srcIn),
                ),
              ),
              20.height,
              Text(
                "${AppLocalizations.of(context)?.confirmSignOut}",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              6.height,
              Text(
                "${AppLocalizations.of(context)?.signOutMsg}",
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: appGray),
                textAlign: TextAlign.center,
              ),
              36.height,
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AppFilledButton(
                        color: appBlue,
                        elevation: 0,
                        child: Text(
                          "${AppLocalizations.of(context)?.close}",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: appWhite),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        }),
                  ),
                  12.width,
                  Expanded(
                    child: AppFilledButton(
                        elevation: 0,
                        color: appRed,
                        child: Text(
                          "${AppLocalizations.of(context)?.logout}",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: appWhite),
                        ),
                        onPressed: () {
                          onLogout();
                          Navigator.of(context).pop();
                          // Navigator.of(context).pop();
                        }),
                  )
                ],
              ),
              24.height,
            ],
          ),
        ),
      ],
    );
  }


}


