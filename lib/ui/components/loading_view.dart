import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Card(
        color: appWhite,
        elevation: 0.02,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  strokeCap: StrokeCap.round,
                  color: appGrayLight,
                  valueColor: AlwaysStoppedAnimation(appBlue),
                ),
              ),
              8.height,
              Text("${AppLocalizations.of(context)?.loadingData}",
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
