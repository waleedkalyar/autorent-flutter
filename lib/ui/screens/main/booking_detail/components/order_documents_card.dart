import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent/ui/utils/file_extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'item_document_file.dart';

class OrderDocumentsCard extends StatelessWidget {
  final List<DocumentCategory> documentCategories;

  const OrderDocumentsCard({super.key, required this.documentCategories});

  @override
  Widget build(BuildContext context) {
    final flattenedList = flattenDocumentCategories(documentCategories);
    return Card(
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      borderOnForeground: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  Assets.iconsFolder,
                  width: 22,
                  height: 22,
                  colorFilter:
                      const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
                8.width,
                Text(
                  "${AppLocalizations.of(context)?.orderDocuments}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            12.height,
            Text(
              "${AppLocalizations.of(context)?.orderDocsMsg}",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, fontSize: 12),
            ),
            4.height,
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                if (flattenedList[index] is String) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      12.height,
                      Text(
                        flattenedList[index].toString().formatKey(),
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      5.height,
                    ],
                  );
                } else {
                  return ItemDocumentFile(
                    document: flattenedList[index],
                  );
                }
              },
              itemCount: flattenedList.length,
            )
          ],
        ),
      ),
    );
  }

  List<dynamic> flattenDocumentCategories(List<DocumentCategory> categories) {
    final List<dynamic> result = [];
    for (var category in categories) {
      if (category.name != null) {
        result.add(category.name); // Section header
      }
      final docs = category.documents ?? [];
      for (var doc in docs) {
        result.add(doc); // Document item
      }
    }
    return result;
  }
}
