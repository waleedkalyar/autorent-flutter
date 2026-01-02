import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:top_modal_sheet/top_modal_sheet.dart';

extension EmptySpace on num {
  SizedBox get height => SizedBox(
        height: toDouble(),
      );

  SizedBox get width => SizedBox(
        width: toDouble(),
      );
}

extension AppPadding on num {
  EdgeInsets get horizontalPadding =>
      EdgeInsets.symmetric(horizontal: toDouble());

  EdgeInsets get verticalPadding => EdgeInsets.symmetric(vertical: toDouble());

  EdgeInsets get allPadding => EdgeInsets.all(toDouble());
}

extension DivideSpace on num {
  Divider get heightDivide => Divider(
        height: toDouble(),
      );
}

extension DialogExtension on BuildContext {
  showProgressDialog({required WaitingDialog dialog}) {
    showDialog(
        context: this,
        builder: (BuildContext context) {
          return WillPopScope(child: dialog, onWillPop: () async => false);
        });
  }

  showAppDialog({required Widget dialog, bool dismisable = false}) {
    showDialog(
        context: this,
        builder: (BuildContext context) {
          return WillPopScope(child: dialog, onWillPop: () async => dismisable);
        });
  }

  showFullScreenDialog(
      {required Widget dialog,
      bool dismisable = false,
      bool useSafeArea = false}) {
    showDialog(
        context: this,
        useSafeArea: useSafeArea,
        builder: (BuildContext context) {
          return WillPopScope(child: dialog, onWillPop: () async => dismisable);
        });
  }

  hideProgressDialog() {
    Navigator.of(this, rootNavigator: true).pop();
  }

  showSnack(
      {required String message,
      String? actionText,
      Function()? onAction,
      Color backgroundColor = appRed,
      Color? actionTextColor}) {
    final messenger = ScaffoldMessenger.of(this);
    messenger.clearSnackBars();
    messenger.showSnackBar(
        SnackBar(
          backgroundColor: backgroundColor,
          elevation: 0.5,
          margin: const EdgeInsets.only(top: 12, bottom: 0, left: 8, right: 8),
          behavior: SnackBarBehavior.floating,
          content: Text(
            message,
            style: Theme.of(this)
                .primaryTextTheme
                .labelLarge
                ?.copyWith(color: appWhite, fontSize: 13),
          ),
          action: actionText != null
              ? SnackBarAction(
                  textColor: actionTextColor ?? appGreen,
                  label: actionText,
                  onPressed: onAction!,
                )
              : SnackBarAction(
                  textColor: appWhite,
                  label: "${AppLocalizations.of(this)?.close}",
                  onPressed: () {
                    if (mounted) {
                      ScaffoldMessenger.of(this).hideCurrentSnackBar();
                    }
                  },
                ),
        ),
        snackBarAnimationStyle:
            AnimationStyle(duration: const Duration(milliseconds: 300)));
  }

  showMyModelBottomSheet(
      {required Widget bottomSheet,
      bool dismissible = false,
      Color backgroundColor = appWhite,
      useSafeArea = false}) {
    showModalBottomSheet(
        context: this,
        builder: (context) => bottomSheet,
        isScrollControlled: true,
        backgroundColor: backgroundColor,
        isDismissible: dismissible,
        useSafeArea: useSafeArea,
        transitionAnimationController: AnimationController(
            vsync: Navigator.of(this),
            duration: const Duration(milliseconds: 300)),
        anchorPoint: const Offset(0, 0));
  }

  showMyModelBottomSheetWithHeight(
      {required Widget bottomSheet,
      bool dismissible = false,
      Color backgroundColor = appWhite,
      double height = 1.0,
      useSafeArea = false}) {
    showModalBottomSheet(
        context: this,
        builder: (context) =>
            FractionallySizedBox(heightFactor: height, child: bottomSheet),
        isScrollControlled: true,
        backgroundColor: backgroundColor,
        isDismissible: dismissible,
        useSafeArea: useSafeArea,
        transitionAnimationController: AnimationController(
            vsync: Navigator.of(this),
            duration: const Duration(milliseconds: 300)),
        anchorPoint: const Offset(0, 0));
  }

