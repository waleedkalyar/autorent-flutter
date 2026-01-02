import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/dialogs/app_decision_sheet.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/promo_codes_sheet.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/vm/promo_codes_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart' show CouponType;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class VoucherDiscountCard extends StatefulWidget {
  const VoucherDiscountCard({super.key});

  @override
  State<VoucherDiscountCard> createState() => _VoucherDiscountCardState();
}

class _VoucherDiscountCardState extends State<VoucherDiscountCard> {
  late bool _promoSelected;

  late PromoCodesViewModel viewModel;

  @override
  void initState() {
    viewModel = context.read();
    _promoSelected = viewModel.selectedCoupon != null ? true : false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<CarRentBookViewModel>()
          .discountCoupon(viewModel.selectedCoupon);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            InkWell(
              customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              onTap: () => context.showMyModelBottomSheet(
                  bottomSheet: PromoCodesSheet(
                    onPromoSelect: () {
                      context
                          .read<CarRentBookViewModel>()
                          .discountCoupon(viewModel.selectedCoupon);
                      setState(() {
                        _promoSelected =
                            viewModel.selectedCoupon != null ? true : false;
                      });
                    },
                  ),
                  dismissible: true),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          Assets.iconsPromoOutlined,
                          height: 24,
                          width: 24,
                        ),
                        8.width,
                        Text(
                          "${AppLocalizations.of(context)?.discountVoucher}",
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(fontSize: 14),
                        )
                      ],
                    ),
                    InkWell(
                        customBorder: const CircleBorder(),
                        radius: 28,
                        onTap: () => context.showMyModelBottomSheet(
                            bottomSheet: PromoCodesSheet(
                              onPromoSelect: () {
                                context
                                    .read<CarRentBookViewModel>()
                                    .discountCoupon(viewModel.selectedCoupon);
                                setState(() {
                                  _promoSelected =
                                      viewModel.selectedCoupon != null
                                          ? true
                                          : false;
                                });
                              },
                            ),
                            dismissible: true),
                        child: const Icon(
                          Icons.arrow_forward_ios,
                          size: 20,
                        )),
                  ],
                ),
              ),
            ),
            _promoSelected
                ? Divider(
                    thickness: 0.7,
                    color: appGray.withOpacity(0.4),
                  )
                : const SizedBox(),
            _promoSelected && viewModel.selectedCoupon != null
                ? ListTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    contentPadding: const EdgeInsets.only(
                        left: 0, right: 12, top: 0, bottom: 0),
                    style: ListTileStyle.list,
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundColor: appYellow,
                      child: SvgPicture.asset(
                        Assets.iconsPromoFilled,
                        width: 28,
                        height: 28,
                        colorFilter:
                            const ColorFilter.mode(appWhite, BlendMode.srcIn),
                      ),
                    ),
                    title: Text(
                      "${viewModel.selectedCoupon?.title?.toUpperCase()}: ${viewModel.selectedCoupon?.value}${viewModel.selectedCoupon?.type == CouponType.PERCENTAGE ? "${AppLocalizations.of(context)?.percentSymbol}" : "${PreferenceManager.getInstance().getCurrentCountry().currency}"} ${AppLocalizations.of(context)?.off}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "${viewModel.selectedCoupon?.code} - ${AppLocalizations.of(context)?.validTill} ${viewModel.selectedCoupon?.end?.toDayMonthNameYearDate()}",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: appGray),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        context.showMyModelBottomSheet(
                            useSafeArea: true,
                            dismissible: true,
                            bottomSheet: AppDecisionSheet(
                              buttonColor: appRed,
                              assetIcon: Assets.iconsCouponOutlined,
                              iconCircleColor: appYellow,
                              title:
                                  "${AppLocalizations.of(context)?.removeCouponCode}",
                              message:
                                  "${AppLocalizations.of(context)?.areYouSureToRemoveCoupon}",
                              buttonText:
                                  "${AppLocalizations.of(context)?.remove}",
                              cancelColor: appBlue,
                              showCancelButton: true,
                              onButtonClick: () {
                                setState(() {
                                  viewModel.clearCoupon();
                                  _promoSelected = false;
                                  context
                                      .read<CarRentBookViewModel>()
                                      .discountCoupon(null);
                                });
                              },
                            ));
                      },
                      child: SvgPicture.asset(
                        Assets.iconsDeleteOutlined,
                        width: 20,
                        height: 20,
                        colorFilter:
                            const ColorFilter.mode(appRed, BlendMode.srcIn),
                      ),
                    ),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
