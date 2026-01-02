import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/screens/main/home/components/headers/action_view.dart';
import 'package:flutter/material.dart';

class LogoView extends StatelessWidget {
  const LogoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          Assets.logoAppLogo,
          width: 125,
          height: 40,
        ),
        Expanded(child: Container()),
        const ActionView()
      ],
    );
  }
}
