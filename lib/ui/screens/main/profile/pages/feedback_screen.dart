import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_forms_header.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class FeedbackScreen extends StatefulWidget {
  static const String route = "feedback";

  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  late String _name, _email, _phone, _feedback;
  late String? _nameError, _emailError, _phoneError, _feedbackError;

  late ProfileViewModel viewModel;
  bool _isSessionValid = false;

  @override
  void initState() {
    viewModel = Provider.of(context, listen: false);
    _name = "";
    _email = "";
    _phone = "";
    _feedback = "";
    _nameError = "";
    _emailError = "";
    _phoneError = "";
    _feedbackError = "";

    _isSessionValid =
        viewModel.isUserLoggedIn();
    if (_isSessionValid) {
      _name = viewModel.getFullName();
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
                        "${AppLocalizations.of(context)?.feedback}",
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
                      const AppFormsHeader(pageSlug: 'feedback',),
                      Text(
                        "${AppLocalizations.of(context)?.name}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText:"${AppLocalizations.of(context)?.name}",
                        initialValue: _name,
                        readOnly: _isSessionValid,
                        prefixIcon: Assets.iconsUserOutlined,
                        error: _nameError,
                        inputType: TextInputType.name,
                        inputAction: TextInputAction.next,
                        onUpdateInput: (name) => setState(() {
                          _name = name;
                        }),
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
                        readOnly: _isSessionValid,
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
                        hintText:"${AppLocalizations.of(context)?.phone}",
                        readOnly: _isSessionValid,
                        initialValue: _phone,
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
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.yourFeedbackValuableUs}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.yourFeedback}",
                        inputAction: TextInputAction.done,
                        minLines: 3,
                        maxLines: 4,
                        inputType: TextInputType.multiline,
                        error: _feedbackError,
                        onUpdateInput: (message) => setState(() {
                          _feedback = message;
                        }),
                      ),
                      25.height,
                      AppFilledButton(
                          onPressed: () {
                            if (_name.isEmpty) {
                              setState(() {
                                _nameError = "${AppLocalizations.of(context)?.enterNameError}";
                              });
                            } else if (_email.isEmpty ||
                                !_email.isValidEmail()) {
                              setState(() {
                                _nameError = null;
                                _emailError = "${AppLocalizations.of(context)?.enterValidEmailError}";
                              });
                            } else if (!_isSessionValid &&( _phone.isEmpty ||
                                !_phone.isValidPhoneNumber() ||
                                !_phone.isValidPhoneLength())) {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError ="${AppLocalizations.of(context)?.enterValidPhoneError}";
                              });
                            } else if (_feedback.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _feedbackError =  "${AppLocalizations.of(context)?.enterFeedbackError}";
                              });
                            } else {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _feedbackError = null;
                              });
                              //TOD: send data to server
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status:  "${AppLocalizations.of(context)?.submittingForm}",));
                              viewModel
                                  .submitFeedbackForm(
                                      firstName: _name,
                                      lastName: _name,
                                      email: _email,
                                      phone: _phone,
                                      message: _feedback)
                                  .then((_) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showAppDialog(
                                      dialog: AppSuccessDialog(
                                    title:  "${AppLocalizations.of(context)?.formSubmitSuccessfully}",
                                    message:
                                    "${AppLocalizations.of(context)?.feedbackMsg}",
                                    buttonText:  "${AppLocalizations.of(context)?.thankYou}",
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
                            "${AppLocalizations.of(context)?.sendFeedback}",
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
