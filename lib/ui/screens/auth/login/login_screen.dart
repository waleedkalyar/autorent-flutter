import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/auth/forgot/forgot_password_screen.dart';
import 'package:autorent/ui/screens/auth/login/vm/login_view_model.dart';
import 'package:autorent/ui/screens/auth/sign_up/sign_up_screen.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  static const String route = "login";

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late String _email, _password;
  late bool _rememberMe;
  String? _emailError, _passwordError;

  @override
  void initState() {
    _email = "";//m.waleed@servicemycar.com
    _password = "";//12345678
    _rememberMe = false;
    _emailError = "";
    _passwordError = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    LoginViewModel viewModel = Provider.of(context, listen: false);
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
                      "${AppLocalizations.of(context)?.signIn}",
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
                    // 24.height,
                    // RichText(text: TextSpan(children: [
                    //   TextSpan(text: "Join AutoRent Today!", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600)),
                    //   WidgetSpan(child: Image.network(
                    //     "https://autorent-me.com/uploads/pages/Autorent-Logo.png",
                    //     width: 65,
                    //   ), )
                    // ])),
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        Assets.logoAppLogo,
                        width: 125,
                        height: 90,
                      ),
                    ),
                    Align(
                        alignment: Alignment.center,
                        child: Text(
                          "${AppLocalizations.of(context)?.signInYourAccount}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        )),
                    5.height,
                    Align(
                        alignment: Alignment.center,
                        child: Text(
                          "${AppLocalizations.of(context)?.startJourneyAutorent}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: appGray),
                        )),
                    // SvgPicture.asset(Assets.iconsAppLogo, width:  double.infinity, height: 80,)
                    // 36.height,
                    Text(
                      "${AppLocalizations.of(context)?.email_cap}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText:"${AppLocalizations.of(context)?.email_cap}",
                      initialValue: _email,
                      prefixIcon: Assets.iconsEmailOutlined,
                      inputType: TextInputType.emailAddress,
                      inputAction: TextInputAction.next,
                      error: _emailError,
                      onUpdateInput: (email) => setState(() {
                        _email = email;
                      }),
                    ),
                    15.height,
                    Text(
                      "${AppLocalizations.of(context)?.password}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "${AppLocalizations.of(context)?.password}",
                      initialValue: _password,
                      prefixIcon: Assets.iconsPasswordOutlined,
                      isPassword: true,
                      inputType: TextInputType.visiblePassword,
                      inputAction: TextInputAction.next,
                      error: _passwordError,
                      onUpdateInput: (password) => setState(() {
                        _password = password;
                      }),
                    ),
                    5.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Transform(
                              transform: Matrix4.translationValues(-8, 0, 0),
                              child: CupertinoCheckbox(
                                activeColor: appBlue,
                                // materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                // visualDensity: const VisualDensity(
                                //     horizontal: VisualDensity.minimumDensity,
                                //     vertical: VisualDensity.minimumDensity),
                                value: _rememberMe,
                                onChanged: (checked) => setState(() {
                                  _rememberMe = checked!;
                                }),
                              ),
                            ),
                            0.width,
                            Transform(
                              transform: Matrix4.translationValues(-8, 0, 0),
                              child: Text("${AppLocalizations.of(context)?.rememberMe}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(color: appBlack)),
                            ),
                          ],
                        ),
                        InkWell(
                            onTap: () {
                              Navigator.of(context)
                                  .pushNamed(ForgotPasswordScreen.route);
                            },
                            child: Text("${AppLocalizations.of(context)?.forgotPassword}",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: appBlue)))
                      ],
                    ),
                    // AppCheckbox(title: RichText(text: TextSpan(children: [
                    //   TextSpan(text: "I agree to ",style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appBlack)),
                    //   TextSpan(text: "Terms & Conditions",style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appBlue)),
                    //   TextSpan(text: " of Autorent.",style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appBlack)),
                    // ]))),
                    25.height,
                    Align(
                      alignment: Alignment.center,
                      child: RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: "${AppLocalizations.of(context)?.dontHaveAccount}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: appBlack)),
                        WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed(SignUpScreen.route);
                              },
                              child: Text("${AppLocalizations.of(context)?.signUp}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(color: appBlue)),
                            )),
                        // TextSpan(text: "Sign Up",style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appBlue)),
                      ])),
                    ),
                    20.height,
                    const Divider(
                      thickness: 0.7,
                      color: appGrayLight,
                    ),
                    25.height,
                    AppFilledButton(
                        onPressed: () {
                          if (_email.isEmpty) {
                            setState(() {
                              _emailError =
                                  "${AppLocalizations.of(context)?.enter_register_email}";
                            });
                          } else if (_password.isEmpty) {
                            setState(() {
                              _emailError = null;
                              _passwordError =  "${AppLocalizations.of(context)?.enter_login_password}";
                            });
                          } else {
                            setState(() {
                              _emailError = null;
                              _passwordError = null;
                            });
                            context.showProgressDialog(
                                dialog:
                                     WaitingDialog(status: "${AppLocalizations.of(context)?.signingIn}",));
                            viewModel
                                .loginWithEmailAndPassword(
                                    _email, _password, _rememberMe)
                                .then((_) {
                              if (context.mounted) {
                                Navigator.of(context).pop();
                                // context.showSnack(
                                //     message: "Login Completed Successfully");
                                context.read<ProfileViewModel>().refreshLogin();
                                Navigator.of(context).pop();
                                // Navigator.of(context).pushReplacementNamed(
                                //     CarRentBookScreen.route);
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
                          "${AppLocalizations.of(context)?.signIn}",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: appWhite),
                        )),
                    20.height,
                  ],
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }
}
