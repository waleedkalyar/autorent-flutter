import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class NoDataView extends StatelessWidget {
  final String? imagePath;
  final Widget? icon;
  final String? message;
  const NoDataView({super.key, this.icon, this.message, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
         icon ??  Image.asset(
          imagePath ??  Assets.imagesNotFound,
            width: 300,
            height: 200,
          ),
          6.height,
          Text(message ?? "${AppLocalizations.of(context)?.noDataFound}",
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontSize: 14)),
        ],
      ),
    );
  }
}
