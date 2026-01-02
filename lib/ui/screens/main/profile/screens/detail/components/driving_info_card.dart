import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/item_document_file.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/edit/profile_edit_details_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class DrivingInfoCard extends StatelessWidget {
  final UserModel user;

  const DrivingInfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          color: appWhite, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          4.height,
          Row(
            children: [
              Expanded(child: 2.height),
              InkWell(
                onTap: () => Navigator.of(context)
                    .pushNamed(ProfileEditDetailsScreen.route),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: const BoxDecoration(
                      color: appBlue,
                      borderRadius: BorderRadius.all(Radius.circular(8))),
                  child: Text(
                    "${AppLocalizations.of(context)?.edit}",
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: appWhite, fontWeight: FontWeight.w600),
                  ),
                  // child: SvgPicture.asset(
                  //   Assets.iconsEditOutlined,
                  //   width: 24,
                  //   height: 24,
                  //   colorFilter:
                  //       const ColorFilter.mode(appBlue, BlendMode.srcIn),
                  // ),
                ),
              )
            ],
          ),
          Text(
            "${AppLocalizations.of(context)?.drivingLicenceNumber}",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          4.height,
          AppInputField(
            hintText: "${AppLocalizations.of(context)?.licenceNumber}",
            readOnly: true,
            initialValue: user.licenseNumber ?? "${AppLocalizations.of(context)?.n_a}",
          ),
          6.height,
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.licenceCountry}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "${AppLocalizations.of(context)?.selectCountry}",
                      initialValue: user.licensePlace ??"${AppLocalizations.of(context)?.n_a}",
                      readOnly: true,
                    ),
                  ],
                ),
              ),
              12.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.licenceExpiry}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "${AppLocalizations.of(context)?.expiryDate}",
                      readOnly: true,
                      initialValue: user.licenseExpiry ?? "${AppLocalizations.of(context)?.n_a}",
                    ),
                  ],
                ),
              )
            ],
          ),
          user.licenseFront != null
              ? Text(
                  "${AppLocalizations.of(context)?.licenceDocument}",
                  style: Theme.of(context).textTheme.labelLarge,
                )
              : 0.height,
          user.licenseFront != null ? 2.height : 0.height,
          user.licenseFront != null
              ? Row(
                  children: [
                    Expanded(
                        child: ItemDocumentFile(
                            document: OrderDocument(
                                title: "${user.licenseFront?.title}",
                                size:
                                    "${user.licenseFront?.size ?? user.licenseFront?.title}",
                                type: user.licenseFront?.type ??
                                    "application/pdf",
                                path: "${user.licenseFront?.path}"))),
                    user.licenseBack != null ? 12.width : 0.width,
                    user.licenseBack != null
                        ? Expanded(
                            child: ItemDocumentFile(
                                document: OrderDocument(
                                    title: "${user.licenseBack?.title}",
                                    size:
                                        "${user.licenseBack?.size ?? user.licenseBack?.title}",
                                    type: user.licenseBack?.type ??
                                        "application/pdf",
                                    path: "${user.licenseBack?.path}")))
                        : 0.width,
                  ],
                )
              : 0.height,
          6.height,
        ],
      ),
    );
  }
}
