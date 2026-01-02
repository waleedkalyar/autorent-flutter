import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppSuccessDialog extends StatelessWidget {
  final String? assetIcon;
  final String title;
  final String? message;
  final String? buttonText;
  final Color? iconCircleColor;
  final Color? iconColor;
  final Color? buttonColor;
  final Function()? onButtonClick;

  const AppSuccessDialog(
      {super.key,
      this.assetIcon,
      required this.title,
      this.message,
      this.buttonText,
      this.onButtonClick,
      this.iconCircleColor,
      this.iconColor,
      this.buttonColor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            margin: const EdgeInsets.symmetric(horizontal: 36),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12), color: appWhite),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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
                AppFilledButton(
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
                    ))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
