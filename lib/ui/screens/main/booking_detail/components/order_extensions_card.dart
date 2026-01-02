import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OrderExtensionsCard extends StatelessWidget {
  final List<OrderExtension> extensions;
  final String currency;
  final String currencyPosition;

  const OrderExtensionsCard({
    super.key,
    required this.extensions,
    required this.currency,
    required this.currencyPosition,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      borderOnForeground: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      Assets.iconsOrderExtension,
                      width: 24,
                      height: 20,
                      fit: BoxFit.fitWidth,
                    ),
                    5.width,
                    Text(
                      "${AppLocalizations.of(context)?.extensions_cap}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (ctx, index) {
                return OrderExtensionItem(
                    extension: extensions[index],
                    currency: currency,
                    currencyPosition: currencyPosition);
              },
              itemCount: extensions.length,
            ),
          ],
        ),
      ),
    );
  }
}

class OrderExtensionItem extends StatelessWidget {
  final OrderExtension extension;
  final String currency;
  final String currencyPosition;

  const OrderExtensionItem({
    super.key,
    required this.extension,
    required this.currency,
    required this.currencyPosition,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final pickup = extension.pickupDate?.toString();
    final dropoff = extension.dropoffDate?.toString();
    final duration = pickup?.toDuration(dropoff ?? "") ?? 0;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: appGreen.withValues(alpha: 0.15),
            child:
            // Text(
            //   "$duration ${duration > 1 ? 'days' : 'day'}",
            //   style: theme.labelLarge?.copyWith(
            //     fontWeight: FontWeight.bold,
            //     fontSize: 10,
            //     color: appGreen,
            //   ),
            // ),
            SvgPicture.asset(
              Assets.iconsAddBold,
              height: 20,
              width: 20,
              colorFilter: const ColorFilter.mode(appGreen, BlendMode.srcIn),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.newDropOff}",
                  style: theme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: appBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.calendar_month_rounded, size: 14, color: appGray),
                    const SizedBox(width: 4),
                    Text(
                      extension.dropoffDate?.toString().toDateTimeYear() ?? '',
                      style: theme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.access_time_rounded, size: 14, color: appGray),
                    const SizedBox(width: 4),
                    Text(
                      extension.dropoffDate?.toString().toHhMmA() ?? '',
                      style: theme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            extension.totalAmount?.toString().toCurrencyWithPositionParams(currency, currencyPosition) ?? '',
            style: theme.labelLarge?.copyWith(
              color: appBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

