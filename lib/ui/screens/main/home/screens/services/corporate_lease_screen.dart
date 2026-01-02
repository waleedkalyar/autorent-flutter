import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_forms_header.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/screens/main/home/screens/services/components/vehicle_cat_check_list.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:data/lib.dart';

class CorporateLeaseScreen extends StatefulWidget {
  static const String route = "corporate-lease";

  const CorporateLeaseScreen({super.key});

  @override
  State<CorporateLeaseScreen> createState() => _CorporateLeaseScreenState();
}

class _CorporateLeaseScreenState extends State<CorporateLeaseScreen> {
  late String _name,
      _companyName,
      _email,
      _phone,
      _vehicleInterested,
      _numberVehicles,
      _selectedCategories,
      _specRequirement;
  late String? _nameError,
      _companyNameError,
      _emailError,
      _phoneError,
      _vehicleInterestedError,
      _numberVehiclesError,
      _specRequirementError;

  late ProfileViewModel viewModel;
  bool _isSessionValid = false;

  @override
  void initState() {
    viewModel = Provider.of(context, listen: false);
    _name = "";
    _companyName = "";
    _email = "";
    _phone = "";
    _selectedCategories = "";
    _vehicleInterested = "";
    _numberVehicles = "";
    _specRequirement = "";
    _nameError = "";
    _companyNameError = "";
    _emailError = "";
    _phoneError = "";
    _vehicleInterestedError = "";
    _numberVehiclesError = "";
    _specRequirementError = "";

    _isSessionValid = viewModel.isUserLoggedIn();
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
                        "${AppLocalizations.of(context)?.corporateLeaseTitle}",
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
                      const AppFormsHeader(pageSlug: 'corporate-leasing'),
                      Row(
                        children: [
                          Text(
                            "${AppLocalizations.of(context)?.sendUsYourEnquiry}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontSize: 16, fontWeight: FontWeight.w700),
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
                                  "${AppLocalizations.of(context)?.name}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.name}",
                                  initialValue: _name,
                                  readOnly: _isSessionValid,
                                  prefixIcon: Assets.iconsUserOutlined,
                                  inputType: TextInputType.name,
                                  inputAction: TextInputAction.next,
                                  error: _nameError,
                                  onUpdateInput: (name) {
                                    _name = name;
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
                                  "${AppLocalizations.of(context)?.companyName}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.companyName}",
                                  prefixIcon: Assets.iconsCompanyOutlined,
                                  inputType: TextInputType.name,
                                  inputAction: TextInputAction.next,
                                  error: _companyNameError,
                                  onUpdateInput: (company) {
                                    _companyName = company;
                                  },
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      12.height,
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
                      12.height,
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
                            "${AppLocalizations.of(context)?.requirement}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontSize: 16, fontWeight: FontWeight.w700),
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
                                  "${AppLocalizations.of(context)?.vehicleInterestedIn}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.vehicle}",
                                  prefixIcon: Assets.iconsCarSideOutlined,
                                  inputType: TextInputType.name,
                                  inputAction: TextInputAction.next,
                                  error: _vehicleInterestedError,
                                  onUpdateInput: (vehicles) {
                                    _vehicleInterested = vehicles;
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
                                  "${AppLocalizations.of(context)?.numberOfVehicles}",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                                4.height,
                                AppInputField(
                                  hintText: "${AppLocalizations.of(context)?.noVehicles}",
                                  prefixIcon: Assets.iconsNumberOutlined,
                                  inputType:
                                      const TextInputType.numberWithOptions(
                                          signed: true),
                                  inputFormats: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  inputAction: TextInputAction.next,
                                  error: _numberVehiclesError,
                                  onUpdateInput: (numbers) {
                                    _numberVehicles = numbers;
                                  },
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      10.height,
                      Row(
                        children: [
                          Text(
                            "${AppLocalizations.of(context)?.vehicleCategory}",
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                    fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                          12.width,
                          const Expanded(
                            child: Divider(
                              thickness: 0.7,
                              color: appGrayLight,
                            ),
                          ),
                        ],
                      ),
                      12.height,
                      VehicleCatCheckList(
                        onUpdateCats: (cats) {
                         // print(cats);
                          setState(() {
                            _selectedCategories = cats.entries
                                .where((e) => e.value)
                                .map((e) => e.key)
                                .join(", ");
                          });
                        },
                      ),
                      12.height,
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
                            if (_name.isEmpty) {
                              setState(() {
                                _nameError = "${AppLocalizations.of(context)?.enterNameError}";
                              });
                            } else if (_companyName.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _companyNameError = "${AppLocalizations.of(context)?.enterCompanyNameError}";
                              });
                            } else if (_email.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = "${AppLocalizations.of(context)?.enterValidEmailError}";
                              });
                            } else if (_phone.isEmpty  || _phone.length<(PreferenceManager.getInstance().getCurrentCountry().phoneLength ?? 0)) {
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = null;
                                _phoneError = "${AppLocalizations.of(context)?.enterValidPhoneError}";
                              });
                            } else if (_vehicleInterested.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _vehicleInterestedError =
                                    "${AppLocalizations.of(context)?.enterVehicleError}";
                              });
                            } else if (_numberVehicles.isEmpty) {
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _vehicleInterestedError = null;
                                _numberVehiclesError = "${AppLocalizations.of(context)?.enterNumberError}";
                              });
                            } else if (_selectedCategories.isEmpty ||
                                _selectedCategories.split(",").isEmpty) {
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _vehicleInterestedError = null;
                                _numberVehiclesError = null;
                                context.showSnack(
                                    message:
                                        "${AppLocalizations.of(context)?.selectCategoryError}");
                              });
                            } else if (_specRequirement.isEmpty) {
                              //print(_selectedCategories);
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _vehicleInterestedError = null;
                                _numberVehiclesError = null;
                                _specRequirementError =
                                    "${AppLocalizations.of(context)?.enterSpecificMessageError}";
                              });
                            } else {
                              setState(() {
                                _nameError = null;
                                _companyNameError = null;
                                _emailError = null;
                                _phoneError = null;
                                _vehicleInterestedError = null;
                                _numberVehiclesError = null;
                                _specRequirementError = null;
                              });
                              //TODO: send data to server
                              context.showProgressDialog(
                                  dialog:  WaitingDialog(
                                      status: "${AppLocalizations.of(context)?.submittingForm}"));
                              viewModel
                                  .submitCorporateLeaseForm(
                                      name: _name,
                                      companyName: _companyName,
                                      email: _email,
                                      phone: _phone,
                                      vehicleInterestedIn: _vehicleInterested,
                                      numberVehicles: _numberVehicles,
                                      vehicleCategory: _selectedCategories,
                                      message: _specRequirement)
                                  .then((_) {
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                  context.showAppDialog(
                                      dialog: AppSuccessDialog(
                                    title: "${AppLocalizations.of(context)?.formSubmittedSuccessfully}",
                                    message:
                                        "${AppLocalizations.of(context)?.corporateLeaseRequestReceived}",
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
