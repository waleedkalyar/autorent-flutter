import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/booking_detail/dialogs/DocumentViewFullScreenDialogView.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent/ui/utils/file_extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ItemDocumentFile extends StatefulWidget {
  final OrderDocument document;

  const ItemDocumentFile({super.key, required this.document});

  @override
  State<ItemDocumentFile> createState() => _ItemDocumentFileState();
}

class _ItemDocumentFileState extends State<ItemDocumentFile> {
  bool _isDownloading = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.showFullScreenDialog(
            dialog: Documentviewfullscreendialogview(
              url: "$baseUrlWithProtocol${widget.document.path}",
              isPdf: widget.document.type == "application/pdf",
            ),
            useSafeArea: false);
      },
      child: Container(
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
            border: Border.all(color: appGrayLight, width: 0),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                  blurRadius: 0.4,
                  color: appGrayLight,
                  spreadRadius: 1,
                  blurStyle: BlurStyle.outer)
            ]),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Image.asset(
              widget.document.path
                      ?.split("/")
                      .last
                      .split(".")
                      .last
                      .extensionToIconImage() ??
                  Assets.imagesDefaultDoc,
              width: 38,
              height: 38,
            ),
            12.width,
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${widget.document.title}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  Text(
                    isInteger(widget.document.size ?? '0')
                        ? int.parse(widget.document.size ?? '0').toFormatSize(languageCode: PreferenceManager.getInstance().getCurrentLocale().languageCode)
                        : "${widget.document.size}",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    softWrap: false,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            12.width,
            _isDownloading
                ? const Padding(
                    padding: EdgeInsets.all(6.0),
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.3,
                        color: appBlack,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                  )
                : InkWell(
                    customBorder: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    onTap: () {
                      setState(() {
                        _isDownloading = true;
                      });
                      context
                          .read<MyBookingsViewModel>()
                          .downloadPdfWithNotification(
                              "$baseUrlWithProtocol${widget.document.path}",
                              "${widget.document.title}")
                          .then((_) {
                        setState(() {
                          _isDownloading = false;
                        });
                        if (context.mounted) {
                          context.showSnack(
                              message: "${AppLocalizations.of(context)?.docDownloadSuccessfully}");
                        }
                      }, onError: (e) {
                        setState(() {
                          _isDownloading = false;
                        });
                        if (context.mounted) {
                          context.showSnack(
                              message:
                                  "${AppLocalizations.of(context)?.somethingWrongTryLater}");
                        }
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: SvgPicture.asset(
                        Assets.iconsDownload,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  bool isInteger(String value) {
    return int.tryParse(value) != null;
  }
}
