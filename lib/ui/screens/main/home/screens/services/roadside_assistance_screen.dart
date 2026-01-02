import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_forms_header.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:data/lib.dart';

class RoadsideAssistanceScreen extends StatefulWidget {
  static const String route = "roadside-assistance";

  const RoadsideAssistanceScreen({super.key});

  @override
  State<RoadsideAssistanceScreen> createState() =>
      _RoadsideAssistanceScreenState();
}

class _RoadsideAssistanceScreenState extends State<RoadsideAssistanceScreen> {
  late String _firstName,
      _lastName,
      _email,
      _phone,
      _bookingRefNo,
      _breakdownLoc,
      _specRequirement;
  late String? _firstNameError,
      _lastNameError,
      _emailError,
      _phoneError,
      _bookingRefNoError,
      _breakdownLocError,
      _specRequirementError;

  late ProfileViewModel viewModel;
  bool _isSessionValid = false;

  @override
  void initState() {
    viewModel = Provider.of(context, listen: false);
    _firstName = "";
    _lastName = "";
    _email = "";
    _phone = "";
    _bookingRefNo = "";
    _breakdownLoc = "";
    _specRequirement = "";
    _firstNameError = "";
    _lastNameError = "";
    _emailError = "";
    _phoneError = "";
    _bookingRefNoError = "";
    _breakdownLocError = "";
    _specRequirementError = "";

    _isSessionValid = viewModel.isUserLoggedIn();
    if (_isSessionValid) {
      _firstName = viewModel.getUserSplitName()[0];
      _lastName = viewModel.getUserSplitName()[1];
      _email = viewModel.getEmail();
      _phone = viewModel.getPhone();
    }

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
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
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
                        "${AppLocalizations.of(context)?.roadsideAssistanceTitle}",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                                color: appBlack,
                                fontWeight: FontWeight.w700,
                                fontSize: 20),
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
                      const AppFormsHeader(pageSlug: 'road-side-assistance'),
                      Row(
                        children: [
                          Text(
                            "${AppLocalizations.of(context)?.enterDriverDetails}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          12.width,
                          const Expanded(
                              child: Divider(
                            thickness: 0.7,
                            color: appGrayLight,
                          ))
                        ],
                      ),
                      12.height,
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
                                  readOnly: _isSessionValid,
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
                                  readOnly: _isSessionValid,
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
                      8.height,
                      Text(
                        "${AppLocalizations.of(context)?.email_cap}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.email_cap}",
                        initialValue: _email,
                        readOnly: _isSessionValid,
                        prefixIcon: Assets.iconsEmailOutlined,
                        inputType: TextInputType.emailAddress,
                        inputAction: TextInputAction.next,
                        error: _emailError,
                        onUpdateInput: (email) => setState(() {
                          _email = email;
                        }),
                      ),
                      8.height,
                      Text(
                        "${AppLocalizations.of(context)?.phoneNo}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.phone}",
                        initialValue: _phone,
                        readOnly: _isSessionValid,
                        prefixIcon: Assets.iconsPhoneOutlined,
                        maxLength: PreferenceManager.getInstance()
                            .getCurrentCountry()
                            .phoneLength,
                        prefixWidget: viewModel.getPhone().isEmpty ? Text(
                          "+${PreferenceManager.getInstance().getCurrentCountry().phoneCode}",
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontSize: 15, color: appGrayDark),
                        ):null,
                        inputType:
                            const TextInputType.numberWithOptions(signed: true),
                        inputFormats: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        inputAction: TextInputAction.next,
                        error: _phoneError,
                        onUpdateInput: (phone) => setState(() {
                          _phone = phone;
                        }),
                      ),
                      10.height,
                      Row(
                        children: [
                          Text(
                            "${AppLocalizations.of(context)?.aboutYourBreakdown}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          12.width,
                          const Expanded(
                              child: Divider(
                            thickness: 0.7,
                            color: appGrayLight,
                          ))
                        ],
                      ),
                      12.height,
                      Text(
                        "${AppLocalizations.of(context)?.bookingReferenceNumber}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.bookingReferenceNumber}",
                        inputType: TextInputType.text,
                        inputAction: TextInputAction.next,
                        error: _bookingRefNoError,
                        onUpdateInput: (bookingRef) => setState(() {
                          _bookingRefNo = bookingRef;
                        }),
                      ),
                      8.height,
                      Text(
                        "${AppLocalizations.of(context)?.breakdownLocation}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.breakdownLocation}",
                        inputType: TextInputType.text,
                        inputAction: TextInputAction.next,
                        error: _breakdownLocError,
                        onUpdateInput: (breakdown) => setState(() {
                          _breakdownLoc = breakdown;
                        }),
                      ),
                      8.height,
                      Text(
                        "${AppLocalizations.of(context)?.causeForBreakdown}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.causeForBreakdown}",
                        inputAction: TextInputAction.done,
                        minLines: 3,
                        maxLines: 4,
                        inputType: TextInputType.multiline,
                        error: _specRequirementError,
                        onUpdateInput: (message) => setState(() {
                          _specRequirement = message;
                        }),
                      ),
                      25.height,
                      AppFilledButton(
                          onPressed: () {
                            if (_firstName.isEmpty) {
                              setState(() {
                                _firstNameError = "${AppLocalizations.of(context)?.fistNameEmptyError}";
                              });
                            } else if (_lastName.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = "${AppLocalizations.of(context)?.lastNameEmptyError}";
                              });
                            } else if (_email.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = "${AppLocalizations.of(context)?.enterValidEmailError}";
                              });
                            } else if (_phone.isEmpty || _phone.length<(PreferenceManager.getInstance().getCurrentCountry().phoneLength ?? 0)) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = "${AppLocalizations.of(context)?.enterValidPhoneError}";
                              });
                            } else if (_bookingRefNo.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _bookingRefNoError =
                                    "${AppLocalizations.of(context)?.selectBookRefError}";
                              });
                            } else if (_breakdownLoc.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _bookingRefNoError = null;
                                _breakdownLocError =
                                    "${AppLocalizations.of(context)?.enterBreakdownLocError}";
                              });
                            } else if (_specRequirement.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _bookingRefNoError = null;
                                _breakdownLocError = null;
                                _specRequirementError =
                                    "${AppLocalizations.of(context)?.enterSpecificationMsgError}";
                              });
                            } else {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _bookingRefNoError = null;
                                _breakdownLocError = null;
                                _specRequirementError = null;
                              });
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status: "${AppLocalizations.of(context)?.submittingForm}"));
                              viewModel
                                  .submitRoadsideLeaseForm(
                                      fName: _firstName,
                                      lName: _lastName,
                                      email: _email,
                                      phone: _phone,
                                      bookingRefNo: _bookingRefNo,
                                      breakdownLocation: _breakdownLoc,
                                      message: _specRequirement)
                                  .then((_) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showAppDialog(
                                      dialog: AppSuccessDialog(
                                    title: "${AppLocalizations.of(context)?.formSubmittedSuccessfully}",
                                    message:
                                        "${AppLocalizations.of(context)?.yourRoadsideReqReceived}",
                                    buttonText: "${AppLocalizations.of(context)?.thankYou}",
                                    onButtonClick: () {
                                      Navigator.of(context).pop();
                                    },
                                  ));
                                }
                              }, onError: (e) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showSnack(message: "$e");
                                }
                              });
                            }
                          },
                          child: Text(
                            "${AppLocalizations.of(context)?.sendMessage}",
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
}
