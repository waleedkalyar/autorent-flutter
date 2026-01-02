import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/components/driving_info_card.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/components/passport_info_card.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/components/personal_info_card.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/components/profile_options_card.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/components/profile_progress_view.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/components/residential_info_card.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/vm/profile_detail_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileDetailScreen extends StatelessWidget {
  static const String route = "profile-detail";

  const ProfileDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
          child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: const BoxDecoration(color: appSlate),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 22,
                        color: appBlack,
                      ),
                    )),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.profileDetails}",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              color: appBlack,
                              fontWeight: FontWeight.w700,
                              fontSize: 20),
                    ),
                  ],
                ),
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.all(6.0),
                  ),
                )
              ],
            ),
          ),
          6.height,
          Flexible(
            fit: FlexFit.loose,
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: Consumer<ProfileDetailViewModel>(
                  builder: (_, viewModel, __) {
                    return FutureBuilder(
                        future: viewModel.fetchUserDetails(),
                        builder: (ctx, snapshots) {
                          if (snapshots.connectionState ==
                              ConnectionState.waiting) {
                            return const LoadingView();
                          } else {
                            if (snapshots.hasError) {
                              return const NoDataView();
                            } else {
                              UserModel userModel = snapshots.data as UserModel;
                              return Selector<ProfileDetailViewModel,
                                  UserModel?>(
                                selector: (_, vm) => vm.userModel,
                                builder: (_, user, __) {
                                  return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        4.height,
                                        ProfileProgressView(
                                          progress: (user ?? userModel)
                                              .getProfileProgress(),
                                        ),
                                        8.height,
                                        Row(
                                          children: [
                                            Text(
                                              "${AppLocalizations.of(context)?.personalInformation}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700),
                                            ),
                                            12.width,
                                            const Expanded(
                                                child: Divider(
                                              thickness: 0.7,
                                              color: appGrayLight,
                                            ))
                                          ],
                                        ),
                                        8.height,
                                        PersonalInfoCard(
                                            user: user ?? userModel),
                                        user?.emiratesId != null
                                            ? 16.height
                                            : 0.height,
                                        user?.emiratesId != null
                                            ? Row(
                                                children: [
                                                  Text(
                                                    "${AppLocalizations.of(context)?.residentialInformation}",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .headlineMedium
                                                        ?.copyWith(
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w700),
                                                  ),
                                                  12.width,
                                                  const Expanded(
                                                      child: Divider(
                                                    thickness: 0.7,
                                                    color: appGrayLight,
                                                  )),
                                                ],
                                              )
                                            : 0.height,
                                        user?.emiratesId != null
                                            ? 8.height
                                            : 0.height,
                                        user?.emiratesId != null
                                            ? ResidentialInfoCard(
                                                user: user ?? userModel)
                                            : 0.height,
                                        16.height,
                                        Row(
                                          children: [
                                            Text(
                                              "${AppLocalizations.of(context)?.drivingInformation}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700),
                                            ),
                                            12.width,
                                            const Expanded(
                                                child: Divider(
                                              thickness: 0.7,
                                              color: appGrayLight,
                                            ))
                                          ],
                                        ),
                                        8.height,
                                        DrivingInfoCard(
                                            user: user ?? userModel),
                                        16.height,
                                        Row(
                                          children: [
                                            Text(
                                              "${AppLocalizations.of(context)?.passportInformation}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700),
                                            ),
                                            12.width,
                                            const Expanded(
                                                child: Divider(
                                              thickness: 0.7,
                                              color: appGrayLight,
                                            ))
                                          ],
                                        ),
                                        8.height,
                                        PassportInfoCard(
                                            user: user ?? userModel),
                                        16.height,
                                        Row(
                                          children: [
                                            Text(
                                              "${AppLocalizations.of(context)?.profileOptions}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineMedium
                                                  ?.copyWith(
                                                  fontSize: 18,
                                                  fontWeight:
                                                  FontWeight.w700),
                                            ),
                                            12.width,
                                            const Expanded(
                                                child: Divider(
                                                  thickness: 0.7,
                                                  color: appGrayLight,
                                                ))
                                          ],
                                        ),
                                        8.height,
                                        const ProfileOptionsCard(),
                                      ]);
                                },
                              );
                            }
                          }
                        });
                  },
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }
}
