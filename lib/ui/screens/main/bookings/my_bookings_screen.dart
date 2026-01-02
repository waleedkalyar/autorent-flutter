import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/bookings/components/bookings_list_view.dart';
import 'package:autorent/ui/screens/main/bookings/components/login_car_view.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<AppViewModel>().setSelectedPageWithoutNotify(0);
    return Scaffold(
      backgroundColor: appSlate,
      appBar: AppBar(
        backgroundColor: appSlate,
        surfaceTintColor: appSlate,
        centerTitle: true,
        title: Text(
          "${AppLocalizations.of(context)?.myBookings}",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: appBlack, fontWeight: FontWeight.w700, fontSize: 20),
        ),
      ),
      body: SafeArea(
        child: Selector<ProfileViewModel, bool>(
            builder: (_, isLoggedIn, __) {
              return isLoggedIn
                  ? const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: BookingsListView(),
                  )//BookingTabsView()
                  : const Center(
                      child: LoginCarView(),
                    );
            },
            selector: (_, vm) => vm.isUserLoggedIn()),
      ),
    );
  }
}
