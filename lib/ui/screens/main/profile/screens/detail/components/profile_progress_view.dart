import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class ProfileProgressView extends StatelessWidget {
  final double progress;

  const ProfileProgressView({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          color: appWhite, borderRadius: BorderRadius.circular(8)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          progress< 1.0 ? "${AppLocalizations.of(context)?.completeYourProfile}" : "${AppLocalizations.of(context)?.profileCompleted}",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontSize: 18, fontWeight: FontWeight.w800, color: appBlack),
        ),
        4.height,
        Text(
        progress< 1.0 ? "${AppLocalizations.of(context)?.completeProfileMsg}" : "${AppLocalizations.of(context)?.profileCompletedMsg}",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
        ),
        12.height,
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "${(progress * 100).round()}%",
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: appBlack, fontWeight: FontWeight.bold),
            ),
            8.width,
            Expanded(
                child: LinearProgressIndicator(
              backgroundColor: appGrayLight,
              value: progress,
              minHeight: 6,
              color: appBlue,
              borderRadius: BorderRadius.circular(6),
            ))
          ],
        )
      ]),
    );
  }
}
