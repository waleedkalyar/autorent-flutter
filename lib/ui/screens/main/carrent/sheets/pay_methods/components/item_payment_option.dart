import 'dart:io';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ItemPaymentOption extends StatefulWidget {
  final SelectToPay? initialValue;
  final void Function(SelectToPay?)? onChanged;

  const ItemPaymentOption({super.key, this.initialValue, this.onChanged});

  @override
  State<ItemPaymentOption> createState() => _ItemPaymentOptionState();
}

class _ItemPaymentOptionState extends State<ItemPaymentOption> {
  SelectToPay? _selectedValue;

  bool _hasSelectedMethodGooglePay = false;
  bool _hasSelectedMethodApplePay = false;

  late PaymentMethodsViewModel viewModel;

  @override
  void initState() {
    viewModel = context.read<PaymentMethodsViewModel>();
    _selectedValue = widget.initialValue ?? SelectToPay.card;
    viewModel.selectToPay = _selectedValue;
    _hasSelectedMethodGooglePay =
        viewModel.selectedMethod?.isGooglePayEnabled ?? false;
    _hasSelectedMethodApplePay =
        viewModel.selectedMethod?.isApplePayEnabled ?? false;
    viewModel.addListener(_onPaymentMethodSelect);
    super.initState();
  }

  @override
  void dispose() {
    viewModel.removeListener(_onPaymentMethodSelect);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          //AppLocalizations.supportedLocales[index]
          contentPadding: 6.horizontalPadding,
          visualDensity: const VisualDensity(vertical: -4),
          dense: true,
          leading: SvgPicture.asset(
            Assets.iconsPaymentCard,
            width: 28,
            height: 19,
            fit: BoxFit.fill,
            colorFilter: const ColorFilter.mode(appBlack, BlendMode.srcIn),
          ),
          title: Text(
            "Debit/Credit Card",
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          trailing: CupertinoRadio<SelectToPay>(
            value: SelectToPay.card,
            activeColor: appBlue,
            groupValue: _selectedValue,
            onChanged: (value) {
              setState(() => _selectedValue = value);
              if (widget.onChanged != null) widget.onChanged!(value);
            },
          ),
          onTap: () {
            setState(() => _selectedValue = SelectToPay.card);
            if (widget.onChanged != null) widget.onChanged!(SelectToPay.card);
          },
        ),
        Platform.isIOS &&
                context.read<AppViewModel>().hasApplePayAvailable &&
                _hasSelectedMethodApplePay
            ? const Divider(
                height: 0.7,
                color: appGrayLight,
              )
            : 0.height,
        Platform.isIOS &&
                context.read<AppViewModel>().hasApplePayAvailable &&
                _hasSelectedMethodApplePay
            ? ListTile(
                contentPadding: 6.horizontalPadding,
                visualDensity: const VisualDensity(vertical: -4),
                dense: true,
                leading: Container(
                  width: 24,
                  height: 18,
                  padding: 1.allPadding,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: appBlack, width: 1)),
                  child: SvgPicture.asset(
                    Assets.iconsApplePay,
                    width: 28,
                    height: 20,
                    colorFilter:
                        const ColorFilter.mode(appBlack, BlendMode.srcIn),
                  ),
                ),
                title: Text(
                  "Apple Pay",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                ),
                trailing: CupertinoRadio<SelectToPay>(
                  activeColor: appBlue,
                  value: SelectToPay.applePay,
                  groupValue: _selectedValue,
                  onChanged: (value) {
                    setState(() => _selectedValue = value);
                    if (widget.onChanged != null) widget.onChanged!(value);
                  },
                ),
                onTap: () {
                  setState(() => _selectedValue = SelectToPay.applePay);
                  if (widget.onChanged != null) {
                    widget.onChanged!(SelectToPay.applePay);
                  }
                },
              )
            : Platform.isAndroid &&
                    context.read<AppViewModel>().hasGooglePayAvailable &&
                    _hasSelectedMethodGooglePay
                ? ListTile(
                    contentPadding: 6.horizontalPadding,
                    visualDensity: const VisualDensity(vertical: -4),
                    dense: true,
                    leading: Container(
                      width: 24,
                      height: 18,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: appBlack, width: 1)),
                      child: SvgPicture.asset(
                        Assets.iconsGooglePay,
                        width: 28,
                        height: 20,
                        colorFilter:
                            const ColorFilter.mode(appBlack, BlendMode.srcIn),
                      ),
                    ),
                    title: Text(
                      "Google Pay",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500, fontSize: 14),
                    ),
                    trailing: CupertinoRadio<SelectToPay>(
                      activeColor: appBlue,
                      value: SelectToPay.googlePay,
                      groupValue: _selectedValue,
                      onChanged: (value) {
                        setState(() => _selectedValue = value);
                        if (widget.onChanged != null) widget.onChanged!(value);
                      },
                    ),
                    onTap: () {
                      setState(() => _selectedValue = SelectToPay.googlePay);
                      if (widget.onChanged != null) {
                        widget.onChanged!(SelectToPay.googlePay);
                      }
                    },
                  )
                : 0.height,
      ],
    );
  }

  void _onPaymentMethodSelect() {
    setState(() {
      _hasSelectedMethodGooglePay =
          viewModel.selectedMethod?.isGooglePayEnabled ?? false;
      _hasSelectedMethodApplePay =
          viewModel.selectedMethod?.isApplePayEnabled ?? false;
    });
  }
}
