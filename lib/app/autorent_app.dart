import 'package:autorent/app/view/autorent_app_view.dart';
import 'package:autorent/app/viewmodels/view_models_injection.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';

class AutorentApp extends StatelessWidget {
  const AutorentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const ReposInjection(
      child: ViewModelsInjection(
        child: AutorentAppView(),
      ),
    );
  }
}
