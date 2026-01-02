import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/auth/forgot/forgot_password_screen.dart';
import 'package:autorent/ui/screens/auth/login/login_screen.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  static const String route = "reset-password";

  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  late String _password, _confirmPassword;
  String? _passwordError, _confirmPasswordError;

  late CredentialsUpdateViewModel viewModel;

  @override
  void initState() {
    viewModel = context.read();
    _password = "";
    _confirmPassword = "";

    _passwordError = "";
    _confirmPasswordError = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                        "Reset Password",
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
                          Assets.iconsResetPassword,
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
                            "Secure your Account",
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
                            "Enter new password below. Make sure it's at least 8 characters long and includes a mix of letters, numbers, and symbols.",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(color: appGray),
                          )),
                      36.height,
                      Text(
                        "Email",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "Email",
                        initialValue: viewModel.forgotEmail,
                        readOnly: true,
                        prefixIcon: Assets.iconsEmailOutlined,
                        inputType: TextInputType.emailAddress,
                        inputAction: TextInputAction.next,
                      ),
                      15.height,
                      Text(
                        "Password",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "Password",
                        prefixIcon: Assets.iconsPasswordOutlined,
                        isPassword: true,
                        inputType: TextInputType.visiblePassword,
                        inputAction: TextInputAction.next,
                        error: _passwordError,
                        onUpdateInput: (password) => setState(() {
                          _password = password;
                        }),
                      ),
                      15.height,
                      Text(
                        "Confirm Password",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "Confirm Password",
                        prefixIcon: Assets.iconsPasswordOutlined,
                        isPassword: true,
                        inputType: TextInputType.visiblePassword,
                        inputAction: TextInputAction.next,
                        error: _confirmPasswordError,
                        onUpdateInput: (confirmPassword) => setState(() {
                          _confirmPassword = confirmPassword;
                        }),
                      ),
                      45.height,
                      AppFilledButton(
                          onPressed: () {
                            if (_password.isEmpty || _password.length < 8) {
                              setState(() {
                                _passwordError =
                                    "Please enter password of at least 8 characters";
                              });
                            } else if (_confirmPassword != _password) {
                              setState(() {
                                _passwordError = null;
                                _confirmPasswordError =
                                    "Password does not match.";
                              });
                            } else {
                              setState(() {
                                _passwordError = null;
                                _confirmPasswordError = null;
                              });
                              context.showProgressDialog(
                                  dialog: const WaitingDialog(
                                      status: "Updating Password"));
                              viewModel
                                  .updatePassword(_password, _confirmPassword)
                                  .then((message) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  // context.showSnack(message: message);
                                  context.showAppDialog(
                                      dialog: AppSuccessDialog(
                                    title: "Password Updated!",
                                    message: message,
                                    buttonText: "Login",
                                    onButtonClick: () {
                                      Navigator.of(context).popUntil((route) =>
                                          route.settings.name ==
                                          LoginScreen.route);
                                    },
                                  ));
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
                            "Update Password",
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
