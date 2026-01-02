import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/components/promo_input_view.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/components/promos_list_view.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PromoCodesSheet extends StatelessWidget {
  final Function onPromoSelect;

  const PromoCodesSheet({super.key, required this.onPromoSelect});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      body: Column(mainAxisSize: MainAxisSize.max, children: [
        45.height,
        AppBar(
          backgroundColor: appSlate,
          surfaceTintColor: appSlate,
          leading: InkWell(
              onTap: () {
                onPromoSelect();
                Navigator.of(context).pop();
              },
              customBorder: const CircleBorder(),
              child: const Icon(
                Icons.close,
                size: 24,
              )),
          title: Text(
            "${AppLocalizations.of(context)?.discountVoucherWithSpaces}",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          elevation: 0,
          color: appWhite,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AppLocalizations.of(context)?.havePromoCode}",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                Divider(
                  thickness: 0.7,
                  color: appGray.withOpacity(0.4),
                ),
                5.height,
                PromoInputView(
                  carId:
                      context.read<CarRentBookViewModel>().selectedCar?.id ?? 0,
                ),
                5.height,
              ],
            ),
          ),
        ),
        10.height,
         Expanded(
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: PromosListView(onPromoSelected: onPromoSelect,)),
        ),
        Material(
          elevation: 2,
          child: Container(
            decoration: BoxDecoration(color: appWhite, boxShadow: [
              BoxShadow(
                color: appGray.withOpacity(0.1),
                spreadRadius: 1.3,
                blurRadius: 6,
                offset: const Offset(0, -3), // changes position of shadow
              ),
            ]),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                AppFilledButton(
                    child: Text(
                      "${AppLocalizations.of(context)?.ok}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: appWhite),
                    ),
                    onPressed: () {
                      onPromoSelect();
                      Navigator.of(context).pop();
                    }),
                15.height,
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
