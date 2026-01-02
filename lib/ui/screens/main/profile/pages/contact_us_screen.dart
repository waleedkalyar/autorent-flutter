import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_forms_header.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class ContactUsScreen extends StatefulWidget {
  static const String route = "contact-us";

  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  late String _name, _email, _phone, _address, _subject, _message;
  late String? _nameError,
      _emailError,
      _phoneError,
      _addressError,
      _subjectError,
      _messageError;

  late ProfileViewModel viewModel;

  bool _isSessionValid = false;

  @override
  void initState() {
    viewModel = Provider.of(context, listen: false);

    _name = "";
    _email = "";
    _phone = "";
    _address = "";
    _subject = "";
    _message = "";
    _nameError = "";
    _emailError = "";
    _phoneError = "";
    _addressError = "";
    _subjectError = "";
    _messageError = "";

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
                        "${AppLocalizations.of(context)?.contactUs}",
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
                      const AppFormsHeader(pageSlug: "contact"),
                      Text(
                        "${AppLocalizations.of(context)?.name}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText:"${AppLocalizations.of(context)?.name}",
                        prefixIcon: Assets.iconsUserOutlined,
                        inputType: TextInputType.name,
                        inputAction: TextInputAction.next,
                        initialValue: _name,
                        readOnly: _isSessionValid,
                        error: _nameError,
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
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.address}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText:"${AppLocalizations.of(context)?.address}",
                        initialValue: _address,
                        prefixIcon: Assets.iconsLocationOutlined,
                        inputType: TextInputType.streetAddress,
                        inputAction: TextInputAction.next,
                        error: _addressError,
                        onUpdateInput: (address) => setState(() {
                          _address = address;
                        }),
                      ),
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.subject}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText:"${AppLocalizations.of(context)?.subject}",
                        initialValue: _subject,
                        inputType: TextInputType.text,
                        inputAction: TextInputAction.next,
                        error: _subjectError,
                        onUpdateInput: (subject) => setState(() {
                          _subject = subject;
                        }),
                      ),
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.yourMessage}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText:"${AppLocalizations.of(context)?.message}",
                        initialValue: _message,
                        inputAction: TextInputAction.done,
                        minLines: 3,
                        maxLines: 4,
                        inputType: TextInputType.multiline,
                        error: _messageError,
                        onUpdateInput: (message) => setState(() {
                          _message = message;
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
                            } else if (!_isSessionValid && (_phone.isEmpty ||
                                !_phone.isValidPhoneNumber() ||
                                !_phone.isValidPhoneLength())) {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError ="${AppLocalizations.of(context)?.enterValidPhoneError}";
                              });
                            } else if (_address.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _addressError = "${AppLocalizations.of(context)?.enterAddressError}";
                              });
                            } else if (_subject.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _addressError = null;
                                _subjectError ="${AppLocalizations.of(context)?.enterSubjectError}";
                              });
                            } else if (_message.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _addressError = null;
                                _subjectError = null;
                                _messageError = "${AppLocalizations.of(context)?.enterMessageError}";
                              });
                            } else {
                              setState(() {
                                _nameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _addressError = null;
                                _subjectError = null;
                                _messageError = null;
                              });
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status: "${AppLocalizations.of(context)?.submittingForm}"));
                              viewModel
                                  .submitContactUsForm(
                                      name: _name,
                                      email: _email,
                                      phone: _phone,
                                      address: _address,
                                      subject: _subject,
                                      message: _message)
                                  .then((_) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                    _clearData();
                                  context.showAppDialog(
                                      dialog: AppSuccessDialog(
                                    title:   "${AppLocalizations.of(context)?.formSubmitSuccessfully}",
                                    message:
                                    "${AppLocalizations.of(context)?.contactFormMsg}",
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

  void _clearData() {
    setState(() {
      _name = "";
      _email = "";
      _phone = "";
      _address = "";
      _subject = "";
      _message = "";
    });
  }
}
