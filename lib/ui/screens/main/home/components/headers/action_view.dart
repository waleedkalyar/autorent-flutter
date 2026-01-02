import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/screens/main/home/sheets/country_picker_sheet.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/screens/main/notifications/notifications_screen.dart';
import 'package:autorent/ui/sheets/language/language_picker_sheet.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ActionView extends StatefulWidget {
  const ActionView({super.key});

  @override
  State<ActionView> createState() => _ActionViewState();
}

class _ActionViewState extends State<ActionView> {
  late CountryModel _currentCountry;

  @override
  void initState() {
    _currentCountry = PreferenceManager.getInstance().getCurrentCountry();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   // debugPrint("current country: languages ${_currentCountry.languages.length}");
    return Row(
      children: [
        _currentCountry.languages.length > 1
            ? InkWell(
                customBorder: const CircleBorder(),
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
                child: Container(
                  width: 28,
                  height: 22,
                  decoration: BoxDecoration(
                    border: Border.all(color: appBlack, width: 1.5),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4.0,vertical: 2.0),
                  child: SvgPicture.asset(
                    Assets.iconsLanguage,
                    width: 22,
                    height: 20,
                    colorFilter:
                        const ColorFilter.mode(appBlack, BlendMode.srcIn),
                  ),
                ),
              )
            : 0.width,
        12.width,
        InkWell(
          customBorder:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          onTap: () {
            context.showMyModelBottomSheet(
                bottomSheet: CountryPickerSheet(
                  onCountrySelect: (CountryModel country) {
                    context.read<HomeViewModel>().updateCountry(country);
                    setState(() {
                      Navigator.of(context).pop();
                      _currentCountry = country;
                    });
                  },
                ),
                dismissible: true,
                useSafeArea: true);
          },
          child: Row(
            children: [
              Material(
                elevation: 0.5,
                shadowColor: appBlue,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
                //borderRadius: BorderRadius.circular(4),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SvgPicture.network(
                    "$baseUrlWithProtocol/${_currentCountry.media?.path}",
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
              //const Icon(Icons.keyboard_arrow_down, color: appBlack, size: 28,)
            ],
          ),
        ),
        12.width,
        InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            //convertArbToCsv();
            Navigator.of(context).pushNamed(NotificationsScreen.route);
          },
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: SvgPicture.asset(
              Assets.iconsIcNotifications,
              width: 24,
              height: 24,
            ),
          ),
        ),
      ],
    );
  }
}