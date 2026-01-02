import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/components/item_payment_method.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PaymentMethodsListView extends StatelessWidget {
  final Function onPaymentSelected;
  final bool isFromExtra;
  final bool isFromInvoice;

  const PaymentMethodsListView(
      {super.key, required this.onPaymentSelected, this.isFromExtra = false, this.isFromInvoice = false});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      builder: (ctx, snapshots) {
        if (snapshots.connectionState == ConnectionState.waiting) {
          return const Center(child: LoadingView());
        } else {
          if (snapshots.hasError) {
            return const Center(child: NoDataView());
          } else {
            List<PayMethodModel> methods =
                (snapshots.data as List<PayMethodModel>);
            return Selector<PaymentMethodsViewModel, PayMethodModel?>(
              builder: (_, selected, __) {
                return ListView.builder(
                  shrinkWrap: isFromInvoice,
                  physics: isFromInvoice ? const NeverScrollableScrollPhysics() : null,
                  itemBuilder: (ctx, index) {
                    return ItemPaymentMethod(
                      index: index,
                      isSelected:
                          context.read<PaymentMethodsViewModel>().selected ==
                              index,
                      isFromExtra: isFromExtra,
                      method: methods[index],
                      onSelect: () {
                        context.read<PaymentMethodsViewModel>().selected =
                            index;
                        context.read<PaymentMethodsViewModel>().selectedMethod =
                            methods[index];
                        onPaymentSelected();
                      },
                    );
                  },
                  itemCount: methods.length,
                );
              },
              selector: (_, vm) => vm.selectedMethod,
            );
          }
        }
      },
      future: context
          .read<PaymentMethodsViewModel>()
          .fetchPaymentMethods(isFromExtra: isFromExtra, isFromInvoice: isFromInvoice),
    );
  }
}
