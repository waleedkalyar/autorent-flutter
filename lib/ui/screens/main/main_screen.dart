import 'dart:io';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/dialogs/app_decision_dialog.dart';
import 'package:autorent/ui/screens/auth/login/login_screen.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_screen.dart';
import 'package:autorent/ui/screens/main/home/home_screen.dart';
import 'package:autorent/ui/screens/main/profile/profile_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class MainScreen extends StatefulWidget {
  static const String route = "main";

  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with WidgetsBindingObserver {
  final List<Widget> _pages = [];
  int _selectedPage = 0;

  late AppViewModel vm = context.read<AppViewModel>();

  @override
  void initState() {
    _pages.add(const HomeScreen());
    _pages.add(const MyBookingsScreen());
    _pages.add(const ProfileScreen());

    vm.addListener(() {});
    context.read<AppViewModel>().checkAppleAnfGooglePayAvailability();
    context.read<AppViewModel>().isNeedToUpdateApp();

    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm.isNeedToUpdate.addListener(_onNeedToUpdate);
      vm.addListener(_onSelectedPageChange);
    });

    super.initState();
  }




  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    context.read<AppViewModel>().isNeedToUpdateApp();
    if (state == AppLifecycleState.resumed) {
      //debugPrint("App resumed recalled google apple pay availability");
      context.read<AppViewModel>().checkAppleAnfGooglePayAvailability();
    }
  }

  void _onNeedToUpdate() async {

    if (vm.isNeedToUpdate.value != null) {
      if(vm.remindMeLater == false) {
        vm.remindMeLater = true;
        showUpdateDialog();
      }
    }
  }

  void showUpdateDialog(){
    context.showAppDialog(
        dismisable: vm.isNeedToUpdate.value?.isForceUpdate == false,
        dialog: AppDecisionDialog(
          assetIcon: Assets.iconsDownloadArrow,
          iconCircleColor: (vm.isNeedToUpdate.value?.isForceUpdate == false)
              ? appBlue
              : appRed,
          title: vm.isNeedToUpdate.value?.title ?? "${AppLocalizations.of(context)?.updateAvailable}",
          message: vm.isNeedToUpdate.value?.description ??
              "${AppLocalizations.of(context)?.updateLocalMessage}",
          buttonText: "${AppLocalizations.of(context)?.updateNow}",
          cancelText: "${AppLocalizations.of(context)?.remindMeLater}",
          buttonColor: (vm.isNeedToUpdate.value?.isForceUpdate == false)
              ? appBlue
              : appRed,
          cancelColor: appYellow,
          showCancelButton: (vm.isNeedToUpdate.value?.isForceUpdate ==
              false),
          onButtonClick: () async {
            final Uri url = Platform.isAndroid
                ? Uri.parse(
                "https://play.google.com/store/apps/details?id=$playStoreId")
                : Uri.parse("https://apps.apple.com/app/id$appleId");

            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            } else {
              if (context.mounted) {
                context.showSnack(message: "Unable to launch app store");
              }
            }
          },
        ));
  }

  void _onSelectedPageChange() {
    setState(() {
      _selectedPage = context.read<AppViewModel>().selectedPage;
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    vm.removeListener(_onSelectedPageChange);
    vm.removeListener(_onNeedToUpdate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhite,
      bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: appBlue,
          unselectedItemColor: appGray,
          iconSize: 24,
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedPage,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          unselectedLabelStyle: Theme.of(context).textTheme.bodySmall,
          selectedLabelStyle:
              Theme.of(context).textTheme.bodySmall?.copyWith(color: appBlue),
          selectedIconTheme:
              Theme.of(context).iconTheme.copyWith(color: appBlack),
          unselectedIconTheme:
              Theme.of(context).iconTheme.copyWith(color: appBlack),
          onTap: (index) {
            if(PreferenceManager.getInstance().getSession().plainTextToken.isEmpty && index == 1){
             Navigator.of(context).pushNamed(LoginScreen.route);
            } else {
              setState(() {
                _selectedPage = index;
              });
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.iconsHomeOutlined,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                colorFilter: const ColorFilter.mode(appGray, BlendMode.srcIn),
              ),
              activeIcon: SvgPicture.asset(
                Assets.iconsHomeFilled,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
              ),
              label: "${AppLocalizations.of(context)?.home}",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.iconsBookingOutlined,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                colorFilter: const ColorFilter.mode(appGray, BlendMode.srcIn),
              ),
              activeIcon: SvgPicture.asset(
                Assets.iconsBookingFilled,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
              ),
              label: "${AppLocalizations.of(context)?.bookings}",
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.iconsPersonOutlined,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                colorFilter: const ColorFilter.mode(appGray, BlendMode.srcIn),
              ),
              activeIcon: SvgPicture.asset(
                Assets.iconsPersonFilled,
                width: 24,
                height: 24,
                fit: BoxFit.fill,
                colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
              ),
              label: "${AppLocalizations.of(context)?.profile}",
            ),
          ]),
      body: _pages[_selectedPage],
    );
  }
}
