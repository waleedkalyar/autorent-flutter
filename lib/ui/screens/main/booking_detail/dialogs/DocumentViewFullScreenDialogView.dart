import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class Documentviewfullscreendialogview extends StatelessWidget {
  final String url;
  final bool isPdf;

  const Documentviewfullscreendialogview(
      {super.key, required this.url, required this.isPdf});

  @override
  Widget build(BuildContext context) {
  //  debugPrint("url $url isPdf $isPdf");
    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                        "${AppLocalizations.of(context)?.documentView}",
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
                      child: Icon(
                        Icons.more_vert,
                        size: 24,
                        color: appTransparent,
                      ),
                    ),
                  )
                ],
              ),
            ),
            6.height,
            Expanded(
                child: SfPdfViewerTheme(
              data: SfPdfViewerThemeData(
                  backgroundColor: appSlate,
                  progressBarColor: appBlack,
                  scrollHeadStyle: PdfScrollHeadStyle(
                      backgroundColor: appBlack,
                      pageNumberTextStyle: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appWhite))),
              child: isPdf
                  ? SfPdfViewer.network(
                      url,
                      canShowPageLoadingIndicator: true,
                      canShowHyperlinkDialog: true,
                      canShowSignaturePadDialog: false,
                      canShowTextSelectionMenu: false,
                      canShowScrollHead: true,
                    )
                  : Image.network(
                      url,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.contain,
                    ),
            ))
          ],
        ),
      ),
    );
  }
}
