import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/vm/profile_detail_view_model.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UpdatePersonalInfoSheet extends StatefulWidget {
  const UpdatePersonalInfoSheet({super.key});

  @override
  State<UpdatePersonalInfoSheet> createState() =>
      _UpdatePersonalInfoSheetState();
}

class _UpdatePersonalInfoSheetState extends State<UpdatePersonalInfoSheet> {
  late String _firstName,
      _lastName, _phone;

  late String? _firstNameError,
      _lastNameError, _phoneError;

  late ProfileDetailViewModel viewModel;
  bool _isUpdating = false;

  @override
  void initState() {
    viewModel = context.read();
    _firstName = viewModel.getUserInfo().firstName ?? "";
    _lastName = viewModel.getUserInfo().lastName ?? "";
    _phone = viewModel.getUserInfo().phone ??  "";
    _firstNameError = null;
    _lastNameError = null;
    _phoneError = null;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
      left: 12,
      right: 12,
      top: 12,
      bottom: MediaQuery.of(context).viewInsets.bottom + 42,
    ),
      child: Container(
        decoration: BoxDecoration(
            color: appWhite, borderRadius: BorderRadius.circular(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: AlignmentDirectional.center,
              child: Container(
                width: 80,
                height: 4,
                decoration: BoxDecoration(
                    color: appGrayLight, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const Padding(padding: EdgeInsets.symmetric(vertical: 8)),
            Align(
              alignment: AlignmentDirectional.center,
              child: Text(
                "${AppLocalizations.of(context)?.updatePersonalInformation}",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
              ),
            ),
            8.height,
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            const Padding(padding: EdgeInsets.symmetric(vertical: 12)),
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
            6.height,
            Text(
              "${AppLocalizations.of(context)?.email_cap}",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            4.height,
            AppInputField(
              hintText: "${AppLocalizations.of(context)?.email_cap}",
              initialValue: viewModel.getSessionInfo().email,
              readOnly: true,
              enabled: false,
              prefixIcon: Assets.iconsEmailOutlined,
              inputType: TextInputType.emailAddress,
              inputAction: TextInputAction.next,
              postfixIcon:  Assets.iconsShieldCheckOutlined,
              postFixIconColor: appGreen,
            ),
            6.height,
            Text(
                "${AppLocalizations.of(context)?.phoneNo}",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            4.height,
            AppInputField(
              hintText: "${AppLocalizations.of(context)?.phone}",
              initialValue: _phone,
              prefixIcon: Assets.iconsPhoneOutlined,
              error: _phoneError,
              onUpdateInput: (phone) {
                _phone = phone;
              },
            ),
             Container(height: 16,),
            AppFilledButton(
                onPressed: () {
                  if (_firstName.isEmpty) {
                    setState(() {
                      _firstNameError = "${AppLocalizations.of(context)?.fistNameEmptyError}";
                    });
                  }  else if (_lastName.isEmpty) {
                    setState(() {
                      _firstNameError = null;
                      _lastNameError = "${AppLocalizations.of(context)?.lastNameEmptyError}";
                    });
                  }
                  else if (_phone.isEmpty || !_phone.isValidPhoneNumberWithCode()) {
                    setState(() {
                      _firstNameError = null;
                      _lastNameError = null;
                      _phoneError = "${AppLocalizations.of(context)?.phoneEmptyValidError}";
                    });
                  } else {
                    setState(() {
                      _firstNameError = null;
                      _lastNameError = null;
                      _phoneError = null;
                      _isUpdating = true;
                    });
                    viewModel.updateUserInfo(_firstName, _lastName, _phone).then((msg){
                      if(context.mounted){
                        setState(() {
                          _isUpdating = false;
                        });
                        context.showSnack(message: msg);
                        context.read<ProfileViewModel>().refreshLogin();
                        Navigator.of(context).pop();
                      }
                    }, onError: (e){
                      if(context.mounted){
                        setState(() {
                          _isUpdating = false;
                        });
                        context.showSnack(message: e.toString());
                        Navigator.of(context).pop();
                      }
                    });
                  }
                },
                child: _isUpdating
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: appWhite,
                          strokeWidth: 2,
                        ))
                    : Text(
                        "${AppLocalizations.of(context)?.updateInformation}",
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(color: appWhite),
                      )),
          ],
        ),
      ),
    );
  }
}
