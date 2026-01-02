import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/auth/otp/components/count_down_timer.dart';
import 'package:autorent/ui/screens/auth/reset/reset_password_screen.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/screens/main/main_screen.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class OtpVerificationScreen extends StatelessWidget {
  static const String route = "otp-verification";

  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint("rebuild otp screen");
    CredentialsUpdateViewModel viewModel = context.read();
    String otpCode = "";

    // Future.delayed(const Duration(seconds: 1), () {
    //   if (context.mounted) {
    //    viewModel.isPhoneVerifiedEnabled == false ? context.showAppDialog(
    //         dialog: AppSuccessDialog(
    //       assetIcon: Assets.iconsKeyOutlined,
    //       title: viewModel.pinCode,
    //       message:
    //           "We have provided you the pin code above please copy and paste it.\nNote: we are providing it just for testing purpose.",
    //       buttonText: "Copy and Close",
    //       onButtonClick: () {
    //         //print(PreferenceManager.getInstance().getSession().plainTextToken);
    //         Clipboard.setData(ClipboardData(text: viewModel.pinCode));
    //       },
    //     )):null;
    //   }
    // });
    return Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: const BoxDecoration(color: appWhite),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        Navigator.of(context)
                            //.pop();
                        //.popUntil((route) => route.settings.name == MainScreen.route);
                        .pushNamedAndRemoveUntil(MainScreen.route, (route) => route.settings.name == MainScreen.route);
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(6.0),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 22,
                          color: appBlack,
                        ),
                      )),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${AppLocalizations.of(context)?.otpVerification}",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                                color: appBlack,
                                fontWeight: FontWeight.w700,
                                fontSize: 24),
                      ),
                    ],
                  ),
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {},
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                    ),
                  )
                ],
              ),
            ),
            6.height,
            Flexible(
              fit: FlexFit.loose,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      24.height,
                      Align(
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          Assets.iconsPassKey,
                          width: 125,
                          height: 90,
                          colorFilter:
                              const ColorFilter.mode(appBlue, BlendMode.srcIn),
                        ),
                      ),
                      15.height,
                      Align(
                          alignment: Alignment.center,
                          child: Text(
                            "${AppLocalizations.of(context)?.verifyOtpCode}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: appBlue),
                          )),
                      5.height,
                      Align(
                          alignment: Alignment.center,
                          child: Text(
                            textAlign: TextAlign.center,
                            viewModel.forgotPasswordMode
                                ? "${AppLocalizations.of(context)?.otpResetPasswordMsg}"
                                : viewModel.otpMessage.isNotEmpty
                                    ? viewModel.otpMessage
                                    : "${AppLocalizations.of(context)?.otpVerifyEmailMsg}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: appGray),
                          )),
                      36.height,
                      Text(
                        "${AppLocalizations.of(context)?.enterOtpCode}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      OtpTextField(
                        numberOfFields: 6,
                        showFieldAsBox: true,
                        borderRadius: BorderRadius.circular(8),
                        fieldWidth: 50,
                        fieldHeight: 50,
                        textStyle:
                            Theme.of(context).primaryTextTheme.titleSmall,
                        cursorColor: appBlue,
                        focusedBorderColor: appBlue,
                        onSubmit: (code) {
                          otpCode = code;
                        },
                      ),
                      45.height,
                      AppFilledButton(
                          onPressed: () {
                            if (otpCode.isEmpty || otpCode.length < 6) {
                              context.showSnack(
                                  message: "${AppLocalizations.of(context)?.enterValidOtpError}");
                            } else {
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status: "${AppLocalizations.of(context)?.verifyingOtp}"));
                              viewModel.verifyOtp(otpCode).then((message) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showSnack(message: message);
                                  if (viewModel.forgotPasswordMode) {
                                    Navigator.of(context).pushReplacementNamed(
                                        ResetPasswordScreen.route);
                                  } else {
                                    if (PreferenceManager.getInstance()
                                        .getSession()
                                        .name
                                        .isEmpty) {
                                      context.read<ProfileViewModel>().logout();
                                    }
                                    context.showAppDialog(
                                        dialog: AppSuccessDialog(
                                      assetIcon: viewModel.isPhoneVerifiedEnabled ? Assets.iconsPhoneVerified : Assets.iconsEmailVerified,
                                      title: viewModel.isPhoneVerifiedEnabled ? "${AppLocalizations.of(context)?.phoneNumberVerified}" : "${AppLocalizations.of(context)?.emailVerified}",
                                      message:
                                      "${AppLocalizations.of(context)?.congratsYour} ${viewModel.isPhoneVerifiedEnabled ? "${AppLocalizations.of(context)?.phoneNumber}" : "${AppLocalizations.of(context)?.emailAddress}"} ${AppLocalizations.of(context)?.isVerifiedSuccessfully}",
                                          buttonText: "${AppLocalizations.of(context)?.close}",
                                      onButtonClick: () {
                                        context
                                            .read<ProfileViewModel>()
                                            .refreshVerified();
                                       // Navigator.of(context)
                                            //.pop();
                                        //.popUntil((route) => route.settings.name == MainScreen.route);
                                        //.pushNamedAndRemoveUntil(MainScreen.route, (route) => route.settings.name == MainScreen.route);
                                        int count = 0;
                                        Navigator.of(context).popUntil((_) => count++ == 2);
                                      },
                                    ));
                                  }
                                }
                              }, onError: (e) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showSnack(message: e);
                                }
                              });
                            }
                          },
                          child: Text(
                            "${AppLocalizations.of(context)?.verifyCode}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: appWhite),
                          )),
                      25.height,
                      const CountdownTimer()
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
