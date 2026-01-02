import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/dialogs/app_verify_email_dialog.dart';
import 'package:autorent/ui/screens/auth/login/login_screen.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/profile_detail_screen.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/vm/profile_detail_view_model.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class UserCardView extends StatelessWidget {
  const UserCardView({super.key});

  @override
  Widget build(BuildContext context) {
    var viewModel = context.read<ProfileViewModel>();
    //viewModel.refreshLogin();
    return Selector<ProfileViewModel, int>(
        builder: (_, rebuild, __) {
          return context.read<ProfileViewModel>().isUserLoggedIn()
              ? Selector<ProfileDetailViewModel, bool>(
                  builder: (_, profileUpdate, __) {
                    return Container(
                      decoration: BoxDecoration(
                          color: appWhite,
                          borderRadius: BorderRadius.circular(8)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.only(
                            left: 0, right: 16, top: 6, bottom: 6),
                        titleAlignment: ListTileTitleAlignment.center,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8))),
                        leading: CircleAvatar(
                            radius: 45,
                            backgroundColor: appBlue,
                            child: Text(
                              "${viewModel.getAvatarName()}",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                      color: appWhite,
                                      fontWeight: FontWeight.w600),
                            )),
                        title: Text(
                          viewModel.getFullName(),
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                  fontWeight: FontWeight.w700, fontSize: 16),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              viewModel.isPhoneAuthModeEnabled
                                  ? viewModel.getPhone()
                                  : viewModel.getEmail(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: appGrayDark),
                            ),
                            Selector<ProfileViewModel, bool>(
                                builder: (_, isVerified, __) {
                                  return isVerified
                                      ? 0.height
                                      : Text.rich(TextSpan(children: [
                                          const WidgetSpan(
                                              child: Padding(
                                                padding:
                                                    EdgeInsets.only(top: 2.0),
                                                child: Icon(
                                                  Icons.warning_amber_rounded,
                                                  size: 12,
                                                  color: appYellow,
                                                ),
                                              ),
                                              alignment:
                                                  PlaceholderAlignment.middle),
                                          WidgetSpan(child: 3.width),
                                          TextSpan(
                                              text:
                                                  "${viewModel.isPhoneAuthModeEnabled ? "${AppLocalizations.of(context)?.phoneNumber}" : "${AppLocalizations.of(context)?.email}"} ${AppLocalizations.of(context)?.notVerified}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall
                                                  ?.copyWith(
                                                      fontSize: 8,
                                                      color: appYellow))
                                        ]));
                                },
                                selector: (_, vm) => vm.isUserVerified),
                          ],
                        ),
                        trailing: Selector<ProfileViewModel, bool>(
                            builder: (_, isVerified, __) {
                              return isVerified
                                  ? InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: () => PreferenceManager
                                                  .getInstance()
                                              .getSession()
                                              .isVerified
                                          ? Navigator.of(context).pushNamed(
                                              ProfileDetailScreen.route)
                                          : context.showAppDialog(
                                              dialog:
                                                  const AppVerifyEmailDialog()),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 20,
                                          color: appBlack,
                                        ),
                                      ))
                                  : SizedBox(
                                      width: 70,
                                      height: 30,
                                      child: AppFilledButton(
                                          color: appYellow,
                                          child: Text(
                                            "${AppLocalizations.of(context)?.verify}",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(color: appWhite),
                                          ),
                                          onPressed: () {
                                            context.showAppDialog(
                                                dialog:
                                                    const AppVerifyEmailDialog());
                                          }));
                            },
                            selector: (_, vm) => vm.isUserVerified),
                      ),
                    );
                  },
                  selector: (_, update) =>
                      context.read<ProfileDetailViewModel>().updateProfileInfo,
                )
              : Container(
                  decoration: BoxDecoration(
                      color: appWhite, borderRadius: BorderRadius.circular(8)),
                  child: ListTile(
                    contentPadding: EdgeInsets.only(
                        left: PreferenceManager.getInstance()
                                    .getCurrentLocale()
                                    .languageCode ==
                                "ar"
                            ? 16
                            : 0,
                        right: PreferenceManager.getInstance()
                                    .getCurrentLocale()
                                    .languageCode ==
                                "ar"
                            ? 0
                            : 16,
                        top: 6,
                        bottom: 6),
                    titleAlignment: ListTileTitleAlignment.center,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8))),
                    leading: CircleAvatar(
                      radius: 45,
                      backgroundColor: appTransparent,
                      child: SvgPicture.asset(
                        Assets.iconsAutorentA,
                      ),
                    ),
                    title: Text(
                      "AutoRent",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700, fontSize: 16),
                    ),
                    subtitle: Text(
                      "${AppLocalizations.of(context)?.pleaseLoginMsg}",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: appGrayDark, fontSize: 11),
                    ),
                    trailing: SizedBox(
                        width: 70,
                        height: 30,
                        child: AppFilledButton(
                            child: Text(
                              "${AppLocalizations.of(context)?.login}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(color: appWhite),
                            ),
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamed(LoginScreen.route);
                            })),
                  ),
                );
        },
        selector: (_, vm) => vm.triggerRebuild);
  }
}
