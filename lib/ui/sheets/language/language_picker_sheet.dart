import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/home/sheets/components/country_picker_item.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LanguagePickerSheet extends StatelessWidget {
  final Function(Locale locale) onLocaleSelect;

  const LanguagePickerSheet({super.key, required this.onLocaleSelect});

  @override
  Widget build(BuildContext context) {
    List<Language> languages = PreferenceManager.getInstance().getCurrentCountry().languages;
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
              "${AppLocalizations.of(context)?.changeLanguage}",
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
              return ListTile(
                onTap: () =>
                    onLocaleSelect(Locale(languages[index].slug ?? "en")),//AppLocalizations.supportedLocales[index]
                leading: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: appBlack, width: 1)),
                  child: SvgPicture.asset(
                    (languages[index].slug ?? "en")
                        .iso2ToLanguageIconPath(),
                    width: 20,
                    height: 20,
                    colorFilter:
                        const ColorFilter.mode(appBlack, BlendMode.srcIn),
                  ),
                ),
                title: Text(
                  "${languages[index].title}",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                ),
              );
            },
            itemCount: languages.length,
          ),
        ],
      ),
    );
  }
}
