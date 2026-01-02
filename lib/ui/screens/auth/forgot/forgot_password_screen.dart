import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/auth/otp/otp_verification_screen.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static const String route = "forgot-password";

  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late String _email;
  String? _emailError;

  @override
  void initState() {
    _email = "";
    _emailError = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    CredentialsUpdateViewModel viewModel = context.read();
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
                        Navigator.of(context).pop();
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
                        "${AppLocalizations.of(context)?.forgotPasswordTitle}",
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
                          Assets.iconsForgotPasswordOutlined,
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
                            "${AppLocalizations.of(context)?.forgotYourPassword}",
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
                              "${AppLocalizations.of(context)?.forgotPasswordMsg}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: appGray),
                          )),
                      36.height,
                      Text(
                        "${AppLocalizations.of(context)?.email_cap}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.email_cap}",
                        prefixIcon: Assets.iconsEmailOutlined,
                        inputType: TextInputType.emailAddress,
                        inputAction: TextInputAction.next,
                        error: _emailError,
                        onUpdateInput: (email) => setState(() {
                          _email = email;
                        }),
                      ),
                      45.height,
                      AppFilledButton(
                          onPressed: () {
                            if (_email.isEmpty || !_email.isValidEmail()) {
                              setState(() {
                                _emailError =
                                "${AppLocalizations.of(context)?.forgotErrorMsg}";
                              });
                            } else {
                              setState(() {
                                _emailError = null;
                              });
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status: "${AppLocalizations.of(context)?.sendingOtp}",));
                              viewModel.sendForgotPasswordEmail(_email).then(
                                  (message) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showSnack(message: message);
                                  Navigator.of(context)
                                      .pushNamed(OtpVerificationScreen.route);
                                }
                              }, onError: (e) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showSnack(message: e.toString());
                                }
                              });
                            }
                          },
                          child: Text(
                            "${AppLocalizations.of(context)?.sendOtpCode}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: appWhite),
                          ))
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
