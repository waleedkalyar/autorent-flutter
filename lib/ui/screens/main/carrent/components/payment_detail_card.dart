import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PaymentDetailCard extends StatelessWidget {
  const PaymentDetailCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<CarRentBookViewModel, double>(
      selector: (_, viewModel) => viewModel.total,
      builder: (_, double total, __) {
        var viewModel = context.read<CarRentBookViewModel>();
        return Card(
          color: appWhite,
          elevation: 0.00,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.amount} (${PreferenceManager.getInstance().getCurrentLocale().languageCode == "ar" ? viewModel.priceMode?.valueAr.toLowerCase()  :viewModel.priceMode?.name.toLowerCase()})",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray),
                    ),
                    Text(
                      "${viewModel.unitPrice.to2DecimalString().toCurrencyWithPosition()}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                  ],
                ),
                10.height,
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.durationDays}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray),
                    ),
                    Text(
                      "X${viewModel.duration}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                  ],
                ),
                10.height,
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.subtotal}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray),
                    ),
                    Text(
                      "${viewModel.subTotal.to2DecimalString().toCurrencyWithPosition()}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                  ],
                ),
                10.height,
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.discount}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray),
                    ),
                    Text(
                      "${viewModel.discount.to2DecimalString().toCurrencyWithPosition()}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                  ],
                ),
                10.height,
               viewModel.isNeedToShowTax ? Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${viewModel.taxLabel} (${viewModel.taxPercent}${AppLocalizations.of(context)?.percentSymbol})",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray),
                    ),
                    Text(
                      "${viewModel.taxAmount.to2DecimalString().toCurrencyWithPosition()}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                  ],
                ): 0.height,
               viewModel.isNeedToShowTax ? 10.height : 0.height,
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.extraServices}(X${viewModel.extraServicesCount})",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray),
                    ),
                    Text(
                      "${viewModel.extraServicesTotal.to2DecimalString().toCurrencyWithPosition()}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appBlack),
                    ),
                  ],
                ),
                5.height,
                Divider(
                  thickness: 0.7,
                  color: appGray.withOpacity(0.4),
                ),
                5.height,
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.total}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appGray, fontSize: 14),
                    ),
                    Text(
                      "${viewModel.total.to2DecimalString().toCurrencyWithPosition()}",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: appBlack,
                          fontSize: 16,
                          fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
