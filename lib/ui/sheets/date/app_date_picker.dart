import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppDatePicker extends StatelessWidget {
 final Function(DateTime datetime) onDateTimeChange;
  const AppDatePicker({super.key, required this.onDateTimeChange});

  @override
  Widget build(BuildContext context) {
    DateTime dateTime = DateTime.now();
    return Container(
      padding: 16.allPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Container(
              width: 80,
              height: 4,
              decoration: BoxDecoration(
                  color: appGrayLight,
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),
          12.height,
          Align(
            alignment: AlignmentDirectional.center,
            child: Text(
              "${AppLocalizations.of(context)?.selectDate}",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
            ),
          ),
          8.height,
          const Divider(
            thickness: 0.7,
            color: appGrayLight,
          ),
          12.height,
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.2,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              onDateTimeChanged: (value) {
               dateTime = value;
              },
            ),
          ),
          15.height,
          AppFilledButton(child: Text("${AppLocalizations.of(context)?.done}", style: Theme.of(context).textTheme.labelLarge?.copyWith(color: appWhite),), onPressed: (){
            onDateTimeChange(dateTime);
            Navigator.of(context).pop();
          }),
          25.height,
      ],),
    );
  }
}
