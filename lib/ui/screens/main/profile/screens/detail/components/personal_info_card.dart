import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/app_outlined_button.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/sheets/change_password_sheet.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/sheets/update_personal_info_sheet.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class PersonalInfoCard extends StatelessWidget {
  final UserModel user;

  const PersonalInfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          color: appWhite, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${AppLocalizations.of(context)?.name}",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          4.height,
          AppInputField(
            hintText:  "${AppLocalizations.of(context)?.name}",
            readOnly: true,
            prefixIcon: Assets.iconsUserOutlined,
            inputType: TextInputType.name,
            inputAction: TextInputAction.next,
            initialValue: "${user.firstName ?? "N/A"} ${user.lastName ?? ""}",
            postfixIcon: Assets.iconsEditOutlined,
            postFixIconColor: appBlue,
            onPostFixIconClick: () {
              context.showMyModelBottomSheet(bottomSheet: const UpdatePersonalInfoSheet(), useSafeArea: true, dismissible: true);
            },
          ),
          6.height,
          Text(
            "${AppLocalizations.of(context)?.email_cap}",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          4.height,
          AppInputField(
            hintText: "${AppLocalizations.of(context)?.email_cap}",
            readOnly: true,
            initialValue: user.email ?? "N/A",
            prefixIcon: Assets.iconsEmailOutlined,
            inputType: TextInputType.emailAddress,
            inputAction: TextInputAction.next,
          ),
          6.height,
          Text(
            "${AppLocalizations.of(context)?.phoneNo}",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          4.height,
          AppInputField(
            hintText: "${AppLocalizations.of(context)?.phone}",
            readOnly: true,
            initialValue:  user.phone ?? "N/A",
            prefixIcon: Assets.iconsPhoneOutlined,
            postfixIcon: Assets.iconsEditOutlined,
            postFixIconColor: appBlue,
            onPostFixIconClick: () {
              context.showMyModelBottomSheet(bottomSheet: const UpdatePersonalInfoSheet(), useSafeArea: true, dismissible: true);
            },
          ),
          6.height,
          AppOutlinedButton(elevation: 0,color: appBlue,child: Text("${AppLocalizations.of(context)?.updatePassword}", style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appBlue),), onPressed: (){
          context.showMyModelBottomSheet(bottomSheet: const ChangePasswordSheet(), useSafeArea: true, dismissible: true);
          }),
          8.height,
        ],
      ),
    );
  }
}
