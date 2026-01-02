

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_forms_header.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:country_picker/country_picker.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class IndividualLeaseScreen extends StatefulWidget {
  static const String route = "individual-lease";

  const IndividualLeaseScreen({super.key});

  @override
  State<IndividualLeaseScreen> createState() => _IndividualLeaseScreenState();
}

class _IndividualLeaseScreenState extends State<IndividualLeaseScreen> {
  final TextEditingController _countryController = TextEditingController();

  late String _firstName,
      _lastName,
      _email,
      _phone,
      //_country,
      //_countryId,
      _vehicleName,
      _city,
      _specRequirement;
  late String? _firstNameError,
      _lastNameError,
      _emailError,
      _phoneError,
      _countryError,
      _vehicleNameError,
      _cityError,
      _specRequirementError;

  bool _isSessionValid = false;
  late ProfileViewModel viewModel;

  @override
  void initState() {
    viewModel = Provider.of(context, listen: false);

    _firstName = "";
    _lastName = "";
    _email = "";
    _phone = "";
    _vehicleName = "";
    _city = "";
    _specRequirement = "";
    _firstNameError = "";
    _lastNameError = "";
    _emailError = "";
    _phoneError = "";
    _countryError = "";
    _vehicleNameError = "";
    _cityError = "";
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
  void dispose() {
    _countryController.dispose();
    super.dispose();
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
                        "${AppLocalizations.of(context)?.carLease}",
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
                      const AppFormsHeader(pageSlug: 'lease-cars'),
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
                                  initialValue: _lastName,
                                  readOnly: _isSessionValid,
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
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${AppLocalizations.of(context)?.nationality}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.selectNationality}",
                                  inputType: TextInputType.none,
                                  inputAction: TextInputAction.next,
                                  error: _countryError,
                                  postfixIcon: Assets.iconsArrowDropdown,
                                  readOnly: true,
                                  controller: _countryController,
                                  onClick: () {
                                    showCountryPicker(
                                        context: context,
                                        countryListTheme:
                                             CountryListThemeData(
                                                inputDecoration: InputDecoration(
                                                  label: null,
                                                  alignLabelWithHint: true,
                                                  fillColor: appSlate,
                                                  focusColor: appSlate,
                                                  filled: true,
                                                  hintText: "${AppLocalizations.of(context)?.searchCountry}",
                                                  hintStyle: Theme.of(context)
                                                      .primaryTextTheme
                                                      .titleSmall
                                                      ?.copyWith(
                                                      color: appGray,
                                                      fontWeight: FontWeight.normal),
                                                  prefixIcon: Padding(
                                                    padding: 12.horizontalPadding,
                                                    child: SvgPicture.asset(
                                                      Assets.iconsIcSearch,
                                                      colorFilter: const ColorFilter.mode(
                                                          appGray, BlendMode.srcIn),
                                                      width: 28,
                                                      height: 24,
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                  prefixIconConstraints: const BoxConstraints(
                                                      maxWidth: 52,
                                                      maxHeight: 36,
                                                      minWidth: 20,
                                                      minHeight: 20),
                                                  border: const OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.all(Radius.circular(8)),
                                                    borderSide:
                                                    BorderSide(color: appSlate, width: 0.5),
                                                  ),
                                                  focusedBorder: const OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.all(Radius.circular(8)),
                                                    borderSide:
                                                    BorderSide(color: appSlate, width: 0.5),
                                                  ),
                                                  enabledBorder: const OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.all(Radius.circular(8)),
                                                    borderSide:
                                                    BorderSide(color: appSlate, width: 0.5),
                                                  ),
                                                  disabledBorder: const OutlineInputBorder(
                                                    borderRadius:
                                                    BorderRadius.all(Radius.circular(8)),
                                                    borderSide:
                                                    BorderSide(color: appSlate, width: 0.5),
                                                  ),
                                                ),
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 24,
                                                    horizontal: 12),
                                                borderRadius: const BorderRadius.only(
                                                  topLeft: Radius.circular(24),
                                                  topRight: Radius.circular(24),
                                                )),
                                        useSafeArea: true,
                                        showPhoneCode: false,
                                        showSearch: true,
                                        onSelect: (country) {
                                          setState(() {
                                            _countryController.text =
                                                country.name;
                                          });
                                        });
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
                                  "${AppLocalizations.of(context)?.state}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.enterState}",
                                  inputAction: TextInputAction.next,
                                  error: _cityError,
                                  onUpdateInput: (city) => setState(() {
                                    _city = city;
                                  }),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.vehicle}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.vehicle}",
                        prefixIcon: Assets.iconsCarSideOutlined,
                        inputType: TextInputType.name,
                        inputAction: TextInputAction.next,
                        error: _vehicleNameError,
                        onUpdateInput: (vehicle) {
                          _vehicleName = vehicle;
                        },
                      ),
                      15.height,
                      Text(
                        "${AppLocalizations.of(context)?.specificRequirements}",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      4.height,
                      AppInputField(
                        hintText: "${AppLocalizations.of(context)?.yourMessage}",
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
                            } else if (_phone.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = "${AppLocalizations.of(context)?.enterValidPhoneError}";
                              });
                            } else if (_countryController.text.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _countryError = "${AppLocalizations.of(context)?.selectCountryError}";
                              });
                            }
                            else if (_city.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _countryError = null;
                                _cityError = "${AppLocalizations.of(context)?.selectStateError}";
                              });
                            }
                            else if (_vehicleName.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _countryError = null;
                                _cityError = null;
                                _vehicleNameError = "${AppLocalizations.of(context)?.selectVehicleError}";
                              });
                            } else if (_specRequirement.isEmpty) {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _countryError = null;
                                _cityError = null;
                                _specRequirementError =
                                    "${AppLocalizations.of(context)?.enterSpecificMessageError}";
                              });
                            } else {
                              setState(() {
                                _firstNameError = null;
                                _lastNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _countryError = null;
                                _cityError = null;
                                _specRequirementError = null;
                              });
                              //TODO: send data to server
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status: "${AppLocalizations.of(context)?.submittingForm}"));
                              viewModel
                                  .submitCarLeaseForm(
                                      firstName: _firstName,
                                      lastName: _lastName,
                                      email: _email,
                                      phone: _phone,
                                      country: _countryController.text,
                                      city: _city,
                                      vehicle: _vehicleName,
                                      message: _specRequirement)
                                  .then((_) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showAppDialog(
                                      dialog: AppSuccessDialog(
                                    title: "${AppLocalizations.of(context)?.formSubmittedSuccessfully}",
                                    message:
                                        "${AppLocalizations.of(context)?.carLeaseRequestReceived}",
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
