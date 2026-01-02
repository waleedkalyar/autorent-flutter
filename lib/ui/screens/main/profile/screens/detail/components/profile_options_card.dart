import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/profile/pages/delete/delete_account_page.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class ProfileOptionsCard extends StatelessWidget {
  const ProfileOptionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
    color: appWhite, borderRadius: BorderRadius.circular(8)),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    4.height,
      AppFilledButton(
        color: appRed,
        onPressed: (){
          context.showMyModelBottomSheet(bottomSheet: const DeleteAccountPage());
        },
        child: Text("${AppLocalizations.of(context)?.deleteMyAccount}", style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appWhite),),
      ),
      4.height,

    ]),);
  }
}
