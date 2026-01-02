import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/notifications/components/notifications_list_view.dart';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  static const String route = "notifications";

  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhite,
      appBar: AppBar(
        backgroundColor: appWhite,
        surfaceTintColor: appWhite,
        centerTitle: true,
        leading: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {
              Navigator.of(context).pop();
            },
            child: const Padding(
              padding: EdgeInsets.all(4.0),
              child: Icon(
                Icons.arrow_back_ios_new,
                size: 22,
              ),
            )),
        title: Text(
          "${AppLocalizations.of(context)?.notifications}",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: appBlack, fontWeight: FontWeight.w700, fontSize: 20),
        ),
      ),
      body: const SafeArea(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: NotificationsListView(),
      )), // NotificationsTabView()
    );
  }
}
