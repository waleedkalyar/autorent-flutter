import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/home/components/slider/offer_slider_item.dart';
import 'package:autorent/ui/screens/main/home/screens/special_offers_screen.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:provider/provider.dart';
import 'package:autorent/ui/components/loading_view.dart';

class OffersSlider extends StatefulWidget {
  const OffersSlider({super.key});

  @override
  State<OffersSlider> createState() => _OffersSliderState();
}

class _OffersSliderState extends State<OffersSlider> {
  final PageController _pageController = PageController();

  List<Widget> _list = [];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
        return Consumer<HomeViewModel>(
          builder: (_,viewModel,__){
           return FutureBuilder<List<SpecialOfferResponse>>(
              future: viewModel.getSpecialOffer(),
              builder: (context, snapshot) {

                if (snapshot.connectionState == ConnectionState.waiting && viewModel.isBannerLoading) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height*0.25,
                    width: double.infinity,
                    child: const Center(
                      child: LoadingView(),
                    ),
                  );
                }
                else {
                  if(snapshot.data?.isEmpty == true){
                    return 0.height;
                  }
                  if (snapshot.hasData || _list.isNotEmpty && snapshot.data is List && snapshot.data!.isNotEmpty) {
                   // print("special offers received ${snapshot.data}");
                    _list = (snapshot.data ?? []).map((offer) {
                      return OfferSliderItem(offer: offer);
                    }).toList();
                    return Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text.rich(TextSpan(children: [
                              TextSpan(
                               text:  "${AppLocalizations.of(context)?.special}",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                    fontSize: 18, fontWeight: FontWeight.w700, color: appBlue),
                              ),
                              TextSpan(
                                text:  " ${AppLocalizations.of(context)?.offers}",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                    fontSize: 18, fontWeight: FontWeight.w700, color: appRed),
                              ),
                            ])),

                            InkWell(
                                onTap: () {
                                  Navigator.of(context)
                                      .pushNamed(SpecialOffersScreen.route);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Text(
                                    "${AppLocalizations.of(context)?.seeAll}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                        fontSize: 14, fontWeight: FontWeight.w700, color: appBlue),
                                  ),
                                ))
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height*0.25,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: _list.length,
                            itemBuilder: (ctx, index) {
                              return _list[index];
                            },
                          ),
                        ),
                        6.height,
                         Align(
                          alignment: AlignmentDirectional.bottomCenter,
                          child: SmoothPageIndicator(
                            controller: _pageController,
                            count: _list.length,
                            effect: const ExpandingDotsEffect(
                              activeDotColor: appBlue,
                              dotColor: appBlueLight,
                              dotHeight: 5,
                              dotWidth: 5,
                            ),
                          ),
                        )
                      ],
                    );
                  } else {
                    return  Center(
                      child:0.height,
                    );
                  }
                }
              },
           );
          },
        );
  }
}
