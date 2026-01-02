import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_coupon_field.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/vm/promo_codes_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PromoInputView extends StatefulWidget {
  final int carId;

  const PromoInputView({super.key, required this.carId});

  @override
  State<PromoInputView> createState() => _PromoInputViewState();
}

class _PromoInputViewState extends State<PromoInputView> {
  bool _isApplied = false;
  final TextEditingController _couponCodeController = TextEditingController();
  late VoidCallback _promoCodeListener;

  late PromoCodesViewModel _promoCodesViewModel;

  @override
  void didChangeDependencies() {
    _promoCodesViewModel = context.read<PromoCodesViewModel>();

    _promoCodeListener = () {
      if (!mounted) return;
      if (context.read<PromoCodesViewModel>().selectedCoupon != null) {
        if (context.read<PromoCodesViewModel>().selectedCoupon?.code !=
            _couponCodeController.text) {
          setState(() {
            _isApplied = false;
            //_couponCodeController.clear();
          });
        }
      }
    };
    _promoCodesViewModel.addListener(_promoCodeListener);
    super.didChangeDependencies();
  }




  @override
  void dispose() {
    _promoCodesViewModel.removeListener(_promoCodeListener);
    _couponCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          flex: 2,
          child: AppCouponField(
            applied: _isApplied,
            controller: _couponCodeController,
            onPostFixIconClick: () {
              setState(() {
                _isApplied = false;
                context.read<PromoCodesViewModel>().clearCoupon();
              });
            },
          ),
        ),
        10.width,
        Flexible(
          flex: 1,
          child: AppFilledButton(
              color: _isApplied ? appRed : appBlue,
              child: Text(
                _isApplied ? "${AppLocalizations.of(context)?.applied}" : "${AppLocalizations.of(context)?.redeem}",
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(color: appWhite),
              ),
              onPressed: () {
                if (_couponCodeController.text.isNotEmpty) {
                  context.showProgressDialog(
                      dialog:  WaitingDialog(status: "${AppLocalizations.of(context)?.validatingCoupon}"));
                  context
                      .read<PromoCodesViewModel>()
                      .applyCustomCoupon(
                          _couponCodeController.text, widget.carId)
                      .then((coupon) {
                    if (context.mounted) {
                      Navigator.pop(context);
                      setState(() {
                        _isApplied = !_isApplied;
                      });
                      if (!_isApplied) {
                        context.read<PromoCodesViewModel>().clearCoupon();
                      }
                    }
                  }, onError: (e) {
                    if (context.mounted) {
                      Navigator.pop(context);
                      context.showSnack(message: e.toString());
                    }
                  });
                } else {
                  context.showSnack(message: "${AppLocalizations.of(context)?.couponShouldNotEmpty}");
                }
              }),
        )
      ],
    );
  }
}
