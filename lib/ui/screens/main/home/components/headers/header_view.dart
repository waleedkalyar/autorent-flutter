
import 'package:autorent/ui/screens/main/home/components/headers/logo_view.dart';
import 'package:flutter/material.dart';

class HeaderView extends StatelessWidget {
  const HeaderView({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO: check if logged in show user view else show logo view.
    return const LogoView();
  }
}
