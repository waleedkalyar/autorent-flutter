import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChangePasswordSheet extends StatefulWidget {

  const ChangePasswordSheet({super.key});

  @override
  State<ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends State<ChangePasswordSheet> {
  late String _password, _confirmPassword;
  String? _passwordError, _confirmPasswordError;

  late CredentialsUpdateViewModel viewModel;

  bool _isUpdating = false;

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
    return SingleChildScrollView(
        padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 42,),
      child: Container(
        decoration: BoxDecoration(
            color: appWhite, borderRadius: BorderRadius.circular(24)),
        child: Wrap(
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
                "${AppLocalizations.of(context)?.updatePassword}",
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
            Text(
              "${AppLocalizations.of(context)?.email_cap}",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            4.height,
            AppInputField(
              hintText: "${AppLocalizations.of(context)?.email_cap}",
              initialValue: PreferenceManager.getInstance().getSession().email,
              readOnly: true,
              prefixIcon: Assets.iconsEmailOutlined,
              inputType: TextInputType.emailAddress,
              inputAction: TextInputAction.next,
            ),
            const Padding(padding: EdgeInsets.symmetric(vertical: 30)),
            Text(
              "${AppLocalizations.of(context)?.password}",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            4.height,
            AppInputField(
              hintText: "${AppLocalizations.of(context)?.password}",
              prefixIcon: Assets.iconsPasswordOutlined,
              isPassword: true,
              inputType: TextInputType.visiblePassword,
              inputAction: TextInputAction.next,
              error: _passwordError,
              onUpdateInput: (password) => setState(() {
                _password = password;
              }),
            ),
            const Padding(padding: EdgeInsets.symmetric(vertical: 30)),
            Text(
              "${AppLocalizations.of(context)?.confirmPassword}",
              style: Theme.of(context).textTheme.labelLarge,
            ),

            AppInputField(
              hintText: "${AppLocalizations.of(context)?.confirmPassword}",
              prefixIcon: Assets.iconsPasswordOutlined,
              isPassword: true,
              inputType: TextInputType.visiblePassword,
              inputAction: TextInputAction.next,
              error: _confirmPasswordError,
              onUpdateInput: (confirmPassword) => setState(() {
                _confirmPassword = confirmPassword;
              }),
            ),
            const Padding(padding: EdgeInsets.symmetric(vertical: 35)),
            AppFilledButton(
                onPressed: () {
                  if (_password.isEmpty || _password.length < 8) {
                    setState(() {
                      _passwordError =
                      "${AppLocalizations.of(context)?.minPasswordError}";
                    });
                  } else if (_confirmPassword != _password) {
                    setState(() {
                      _passwordError = null;
                      _confirmPasswordError = "${AppLocalizations.of(context)?.passwordNotMatch}";
                    });
                  } else {
                    setState(() {
                      _passwordError = null;
                      _confirmPasswordError = null;
                      _isUpdating = true;
                    });

                    viewModel.updatePassword(_password, _confirmPassword).then(
                        (message) {
                      if (context.mounted) {
                        setState(() {
                          _isUpdating = false;
                        });

                        Navigator.of(context).pop();
                        // context.showSnack(message: message);
                        context.showAppDialog(
                            dialog: AppSuccessDialog(
                          title: "${AppLocalizations.of(context)?.passwordUpdated}",
                          message: message,
                          buttonText: "${AppLocalizations.of(context)?.thankYou}",
                          onButtonClick: () {},
                        ));
                      }
                    }, onError: (e) {
                      setState(() {
                        _isUpdating = false;
                      });
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        context.showSnack(message: e);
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
                    "${AppLocalizations.of(context)?.updatePassword}",
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(color: appWhite),
                      )),
            36.height,
          ],
        ),
      ),
    );
  }
}
