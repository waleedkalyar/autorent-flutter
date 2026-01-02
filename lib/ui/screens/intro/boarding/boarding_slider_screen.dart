import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/intro/boarding/components/carousel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BoardingSliderScreen extends StatelessWidget {
  static const String route = "boarding";

  const BoardingSliderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle( SystemUiOverlayStyle.dark.copyWith(statusBarColor: appWhite));
    return const Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.0),
        child: Carousel(),
      )),
    );
  }
}
