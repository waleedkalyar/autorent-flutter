import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/home/components/category/home_category_view.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/screens/main/home/vm/top_deals_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:autorent/ui/screens/main/carlist/cars_list_screen.dart';
import 'package:autorent/ui/screens/main/home/components/brands/brands_grid.dart';
import 'package:autorent/ui/screens/main/home/components/cars/cars_list.dart';
import 'package:autorent/ui/screens/main/home/components/chips/deal_chips.dart';
import 'package:autorent/ui/screens/main/home/components/headers/header_view.dart';
import 'package:autorent/ui/screens/main/home/components/services/home_services.dart';
import 'package:autorent/ui/screens/main/home/components/slider/offers_slider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin
    implements CountryChangeListener {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().setOnCountryChangeListener(this);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Animate(
      controller: _controller,
      autoPlay: false,
      delay: Duration.zero,
      effects: const [
        BlurEffect(
          delay: Duration.zero,
          duration: Duration(seconds: 1),
          curve: Curves.linearToEaseOut,
        )
      ],
      onComplete: (controller) {
        //  print("ANIM COMPLETE ------------------------");
        _controller.reverse();
      },
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverAppBar(
            pinned: true,
            backgroundColor: appWhite,
            elevation: 1,
            surfaceTintColor: appWhite,
            shadowColor: appGrayLight,
            flexibleSpace: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: HeaderView(),
            ),
          ),
          CupertinoSliverRefreshControl(
            onRefresh: () async {
              // this required Future<void> Function
              context.read<HomeViewModel>().refresh();
              context.read<TopDealsViewModel>().refresh();
            },
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      10.height,
                      const OffersSlider(),
                      12.height,
                      const HomeCategoryView(),
                      const HomeServices(),
                      12.height,
                      const BrandsGrid(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text.rich(TextSpan(children: [
                            TextSpan(
                              text:"${AppLocalizations.of(context)?.yourDream}",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: appBlue),
                            ),
                            TextSpan(
                              text: " ${AppLocalizations.of(context)?.cars}",
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: appRed),
                            ),
                          ])),
                          InkWell(
                              onTap: () {
                                Navigator.of(context).pushNamed(
                                    CarsListScreen.route,
                                    arguments: {"makeId": 0});
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Text(
                                  "${AppLocalizations.of(context)?.seeAll}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: appBlue),
                                ),
                              ))
                        ],
                      ),
                      3.height,
                      const DealChips(),
                      8.height,
                      const CarsList(),

                      //CarsGrid()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onChangeCountry() {
    _controller.forward();
    //debugPrint("Change Country call received in home");
    context.read<AppViewModel>().updateLocaleOnCountryChange();
    context.read<TopDealsViewModel>().countryUpdated();
  }
}
