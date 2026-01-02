import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/components/item_coupon_code.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/vm/promo_codes_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class PromosListView extends StatelessWidget {
  final Function onPromoSelected;

  const PromosListView({super.key, required this.onPromoSelected});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      builder: (ctx, snapshots) {
        if (snapshots.connectionState == ConnectionState.waiting) {
          return const Center(child: LoadingView());
        } else {
          if (snapshots.hasError || snapshots.data?.isEmpty == true) {
            return  Center(
                child: NoDataView(
              imagePath: Assets.imagesNoVoucher,
              message: "${AppLocalizations.of(context)?.noCouponCodeMsg}",
            ));
          } else {
            List<CouponModel> coupons = (snapshots.data as List<CouponModel>);
            return Selector<PromoCodesViewModel, CouponModel?>(
              builder: (_, selected, __) {
                return ListView.builder(
                  itemBuilder: (ctx, index) {
                    return ItemCouponCode(
                      isSelected:
                          context.read<PromoCodesViewModel>().selected == index,
                      coupon: coupons[index],
                      onSelect: () {
                        context.read<PromoCodesViewModel>().selected = index;
                        context.read<PromoCodesViewModel>().selectedCoupon =
                            coupons[index];
                        onPromoSelected();
                      },
                    );
                  },
                  itemCount: coupons.length,
                );
              },
              selector: (_, vm) => vm.selectedCoupon,
            );
          }
        }
      },
      future: context.read<PromoCodesViewModel>().fetchCoupons(
          context.read<CarRentBookViewModel>().selectedCar?.id ?? 0),
    );
  }
}
