import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_checkbox.dart';
import 'package:autorent/ui/components/app_dropdown_input.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/intro/legal/legal_info_screen.dart';
import 'package:autorent/ui/screens/main/profile/pages/delete/delete_account_view_model.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  late bool _agreeTerms;
  late bool _isDeleteButtonEnabled;
  String? _selectedReason;

  late DeleteAccountViewModel viewModel;

  @override
  void initState() {
    _agreeTerms = false;
    _isDeleteButtonEnabled = false;
    viewModel = context.read<DeleteAccountViewModel>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhite,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            45.height,
            AppBar(
              backgroundColor: appWhite,
              surfaceTintColor: appWhite,
              leading: InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  customBorder: const CircleBorder(),
                  child: const Icon(
                    Icons.close,
                    size: 24,
                  )),
              title: Text(
                viewModel.deleteAccount?.title ?? "",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            12.height,
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      viewModel.deleteAccount?.subtitle ?? "",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: appBlack,
                          fontSize: 14,
                          fontWeight: FontWeight.w400),
                    ),
                    6.height,
                    AppDropdownInput(
                      hint: "${AppLocalizations.of(context)?.selectReason}",
                      options: viewModel.deleteAccount?.options ?? [],
                      getLabel: (d) {
                        return d;
                      },
                      onChanged: (reason) {
                        setState(() {
                          _selectedReason = reason;
                          if (_agreeTerms == true && _selectedReason != null) {
                            _isDeleteButtonEnabled = true;
                          } else {
                            _isDeleteButtonEnabled = false;
                          }
                        });
                      },
                    ),
                    2.height,
                    Html(
                      data: viewModel.deleteAccount?.description ?? "",
                      shrinkWrap: true,
                      style: {
                        "*": Style(
                            color: appBlack,
                            fontSize: FontSize(12.0),
                            fontWeight: FontWeight.w500
                          //fontFamily: GoogleFonts.openSans().fontFamily.toString(),
                        ),
                      },
                    ),
                    2.height,
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: appYellow.withValues(alpha: 0.04),
                        border: Border.all(color: appYellow, width: 1.5),
                      ),
                      child: Html(
                        data: viewModel.deleteAccount?.note ?? "",
                        shrinkWrap: true,
                        style: {
                          "*": Style(
                              color: appYellow,
                              fontSize: FontSize(11.0),
                              fontWeight: FontWeight.w600
                              //fontFamily: GoogleFonts.openSans().fontFamily.toString(),
                              ),
                        },
                      ),
                      // child: Text(
                      //   "${viewModel.getBookingNote()}",
                      //   style: Theme.of(context)
                      //       .textTheme
                      //       .labelMedium
                      //       ?.copyWith(
                      //           color: appYellow,
                      //           fontWeight:
                      //               FontWeight
                      //                   .w600),
                      // ),
                    ),
                    8.height,
                  ],
                ),
              ),
            ),
            AppCheckbox(
                defaultValue: _agreeTerms,
                onCheckChange: (value) {
                  setState(() {
                    _agreeTerms = value;
                    if (_agreeTerms == true && _selectedReason != null) {
                      _isDeleteButtonEnabled = true;
                    } else {
                      _isDeleteButtonEnabled = false;
                    }
                  });
                },
                title: RichText(
                    text: TextSpan(children: [
                  TextSpan(
                      text: "${AppLocalizations.of(context)?.iAgreeTo}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack)),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: InkWell(
                      onTap: () => Navigator.of(context)
                          .pushNamed(LegalInfoScreen.route, arguments: {
                        "slug": "terms-and-conditions",
                        "url": PreferenceManager.getInstance()
                            .getCurrentCountry()
                            .termsConditionLink
                            .toString()
                      }),
                      child: Text(
                          "${AppLocalizations.of(context)?.termsAndConditions}",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: appBlue)),
                    ),
                  ),
                  TextSpan(
                      text: " ${AppLocalizations.of(context)?.ofAutorent}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack)),
                ]))),
            12.height,
            FilledButton(
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all<Size>(
                    const Size(
                        double.infinity, 45), // full width and fixed height
                  ),
                  shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6), // corner radius
                    ),
                  ),
                  backgroundColor:
                      WidgetStateProperty.resolveWith<Color>((states) {
                    if (states.contains(WidgetState.disabled)) {
                      return appGray; // disabled color
                    }
                    return appRed; // enabled color
                  }),
                  elevation: WidgetStateProperty.resolveWith<double>((states) {
                    if (states.contains(WidgetState.disabled)) {
                      return 0; // no elevation when disabled
                    }
                    return 4; // elevated when enabled
                  }),
                ),
                onPressed: _isDeleteButtonEnabled
                    ? () {
                        context.showProgressDialog(
                            dialog: WaitingDialog(
                                status:
                                    "${AppLocalizations.of(context)?.deletingYourAccount}"));
                        viewModel.deleteUserAccount(_selectedReason ?? "").then(
                            (msg) {
                          if (context.mounted) {
                            context.showSnack(message: msg);
                            context.read<ProfileViewModel>().setIsLoggedIn(false);
                            context.read<AppViewModel>().setSelectedPage(0);
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                          }
                        }, onError: (msg) {
                          if (context.mounted) {
                            context.showSnack(message: msg);
                            Navigator.of(context).pop();
                          }
                        });
                      }
                    : null,
                child: Text(
                  "${AppLocalizations.of(context)?.deleteMyAccount}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appWhite, fontSize: 16),
                )),
            45.height,
          ],
        ),
      ),
    );
  }
}
