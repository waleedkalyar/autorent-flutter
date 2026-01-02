import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/home/sheets/country_picker_sheet.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/sheets/language/language_picker_sheet.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class CountryCurrencyView extends StatefulWidget {
  const CountryCurrencyView({super.key});

  @override
  State<CountryCurrencyView> createState() => _CountryCurrencyViewState();
}

class _CountryCurrencyViewState extends State<CountryCurrencyView> {
  late CountryModel country;
  late bool hasCountryMultilanguage;

  @override
  void initState() {
    country = PreferenceManager.getInstance().getCurrentCountry();
    hasCountryMultilanguage = country.languages.length > 2;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text.rich(
                textDirection: Directionality.of(context),
                TextSpan(children: [
              WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: SvgPicture.asset(
                    Assets.iconsWorldOutlined,
                    width: 18,
                    height: 18,
                  )),
                  //WidgetSpan(child: 7.width),
                  const TextSpan(text: '\u00A0\u00A0'),
              TextSpan(
                  text: "${AppLocalizations.of(context)?.country}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
            ])),
            InkWell(
              customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
              onTap: () {
                context.showMyModelBottomSheet(
                    bottomSheet: CountryPickerSheet(
                      onCountrySelect: (CountryModel country) {
                        PreferenceManager.getInstance()
                            .saveCurrentCountryInPref(country);
                        context.read<ProfileViewModel>().forceRebuild();
                        setState(() {
                          this.country = country;
                          Navigator.of(context).pop();
                        });
                      },
                    ),
                    dismissible: true,
                    useSafeArea: true);
              },
              child: Text.rich(TextSpan(children: [
                TextSpan(
                    text: country.name,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontSize: 16, color: appGrayDark)),
                //WidgetSpan(child: 7.width),
                const TextSpan(text: '\u00A0\u00A0'),
                const WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: appGrayDark,
                    )),
              ])),
            ),
          ],
        ),
        8.height,
        const Divider(
          thickness: 0.7,
          color: appSlate,
        ),
        8.height,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text.rich(TextSpan(children: [
              WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: SvgPicture.asset(
                    Assets.iconsCurrencyOutlined,
                    width: 18,
                    height: 18,
                  )),
              //WidgetSpan(child: 7.width),
              const TextSpan(text: '\u00A0\u00A0'),
              TextSpan(
                  text:  "${AppLocalizations.of(context)?.currency}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
            ])),
            InkWell(
              customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
              onTap: () {
                context.showMyModelBottomSheet(
                    bottomSheet: CountryPickerSheet(
                      onCountrySelect: (CountryModel country) {
                        PreferenceManager.getInstance()
                            .saveCurrentCountryInPref(country);
                        setState(() {
                          this.country = country;
                          Navigator.of(context).pop();
                        });
                      },
                    ),
                    dismissible: true,
                    useSafeArea: true);
              },
              child: Text.rich(TextSpan(children: [
                TextSpan(
                    text: country.currency,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontSize: 16, color: appGrayDark)),
                //WidgetSpan(child: 7.width),
                const TextSpan(text: '\u00A0\u00A0'),
                const WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: appGrayDark,
                    )),
              ])),
            ),
          ],
        ),
        8.height,
        const Divider(
          thickness: 0.7,
          color: appSlate,
        ),
        hasCountryMultilanguage ?  8.height  : 0.height,
        hasCountryMultilanguage ? Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text.rich(TextSpan(children: [
              WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: SvgPicture.asset(
                    Assets.iconsLanguage,
                    width: 18,
                    height: 18,
                  )),
              //WidgetSpan(child: 7.width),
              const TextSpan(text: '\u00A0\u00A0'),
              TextSpan(
                  text:  "${AppLocalizations.of(context)?.language}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
            ])),
            InkWell(
              customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
              onTap: () {
                context.showMyModelBottomSheet(
                    bottomSheet: LanguagePickerSheet(
                      onLocaleSelect: (Locale locale) {
                        // debugPrint("locale selected: $locale");
                        context.read<AppViewModel>().updateLocale(locale);
                        Navigator.of(context).pop();
                      },
                    ),
                    dismissible: true,
                    useSafeArea: true);
              },
              child: Text.rich(TextSpan(children: [
                TextSpan(
                    text: country.languages.firstWhere((lang) => lang.slug == PreferenceManager.getInstance().getCurrentLocale().languageCode, orElse: () => country.languages.first).title ,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontSize: 16, color: appGrayDark)),
                //WidgetSpan(child: 7.width),
                const TextSpan(text: '\u00A0\u00A0'),
                const WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: appGrayDark,
                    )),
              ])),
            ),
          ],
        )  : 0.height,
        hasCountryMultilanguage ?  8.height  : 0.height,
        hasCountryMultilanguage ? const Divider(
          thickness: 0.7,
          color: appSlate,
        ) : 0.height,
      ],
    );
  }
}
