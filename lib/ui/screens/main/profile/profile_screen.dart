import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/profile/components/profile_menu_view.dart';
import 'package:autorent/ui/screens/main/profile/components/user_card_view.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      appBar: AppBar(
        backgroundColor: appSlate,
        surfaceTintColor: appSlate,
        centerTitle: true,
        title: Text(
          "${AppLocalizations.of(context)?.profile}",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: appBlack, fontWeight: FontWeight.w700, fontSize: 20),
        ),
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 8),
        child: SingleChildScrollView(
          child: Column(
            children: [const UserCardView(), 12.height, const ProfileMenuView()],
          ),
        ),
      )),
    );
  }
}
