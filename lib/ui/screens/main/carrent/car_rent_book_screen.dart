import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/cardetail/components/car_details_view.dart';
import 'package:autorent/ui/screens/main/carrent/components/payment_button.dart';
import 'package:autorent/ui/screens/main/carrent/components/payment_detail_card.dart';
import 'package:autorent/ui/screens/main/carrent/components/payment_online_card.dart';
import 'package:autorent/ui/screens/main/carrent/components/time_location_selection_card.dart';
import 'package:autorent/ui/screens/main/carrent/components/voucher_discount_card.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/screens/main/confirmation/booking_confirmed_screen.dart';
import 'package:autorent/ui/screens/main/main_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class CarRentBookScreen extends StatelessWidget {
  static const String route = "car-rent-book";

  const CarRentBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var viewModel = context.read<CarRentBookViewModel>();
    if (viewModel.selectedCar == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pop();
      });
    }

    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
          bottom: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: const BoxDecoration(color: appSlate),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(6.0),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            size: 22,
                            color: appBlack,
                          ),
                        )),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "${AppLocalizations.of(context)?.rentalACar}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  color: appBlack,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20),
                        ),
                      ],
                    ),
                    InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {},
                      child: const Padding(
                        padding: EdgeInsets.all(6.0),
                        child: Icon(
                          Icons.more_vert,
                          size: 24,
                          color: appTransparent,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              6.height,
              Flexible(
                fit: FlexFit.loose,
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Card(
                            color: appWhite,
                            elevation: 0.00,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${viewModel.selectedCar?.title.toString()}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: AppNetworkImage.network(
                                          "$baseUrlWithProtocol/${viewModel.selectedCar?.media?.first.path}",
                                          //https://pngimg.com/d/mercedes_PNG80220.png
                                          height: 70,
                                          width: 100,
                                        ),
                                      ),
                                      12.width,
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            Assets
                                                                .iconsCarOutlined,
                                                            width: 18,
                                                            height: 18,
                                                          ),
                                                          6.width,
                                                          Flexible(
                                                            child: Text(
                                                              "${viewModel.selectedCar?.bodytype}",
                                                              overflow: TextOverflow.ellipsis,
                                                              style:
                                                                  Theme.of(context)
                                                                      .textTheme
                                                                      .bodyMedium,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      12.height,
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            Assets
                                                                .iconsCarSeatOutlined,
                                                            width: 18,
                                                            height: 18,
                                                          ),
                                                          6.width,
                                                          Text(
                                                            "${viewModel.selectedCar?.seat} Seats",
                                                            style:
                                                                Theme.of(context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                          ),
                                                        ],
                                                      ),
                                                      12.height,
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            viewModel.selectedCar
                                                                        ?.transmission ==
                                                                    "Automatic"
                                                                ? Assets
                                                                    .iconsAutomaticeOutlined
                                                                : Assets
                                                                    .iconsManualGearboxOutlined,
                                                            width: 18,
                                                            height: 18,
                                                          ),
                                                          6.width,
                                                          Text(
                                                            "${viewModel.selectedCar?.transmission}",
                                                            style:
                                                                Theme.of(context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                12.width,
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            Assets
                                                                .iconsPaintDropOutlined,
                                                            width: 18,
                                                            height: 18,
                                                          ),
                                                          6.width,
                                                          Flexible(
                                                            child: Text(
                                                              "${viewModel.selectedCar?.color}",
                                                              overflow: TextOverflow.ellipsis,
                                                              style:
                                                                  Theme.of(context)
                                                                      .textTheme
                                                                      .bodyMedium,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      12.height,
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            Assets
                                                                .iconsPistonOutlined,
                                                            width: 18,
                                                            height: 18,
                                                          ),
                                                          6.width,
                                                          Flexible(
                                                            child: Text(
                                                              "${viewModel.selectedCar?.cylinder} Cylinder",
                                                              overflow: TextOverflow.ellipsis,
                                                              style:
                                                                  Theme.of(context)
                                                                      .textTheme
                                                                      .bodyMedium,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      12.height,
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            Assets
                                                                .iconsGasolineOutlined,
                                                            width: 18,
                                                            height: 18,
                                                          ),
                                                          6.width,
                                                          Text(
                                                            "${viewModel.selectedCar?.fueltype}",
                                                            style:
                                                                Theme.of(context)
                                                                    .textTheme
                                                                    .bodyMedium,
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  5.height,
                                  const Divider(
                                    color: appGrayLight,
                                    thickness: 0.7,
                                  ),
                                  CarDetailsView(
                                    car: viewModel.selectedCar ?? CarDetail(),
                                    showAttributes: false,
                                  ),
                                  8.height,
                                ],
                              ),
                            ),
                          ),
                          6.height,
                          //const SelectedInsuranceCard(),
                          TimeLocationSelectionCard(
                            startDate: viewModel.startDate,
                            endDate: viewModel.endDate,
                            activeModes: viewModel.getActiveModes(),
                          ),
                          6.height,
                          const VoucherDiscountCard(),
                          6.height,
                          const PaymentOnlineCard(),
                          6.height,
                          const PaymentDetailCard(),
                          8.height,
                        ]),
                  ),
                ),
              ),
              Material(
                elevation: 2,
                child: Container(
                  decoration: BoxDecoration(color: appWhite, boxShadow: [
                    BoxShadow(
                      color: appGray.withOpacity(0.05),
                      spreadRadius: 1.1,
                      blurRadius: 3,
                      offset: const Offset(0, -3), // changes position of shadow
                    ),
                  ]),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    children: [
                      PaymentButton(submitBooking: (applePayResult) => _submitBooking(context, viewModel,applePayResult)),
                      15.height,
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  void _submitBooking(BuildContext context, CarRentBookViewModel viewModel, ApplePayCcavenueRequest? applePayResult) {
    context.showProgressDialog(
        dialog:  WaitingDialog(status: "${AppLocalizations.of(context)?.submittingBooking}"));
    viewModel.submitBooking().then((booking) {
      if (context.mounted && booking != null) {
        Navigator.of(context).pop();
        viewModel.submitPayment(context, booking,applePayResult).then((v) {
          if (context.mounted) {
            context.read<PaymentMethodsViewModel>().clearMethods();
            context.read<AppViewModel>().clearDateLocationFilter();
            Navigator.of(context).pushNamedAndRemoveUntil(
                BookingConfirmedScreen.route,
                (route) => route.settings.name == MainScreen.route);
          }
        }, onError: (e) {
          debugPrint(e);
          if (context.mounted) {
            Navigator.of(context).pop();
            context.showSnack(message: e.toString());
          }
        });
      } else {
        if (context.mounted) {
          Navigator.of(context).pop();
          context.showSnack(
              message: "${AppLocalizations.of(context)?.somethingWrongTryLater}");
        }
      }
    }, onError: (e) {
      debugPrint(e);
      if (context.mounted) {
        Navigator.of(context).pop();
        context.showSnack(message: e.toString());
      }
    });
  }
}
