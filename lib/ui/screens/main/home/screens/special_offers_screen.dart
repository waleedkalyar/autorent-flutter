import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:autorent/ui/screens/main/home/components/slider/offer_slider_item.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:domain/lib.dart';
import 'package:provider/provider.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';

class SpecialOffersScreen extends StatelessWidget {
  static const String route = "special-offers";

  const SpecialOffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> list = [];
    return Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: const BoxDecoration(color: appWhite),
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
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${AppLocalizations.of(context)?.specialOffers}",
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
                  2.width,
                ],
              ),
            ),
            Consumer<HomeViewModel>(
              builder: (_, viewModel, __) {
                return FutureBuilder<List<SpecialOfferResponse>>(
                  future: viewModel.getSpecialOffer(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: LoadingView(),
                      );
                    } else {
                      if (snapshot.hasData) {
                        List<SpecialOfferResponse> offers = snapshot.data ?? [];

                        return Expanded(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: const EdgeInsets.symmetric(vertical: 6),
                                  child: OfferSliderItem(
                                    offer: offers[index],
                                    height: MediaQuery.of(context).size.height*0.25,
                                  ),
                                );
                              },
                              itemCount: offers.length,
                            ),
                          ),
                        );
                      } else if (snapshot.hasError) {
                        return const Center(
                          child: NoDataView(),
                        );
                      } else {
                        return const Center(
                          child: NoDataView(),
                        );
                      }
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
