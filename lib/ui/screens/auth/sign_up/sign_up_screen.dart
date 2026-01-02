import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_checkbox.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/auth/otp/otp_verification_screen.dart';
import 'package:autorent/ui/screens/auth/sign_up/vm/sign_up_viewmodel.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/screens/intro/legal/legal_info_screen.dart';
import 'package:autorent/ui/screens/main/home/sheets/country_picker_sheet.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dart_scope_functions/dart_scope_functions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  static const String route = "sign-up";

  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late String _firstName,
      _lastName,
      _email,
      _phone,
      _phoneCountryCode,
      _password,
      _confirmPassword;

  late bool _agreeTerms;

  int _phoneLength = 0;

  late String? _firstNameError,
      _lastNameError,
      _emailError,
      _phoneError,
      _passwordError,
      _confirmPasswordError;

  @override
  void initState() {
    _firstName = "";
    _lastName = "";
    _email = "";
    _phone = "";
    _phoneCountryCode =
        "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}";
    _phoneLength =
        PreferenceManager.getInstance().getCurrentCountry().phoneLength ?? 0;
    _password = "";
    _confirmPassword = "";

    _agreeTerms = false; //false;

    _firstNameError = "";
    _lastNameError = "";
    _emailError = "";
    _phoneError = "";
    _passwordError = "";
    _confirmPasswordError = "";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SignUpViewModel viewModel = Provider.of(context, listen: false);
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
                        "${AppLocalizations.of(context)?.signUp}",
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
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${AppLocalizations.of(context)?.firstName}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.firstName}",
                                  initialValue: _firstName,
                                  prefixIcon: Assets.iconsUserOutlined,
                                  inputType: TextInputType.name,
                                  inputAction: TextInputAction.next,
                                  error: _firstNameError,
                                  onUpdateInput: (firstName) {
                                    _firstName = firstName;
                                  },
                                ),
                              ],
                            ),
                          ),
                          12.width,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${AppLocalizations.of(context)?.lastName}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.lastName}",
                                  initialValue: _lastName,
                                  prefixIcon: Assets.iconsUserOutlined,
                                  inputType: TextInputType.name,
                                  inputAction: TextInputAction.next,
                                  error: _lastNameError,
                                  onUpdateInput: (lastName) {
                                    _lastName = lastName;
                                  },
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.email_cap}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.email_cap}",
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
                        "${AppLocalizations.of(context)?.phoneNo}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.phone}",
                        initialValue: _phone,
                        inputType:
                            const TextInputType.numberWithOptions(signed: true),
                        //maxLength: _phoneLength,
                        prefixWidget: InkWell(
                          onTap: () =>
                              showCountryPicker(
                                  context: context,
                                  showPhoneCode: true,
                                  showWorldWide: false,
                                  countryListTheme:   CountryListThemeData(
                                      inputDecoration: InputDecoration(
                                        label: null,
                                        alignLabelWithHint: true,
                                        fillColor: appSlate,
                                        focusColor: appSlate,
                                        filled: true,
                                        hintText: "${AppLocalizations.of(context)?.searchCountryCode}",
                                        hintStyle: Theme.of(context)
                                            .primaryTextTheme
                                            .titleSmall
                                            ?.copyWith(color: appGray, fontWeight: FontWeight.normal),
                                        prefixIcon: Padding(
                                          padding: 12.horizontalPadding,
                                          child: SvgPicture.asset(
                                            Assets.iconsIcSearch,
                                            colorFilter: const ColorFilter.mode(
                                                appGray,
                                                BlendMode.srcIn),
                                            width: 28,
                                            height: 24,
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        prefixIconConstraints: const BoxConstraints(
                                            maxWidth:  52,
                                            maxHeight: 36,
                                            minWidth:  20,
                                            minHeight: 20),
                                        border: const OutlineInputBorder(
                                          borderRadius: BorderRadius.all(Radius.circular(8)),
                                          borderSide: BorderSide(color: appSlate, width: 0.5),
                                        ),
                                        focusedBorder: const OutlineInputBorder(
                                          borderRadius: BorderRadius.all(Radius.circular(8)),
                                          borderSide: BorderSide(color: appSlate, width: 0.5),
                                        ),
                                        enabledBorder: const OutlineInputBorder(
                                          borderRadius: BorderRadius.all(Radius.circular(8)),
                                          borderSide: BorderSide(color: appSlate, width: 0.5),
                                        ),
                                        disabledBorder: const OutlineInputBorder(
                                          borderRadius: BorderRadius.all(Radius.circular(8)),
                                          borderSide: BorderSide(color: appSlate, width: 0.5),
                                        ),

                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 24, horizontal: 12),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(24),
                                        topRight: Radius.circular(24),
                                      )),
                                  useSafeArea: true,
                                  showSearch: true,
                                  onSelect: (country) {
                                    setState(() {
                                      // todo _userCountryController.text = country.name;
                                              _phoneCountryCode =
                                                  "+${country.phoneCode}";
                                              //_phoneLength = country.phoneLength ?? 0;
                                    });
                                  }),
                              // context.showMyModelBottomSheet(
                              // bottomSheet: CountryPickerSheet(
                              //     codeMode: true,
                              //     onCountrySelect: (country) {
                              //       Navigator.of(context).pop();
                              //       setState(() {
                              //         _phoneCountryCode =
                              //             "+${country.phoneCode}";
                              //         _phoneLength = country.phoneLength ?? 0;
                              //       });
                              //     })),
                          child: Text(
                            _phoneCountryCode,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontSize: 14, color: appGrayDark),
                          ),
                        ),
                        prefixIcon: Assets.iconsPhoneOutlined,
                        inputFormats: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        inputAction: TextInputAction.next,
                        error: _phoneError,
                        onUpdateInput: (phone) => setState(() {
                          _phone = phone;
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
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.confirmPassword}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.confirmPassword}",
                        initialValue: _confirmPassword,
                        prefixIcon: Assets.iconsPasswordOutlined,
                        isPassword: true,
                        inputType: TextInputType.visiblePassword,
                        inputAction: TextInputAction.next,
                        error: _confirmPasswordError,
                        onUpdateInput: (confirmPassword) => setState(() {
                          _confirmPassword = confirmPassword;
                        }),
                      ),
                      20.height,
                      AppCheckbox(
                          defaultValue: _agreeTerms,
                          onCheckChange: (value) {
                            setState(() {
                              _agreeTerms = value;
                            });
                          },
                          title: RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: "${AppLocalizations.of(context)?.iAgreeTo}",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: appBlack)),
                            WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: InkWell(
                                onTap: () => Navigator.of(context).pushNamed(
                                    LegalInfoScreen.route,
                                    arguments: {
                                      "slug": "terms-and-conditions",
                                      "url": PreferenceManager.getInstance()
                                          .getCurrentCountry()
                                          .termsConditionLink
                                          .toString()
                                    }),
                                child: Text("${AppLocalizations.of(context)?.termsAndConditions}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(color: appBlue)),
                              ),
                            ),
                            TextSpan(
                                text: " ${AppLocalizations.of(context)?.ofAutorent}",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: appBlack)),
                          ]))),
                      15.height,
                      Align(
                        alignment: Alignment.center,
                        child: RichText(
                            text: TextSpan(children: [
                          TextSpan(
                              text: "${AppLocalizations.of(context)?.alreadyHaveAccount}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: appBlack)),
                          WidgetSpan(
                              alignment: PlaceholderAlignment.middle,
                              child: InkWell(
                                onTap: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text("${AppLocalizations.of(context)?.signIn}",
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
                            var phone = "$_phoneCountryCode$_phone";
                            // print(phone);
                            if (_firstName.isEmpty) {
                              setState(() {
                                _firstNameError = "${AppLocalizations.of(context)?.enter_first_name}";
                              });
                            } else if (_lastName.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError ="${AppLocalizations.of(context)?.enter_last_name}";
                              });
                            } else if (_email.isEmpty ||
                                !_email.isValidEmail()) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = "${AppLocalizations.of(context)?.enter_valid_email}";
                              });
                            }
                            // else if (_phone.isEmpty ||
                            //     _phone.length < _phoneLength) {
                            //   setState(() {
                            //     _firstNameError = null;
                            //     _lastNameError = null;
                            //     _emailError = null;
                            //     _phoneError = "Please enter valid phone";
                            //   });
                            // }
                            else if (_password.isEmpty ||
                                _password.length < 8) {
                              //print(_password);
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _passwordError =
                                "${AppLocalizations.of(context)?.minPasswordError}";
                              });
                            } else if (_confirmPassword.isEmpty ||
                                _confirmPassword != _password) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _passwordError = null;
                                _confirmPasswordError =
                                "${AppLocalizations.of(context)?.passwordNotMatch}";
                              });
                            } else if (!_agreeTerms) {
                              Future.delayed(Duration.zero, () {
                                if (context.mounted) {
                                  context.showSnack(
                                      message:
                                      "${AppLocalizations.of(context)?.pleaseAgreeTerms}");
                                }
                              });
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _passwordError = null;
                                _confirmPasswordError = null;
                              });
                            } else {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _passwordError = null;
                                _confirmPasswordError = null;
                              });

                              SignUpRequest signUpRequest = SignUpRequest(
                                  countryId: PreferenceManager.getInstance()
                                      .getCurrentCountry()
                                      .id
                                      .toString(),
                                  email: _email,
                                  password: _password,
                                  confirmPassword: _confirmPassword,
                                  firstName: _firstName,
                                  lastName: _lastName,
                                  fcmToken: "",
                                  phone: phone);
                              _handleSignUp(viewModel, signUpRequest);
                            }
                          },
                          child: Text(
                            "${AppLocalizations.of(context)?.signUp}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: appWhite),
                          )),
                      25.height,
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

  void _handleSignUp(SignUpViewModel viewModel, SignUpRequest request) async {
    request.fcmToken = await FirebaseMessaging.instance.getToken() ?? "";
    context.showProgressDialog(
        dialog:  WaitingDialog(status:"${AppLocalizations.of(context)?.signingUp}"));
    try {
      final data = await viewModel.signUpWithEmailAndPassword(request);
      setState(() {
        Navigator.of(context).pop();
        // context.showSnack(message: data?["message"] ?? "");
        // String pinCode = data?["pin"] ?? "";
        String message = data?["message"] ?? "";
        context.read<CredentialsUpdateViewModel>().let((vm) {
          // vm.pinCode = pinCode;
          vm.otpMessage = message;
        });
        context.read<ProfileViewModel>().refreshLogin();
        Navigator.of(context).pushReplacementNamed(OtpVerificationScreen.route);
      });
      // Future.delayed(const Duration(seconds: 1),(){
      //   if (mounted) {
      //
      //   }
      // });
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop();
        context.showSnack(message: e.toString());
      }
    }
  }
}
