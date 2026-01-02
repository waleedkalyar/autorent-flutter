import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/screens/main/booking_detail/components/item_document_file.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/edit/profile_edit_details_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class PassportInfoCard extends StatelessWidget {
  final UserModel user;

  const PassportInfoCard({super.key, required this.user});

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
            "${AppLocalizations.of(context)?.passportNumber}",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          4.height,
          AppInputField(
            hintText:"${AppLocalizations.of(context)?.passportNo}",
            readOnly: true,
            initialValue: user.passportNumber ?? "${AppLocalizations.of(context)?.n_a}",
          ),
          6.height,
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.passportCountry}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "${AppLocalizations.of(context)?.passportCountry}",
                      inputType: TextInputType.none,
                      initialValue: user.passportPlace ?? "${AppLocalizations.of(context)?.n_a}",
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
                      "${AppLocalizations.of(context)?.passportExpiry}",
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    4.height,
                    AppInputField(
                      hintText: "${AppLocalizations.of(context)?.expiryDate}",
                      readOnly: true,
                      initialValue: user.passportExpiry ?? "${AppLocalizations.of(context)?.n_a}",
                    ),
                  ],
                ),
              )
            ],
          ),
          user.passport!= null ? Text(
            "${AppLocalizations.of(context)?.passportDocument}",
            style: Theme.of(context).textTheme.labelLarge,
          ):0.height,
          user.passport!= null ? 2.height : 0.height,
          user.passport!= null ? ItemDocumentFile(document: OrderDocument(title: "${user.passport?.title}", size: "${user.passport?.size ?? user.passport?.title}",type: user.passport?.type ?? "application/pdf" ,path: "${user.passport?.path}")):0.height,
          6.height,
        ],
      ),
    );
  }
}
