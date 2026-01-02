import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_outlined_button.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/main/booking_detail/invoice/invoice_screen.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class OrderInvoiceCard extends StatefulWidget {
  final String orderId;

  const OrderInvoiceCard({super.key, required this.orderId});

  @override
  State<OrderInvoiceCard> createState() => _OrderInvoiceCardState();
}

class _OrderInvoiceCardState extends State<OrderInvoiceCard> {

  var _isLoading = false;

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  Assets.iconsInvoice,
                  width: 22,
                  height: 22,
                  colorFilter:
                      const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
                8.width,
                Text(
                  "${AppLocalizations.of(context)?.orderInvoice}",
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
              "${AppLocalizations.of(context)?.orderInvoiceMsg}",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, fontSize: 12),
            ),
            4.height,
            AppOutlinedButton(
                color: appGreen,
                borderStroke: 1.5,
                onPressed: () async{
                  // context.showProgressDialog(
                  //     dialog: const WaitingDialog(status: "Generating Report"));
                  if(_isLoading) return;

                  setState(() {
                    _isLoading = true;
                  });
                  context
                      .read<MyBookingsViewModel>()
                      .fetchInvoice(widget.orderId)
                      .then((invoice) {
                    setState(() {
                      _isLoading = false;
                    });
                    if (context.mounted) {
                     // Navigator.of(context).pop();
                      Navigator.of(context).pushNamed(InvoiceScreen.route,
                          arguments: {"invoice": invoice.toJson()});
                    }
                  }, onError: (e) {
                    setState(() {
                      _isLoading = false;
                    });
                    if (context.mounted) {
                     // Navigator.of(context).pop();
                      context.showSnack(message: e.toString());
                    }
                  });
                },
                child: _isLoading ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(color: appGreen, strokeWidth: 2,)) : Text(
                  "${AppLocalizations.of(context)?.checkInvoice}",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appGreen, fontWeight: FontWeight.w700),
                )),
          ],
        ),
      ),
    );
  }
}
