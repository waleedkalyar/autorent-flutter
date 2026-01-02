import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/home/sheets/components/country_picker_item.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class CountryPickerSheet extends StatelessWidget {
  final Function(CountryModel country) onCountrySelect;
  final bool codeMode;

  const CountryPickerSheet(
      {super.key, required this.onCountrySelect, this.codeMode = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: 16.allPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Container(
              width: 80,
              height: 4,
              decoration: BoxDecoration(
                  color: appGrayLight, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          12.height,
          Align(
            alignment: AlignmentDirectional.center,
            child: Text(
              "${AppLocalizations.of(context)?.change} ${codeMode ? '${AppLocalizations.of(context)?.code}' : '${AppLocalizations.of(context)?.country_cap}'}",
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
          ListView.builder(
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            itemBuilder: (ctx, index) {
              return CountryPickerItem(
                  codeMode: codeMode,
                  country:
                      PreferenceManager.getInstance().getAllCountries()[index],
                  onClick: (country) {
                    onCountrySelect(country);
                  });
            },
            itemCount: PreferenceManager.getInstance().getAllCountries().length,
          ),
        ],
      ),
    );
  }
}
