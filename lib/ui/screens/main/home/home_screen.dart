import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/home/components/home_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle( SystemUiOverlayStyle.dark.copyWith(statusBarColor: appWhite));
    return const Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
        child: HomeView(),
      ),
    );
  }
}
