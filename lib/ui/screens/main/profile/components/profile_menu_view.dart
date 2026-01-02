import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/dialogs/app_logout_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/profile/components/country_currency_view.dart';
import 'package:autorent/ui/screens/main/profile/pages/contact_us_screen.dart';
import 'package:autorent/ui/screens/main/profile/pages/feedback_screen.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent/ui/utils/review_launcher.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ProfileMenuView extends StatelessWidget {
  const ProfileMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileViewModel viewModel = Provider.of(context, listen: false);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
          color: appWhite, borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          8.height,
          const CountryCurrencyView(),
          8.height,
          InkWell(
            customBorder:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            onTap: () {
              Navigator.of(context).pushNamed(ContactUsScreen.route);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                    textDirection: Directionality.of(context),
                    TextSpan(children: [
                  WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: SvgPicture.asset(
                        Assets.iconsMicSupportOutlined,
                        width: 18,
                        height: 18,
                      )),
                      //WidgetSpan(child: 7.width),
                      const TextSpan(text: '\u00A0\u00A0'),
                  TextSpan(
                      text:  "${AppLocalizations.of(context)?.contactUs}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
                ])),
                Text.rich(TextSpan(children: [
                  TextSpan(
                      text: "",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, color: appGrayDark)),
                  WidgetSpan(child: 4.width),
                  const WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: appGrayDark,
                      )),
                ])),
              ],
            ),
          ),
          8.height,
          const Divider(
            thickness: 0.7,
            color: appSlate,
          ),
          8.height,
          InkWell(
            customBorder:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            onTap: () {
              context.showAppDialog(
                  dismisable: true,
                  dialog: AppSuccessDialog(
                    assetIcon: Assets.iconsCall,
                    title:  "${AppLocalizations.of(context)?.callUsNow}",
                    message:
                    "${AppLocalizations.of(context)?.callDialogMessage}",
                    buttonText:  "${AppLocalizations.of(context)?.callNowBtn}",
                    onButtonClick: () {
                      launchUrlString(
                          "tel://${PreferenceManager.getInstance().getCurrentCountry().phoneNumber}");
                    },
                  ));
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                    textDirection: Directionality.of(context),
                    TextSpan(children: [
                  WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: SvgPicture.asset(
                        Assets.iconsCall,
                        width: 20,
                        height: 20,
                      )),
                  //WidgetSpan(child: 7.width),
                      const TextSpan(text: '\u00A0\u00A0'),
                  TextSpan(
                      text:  "${AppLocalizations.of(context)?.callUs}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
                ])),
                Text.rich(TextSpan(children: [
                  TextSpan(
                      text: "",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, color: appGrayDark)),
                  WidgetSpan(child: 4.width),
                  const WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: appGrayDark,
                      )),
                ])),
              ],
            ),
          ),
          8.height,
          const Divider(
            thickness: 0.7,
            color: appSlate,
          ),
          8.height,
          InkWell(
            customBorder:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            onTap: () {
              Navigator.of(context).pushNamed(FeedbackScreen.route);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                    textDirection: Directionality.of(context),
                    TextSpan(children: [
                  WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: SvgPicture.asset(
                        Assets.iconsFeedbackOutlined,
                        width: 18,
                        height: 18,
                      )),
                      //WidgetSpan(child: 7.width),
                      const TextSpan(text: '\u00A0\u00A0'),
                  TextSpan(
                      text:  "${AppLocalizations.of(context)?.feedback}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
                ])),
                Text.rich(TextSpan(children: [
                  TextSpan(
                      text: "",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, color: appGrayDark)),
                  WidgetSpan(child: 4.width),
                  const WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: appGrayDark,
                      )),
                ])),
              ],
            ),
          ),
          8.height,
          const Divider(
            thickness: 0.7,
            color: appSlate,
          ),
          8.height,
          InkWell(
            onTap: () async {
              InAppReview inAppReview = InAppReview.instance;
              if (await inAppReview.isAvailable()) {
                await inAppReview.requestReview();
              } else {
                await ReviewLauncher.openStoreReviewPage();
              }

              //   context.showAppDialog(
              //     dialog: const AppSuccessDialog(
              //   assetIcon: Assets.iconsRateStarFlare,
              //   title: "Rate AutoRent",
              //   message:
              //       "We will rate the app after publishing.\nNote: this dialog is just for test purpose.",
              //   buttonText: "I Understand",
              // ));
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text.rich(
                    textDirection: Directionality.of(context),
                    TextSpan(children: [
                  WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: SvgPicture.asset(
                        Assets.iconsStarOutlined,
                        width: 18,
                        height: 18,
                      )),
                      //WidgetSpan(child: 7.width),
                      const TextSpan(text: '\u00A0\u00A0'),
                  TextSpan(
                      text:  "${AppLocalizations.of(context)?.rateUs}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600))
                ])),
                Text.rich(TextSpan(children: [
                  TextSpan(
                      text: "",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, color: appGrayDark)),
                  WidgetSpan(child: 4.width),
                  const WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: appGrayDark,
                      )),
                ])),
              ],
            ),
          ),
          8.height,
          Selector<ProfileViewModel, bool>(
              builder: (_, isLoggedIn, __) {
                return isLoggedIn
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(
                            thickness: 0.7,
                            color: appSlate,
                          ),
                          8.height,
                          InkWell(
                            customBorder: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4))),
                            onTap: () => context.showMyModelBottomSheet(
                              bottomSheet: AppLogoutDialog(onLogout: () {
                                viewModel.logout();
                              }),
                              useSafeArea: true,
                              dismissible: true,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text.rich(TextSpan(children: [
                                  WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: SvgPicture.asset(
                                        Assets.iconsLogoutSquare,
                                        width: 18,
                                        height: 18,
                                        colorFilter: const ColorFilter.mode(
                                            appRed, BlendMode.srcIn),
                                      )),
                                  //WidgetSpan(child: 7.width),
                                  const TextSpan(text: '\u00A0\u00A0'),
                                  TextSpan(
                                      text:  "${AppLocalizations.of(context)?.logout}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: appRed))
                                ])),
                                Text.rich(TextSpan(children: [
                                  TextSpan(
                                      text: "",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                              fontSize: 16,
                                              color: appGrayDark)),
                                  WidgetSpan(child: 4.width),
                                  const WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Icon(
                                        Icons.arrow_forward_ios,
                                        size: 16,
                                        color: appTransparent,
                                      )),
                                ])),
                              ],
                            ),
                          ),
                        ],
                      )
                    : 0.height;
              },
              selector: (_, vm) => vm.isLoggedIn),
        ],
      ),
    );
  }
}
