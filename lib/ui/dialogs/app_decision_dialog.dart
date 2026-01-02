import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_outlined_button.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppDecisionDialog extends StatelessWidget {
  final String? assetIcon;
  final String title;
  final String? message;
  final String? buttonText;
  final Color? iconCircleColor;
  final Color? iconColor;
  final Color? buttonColor;
  final bool? showCancelButton;
  final String? cancelText;
  final Color? cancelColor;
  final Function()? onButtonClick;

  const AppDecisionDialog(
      {super.key,
      this.assetIcon,
      required this.title,
      this.message,
      this.buttonText,
      this.onButtonClick,
      this.iconCircleColor,
      this.iconColor,
      this.buttonColor, this.showCancelButton, this.cancelText, this.cancelColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12), color: appWhite),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Align(
                  //   alignment: AlignmentDirectional.center,
                  //   child: Container(
                  //     width: 80,
                  //     height: 4,
                  //     decoration: BoxDecoration(
                  //         color: appGrayLight, borderRadius: BorderRadius.circular(2)),
                  //   ),
                  // ),
                  12.height,
                  CircleAvatar(
                    backgroundColor: iconCircleColor ?? appBlue,
                    radius: 40,
                    child: SvgPicture.asset(
                      assetIcon ?? Assets.iconsShieldCheckOutlined,
                      width: 50,
                      height: 50,
                      colorFilter: ColorFilter.mode(
                          iconColor ?? appWhite, BlendMode.srcIn),
                    ),
                  ),
                  20.height,
                  Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  6.height,
                  Text(
                    message ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(color: appGray),
                    textAlign: TextAlign.center,
                  ),
                  36.height,
                  Row(
                    children: [
                      Expanded(
                        child: AppFilledButton(
                          color: buttonColor ?? appBlue,
                            onPressed: () {
                              Navigator.of(context).pop();
                              if (onButtonClick != null) {
                                onButtonClick!();
                              }
                            },
                            child: Text(
                              buttonText ?? "${AppLocalizations.of(context)?.ok}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: appWhite),
                            )),
                      ),
                     showCancelButton == true ? 12.width : 0.width,
                     showCancelButton == true ? Expanded(
                        child: AppOutlinedButton(
                            color: cancelColor ?? appRed,
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              cancelText ?? "${AppLocalizations.of(context)?.cancel}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: cancelColor ?? appRed),
                            )),
                      ) : 0.width,
                    ],
                  ),
                  24.height,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
