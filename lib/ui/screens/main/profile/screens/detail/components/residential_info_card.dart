import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/item_document_file.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/edit/profile_edit_details_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class ResidentialInfoCard extends StatelessWidget {
  final UserModel user;

  const ResidentialInfoCard({super.key, required this.user});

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
          user.emiratesId != null
              ? Text(
            "${AppLocalizations.of(context)?.residentialIdNumber}",
                  style: Theme.of(context).textTheme.labelLarge,
                )
              : 0.height,
          user.emiratesId != null ? 4.height : 0.height,
          user.emiratesId != null
              ? AppInputField(
                  hintText:  "${AppLocalizations.of(context)?.idNo}",
                  initialValue: user.emiratesId ??  "${AppLocalizations.of(context)?.n_a}",
                  readOnly: true,
                )
              : 0.height,
          user.emiratesId != null ? 6.height : 0.height,
          user.emiratesId != null ? Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.residentialCountry}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText:  "${AppLocalizations.of(context)?.residentialCountry}",
                      inputType: TextInputType.none,
                      initialValue: user.residentPlace ?? "${AppLocalizations.of(context)?.n_a}",
                      inputAction: TextInputAction.next,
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
                      "${AppLocalizations.of(context)?.residentialExpiry}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText:  "${AppLocalizations.of(context)?.expiryDate}",
                      readOnly: true,
                      initialValue: user.residentExpiry ??  "${AppLocalizations.of(context)?.n_a}",
                    ),
                  ],
                ),
              )
            ],
          ) : 0.height,
          user.emiratesId != null ? 6.height : 0.height,
          user.residentFront != null && user.residentBack != null ?  Text(
              "${AppLocalizations.of(context)?.residentialDocument}",
            style: Theme.of(context).textTheme.labelLarge,
          ) : 0.height ,
          user.residentFront != null && user.residentBack != null ?  2.height : 0.height,
          user.residentFront != null && user.residentBack != null ?   Row(
            children: [
              Expanded(child: ItemDocumentFile(document: OrderDocument(title: "${user.residentFront?.title}", size: "${user.residentFront?.size ?? user.residentFront?.title}", type: user.residentFront?.type ?? "application/pdf", path: "${user.residentFront?.path}"))),
              12.width,
              Expanded(child: ItemDocumentFile(document: OrderDocument(title: "${user.residentBack?.title}", size: "${user.residentBack?.size ?? user.residentBack?.title}", type: user.residentBack?.type ?? "application/pdf", path: "${user.residentBack?.path}"))),
            ],
          ) : 0.height,
          user.emiratesId != null ? 6.height : 0.height,
        ],
      ),
    );
  }
}
