import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/confirmation/components/fire_work_animation_view.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BookingConfirmedScreen extends StatelessWidget {
  static const String route = "booking-confirmed";

  const BookingConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
        bottom: false,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                        children: [
                Expanded(
                    child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 36,
                          backgroundColor: appBlue,
                          child: Icon(
                            Icons.check,
                            size: 32,
                            color: appWhite,
                          ),
                        ),
                        15.height,
                        Text(
                          "${AppLocalizations.of(context)?.carRentalConfirmed}",
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        5.height,
                        Text(
                          "${AppLocalizations.of(context)?.thankYouMsg}",
                          style: Theme.of(context).textTheme.labelSmall,
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  ),
                )),
                Material(
                  elevation: 2,
                  child: Container(
                    decoration: BoxDecoration(color: appWhite, boxShadow: [
                      BoxShadow(
                        color: appGray.withValues(alpha: 0.05),
                        spreadRadius: 1.1,
                        blurRadius: 3,
                        offset: const Offset(0, -3), // changes position of shadow
                      ),
                    ]),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    child: Column(
                      children: [
                        AppFilledButton(
                            child: Text(
                              "${AppLocalizations.of(context)?.viewMyBookings}",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: appWhite),
                            ),
                            onPressed: () {
                              context.read<AppViewModel>().setSelectedPage(1);
                              Navigator.of(context).popUntil((route) => route.isFirst);
                            }),
                        15.height,
                      ],
                    ),
                  ),
                ),
                        ],
                      ),
              ),
              const FireWorkAnimationView()
            ],
          )),
    );
  }
}