  showMyTopModelBottomSheet(
      {required Widget bottomSheet, bool dismissible = false}) {
    showTopModalSheet(this, bottomSheet,
        barrierDismissible: dismissible,
        transitionDuration: const Duration(milliseconds: 400),
        backgroundColor: appWhite,
        borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)));
  }

  showPresistentBottomSheet(
      {required Widget bottomSheet, dismissible = false}) {
    showBottomSheet(
        context: this,
        builder: (context) => bottomSheet,
        enableDrag: dismissible,
        backgroundColor: Colors.transparent,
        clipBehavior: Clip.hardEdge);
  }

  showFilePicker(Function(String path) onFileSelect) async {
    await FilePicker.platform
        .pickFiles(
            allowMultiple: false,
            dialogTitle: "Select Your Document",
            allowedExtensions: [
              "pdf",
              "jpg",
              "png",
              "jpeg",
              "docx",
              "doc",
              "webp"
            ],
            type: FileType.custom)
        .then((result) {
      String path = result?.files.first.path ?? "";
      if (path.isNotEmpty) {
        onFileSelect(path);
      }
    });
  }

  Future<void> showFileOrImagePicker(Function(String path) onFileSelect) async {
    // Show user options
    final selectedSource = await showModalBottomSheet<String>(
      backgroundColor: appWhite,
      isDismissible: true,
      context: this,
      builder: (BuildContext context) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
                color: appWhite, borderRadius: BorderRadius.circular(24)),
            child: Wrap(
              children: <Widget>[
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Container(
                    width: 80,
                    height: 4,
                    decoration: BoxDecoration(
                        color: appGrayLight,
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                12.height,
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Text(
                    '${AppLocalizations.of(context)?.selectSource}',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
                  ),
                ),
                8.height,
                const Divider(
                  thickness: 0.7,
                  color: appGrayLight,
                ),
                12.height,
                ListTile(
                  leading: SvgPicture.asset(Assets.iconsSolarCamera,
                      width: 26,
                      height: 26,
                      colorFilter:
                          const ColorFilter.mode(appGrayDark, BlendMode.srcIn)),
                  title: Text(
                    '${AppLocalizations.of(context)?.captureFromCamera}',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  onTap: () => Navigator.pop(context, 'camera'),
                ),
                ListTile(
                  leading:SvgPicture.asset(Assets.iconsSolarGallery,
                      width: 26,
                      height: 26,
                      colorFilter:
                      const ColorFilter.mode(appGrayDark, BlendMode.srcIn)),
                  title: Text(
                    '${AppLocalizations.of(context)?.selectFromGallery}',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  onTap: () => Navigator.pop(context, 'gallery'),
                ),
                ListTile(
                  leading: SvgPicture.asset(Assets.iconsSolarFolder,
                      width: 26,
                      height: 26,
                      colorFilter:
                      const ColorFilter.mode(appGrayDark, BlendMode.srcIn)),
                  title: Text(
                    '${AppLocalizations.of(context)?.pickFromFile}',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  onTap: () => Navigator.pop(context, 'files'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selectedSource == null) return;

    if (selectedSource == 'camera') {
      final picker = ImagePicker();
      final XFile? photo = await picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        onFileSelect(photo.path);
      }
    } else if (selectedSource == 'gallery') {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        onFileSelect(image.path);
      }
    } else if (selectedSource == 'files') {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        dialogTitle: "Select Your Document",
        allowedExtensions: ["pdf", "jpg", "png", "jpeg", "docx", "doc", "webp"],
        type: FileType.custom,
      );
      if (result != null && result.files.first.path != null) {
        onFileSelect(result.files.first.path!);
      }
    }
  }
}
