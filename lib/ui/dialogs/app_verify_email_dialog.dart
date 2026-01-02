import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/auth/otp/otp_verification_screen.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class AppVerifyEmailDialog extends StatefulWidget {
  const AppVerifyEmailDialog({super.key});

  @override
  State<AppVerifyEmailDialog> createState() => _AppVerifyEmailDialogState();
}

class _AppVerifyEmailDialogState extends State<AppVerifyEmailDialog> {
  bool _isSending = false;
  bool  _isPhoneAuthMode = false;

  @override
  void initState() {
    _isPhoneAuthMode = PreferenceManager.getInstance().getCurrentCountry().isPhoneVerifyEnabled;
    super.initState();
  }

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
                  backgroundColor: appYellow,
                  radius: 40,
                  child: SvgPicture.asset(
                   _isPhoneAuthMode ? Assets.iconsCallWarning : Assets.iconsMailWarning,
                    width: 50,
                    height: 50,
                    colorFilter:
                        const ColorFilter.mode(appWhite, BlendMode.srcIn),
                  ),
                ),
                20.height,
                Text(
                  "${AppLocalizations.of(context)?.verifyYour} ${_isPhoneAuthMode ? "${AppLocalizations.of(context)?.phoneNumber}" : "${AppLocalizations.of(context)?.email_cap}"}",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                6.height,
                Text(
                  "${AppLocalizations.of(context)?.pleaseVerifyYour} ${_isPhoneAuthMode ? "${AppLocalizations.of(context)?.phoneNumber}" : "${AppLocalizations.of(context)?.emailAddress}"} ${AppLocalizations.of(context)?.toContinueWithAction}",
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
                          color: appRed,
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
                    24.width,
                    Expanded(
                      child: AppFilledButton(
                          elevation: 0,
                          color: appBlue,

                          child: _isSending
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: appWhite,
                                  ))
                              : Text(
                                  "${AppLocalizations.of(context)?.verifyNow}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(color: appWhite),
                                ),
                          onPressed: () {
                            setState(() {
                              _isSending = true;
                            });
                            context
                                .read<CredentialsUpdateViewModel>()
                                .resendVerifyEmailOtp()
                                .then((message) {
                              if (context.mounted) {
                                context.showSnack(message: message);
                                context.read<CredentialsUpdateViewModel>().otpMessage = message;
                                Navigator.of(context).pushReplacementNamed(
                                    OtpVerificationScreen.route);
                              }
                            }, onError: (e) {
                              if (context.mounted) {
                                context.showSnack(message: e);
                                setState(() {
                                  _isSending = false;
                                });
                              }
                            });

                            // Navigator.of(context).pop();
                          }),
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
