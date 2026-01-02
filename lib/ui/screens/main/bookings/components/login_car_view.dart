import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/auth/login/login_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LoginCarView extends StatelessWidget {
  const LoginCarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      margin: const EdgeInsets.symmetric(horizontal: 36),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12), color: appWhite),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: appBlue,
            radius: 40,
            child: SvgPicture.asset(
              Assets.iconsAuthenticateUser,
              width: 50,
              height: 50,
              colorFilter: const ColorFilter.mode(appWhite, BlendMode.srcIn),
            ),
          ),
          20.height,
          Text(
            "${AppLocalizations.of(context)?.authenticateYourSelf}",
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          6.height,
          Text("${AppLocalizations.of(context)?.authenticateMsg}",
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: appGray),
            textAlign: TextAlign.center,
          ),
          36.height,
          AppFilledButton(
              onPressed: () {
                Navigator.of(context).pushNamed(LoginScreen.route);
              },
              child: Text(
                "${AppLocalizations.of(context)?.signIn}",
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: appWhite),
              ))
        ],
      ),
    );
  }
}
