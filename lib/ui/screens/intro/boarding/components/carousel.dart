import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/intro/vm/intro_view_model.dart';
import 'package:autorent/ui/screens/main/main_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:page_indicator_plus/page_indicator_plus.dart';

class Carousel extends StatefulWidget {
  const Carousel({super.key});

  @override
  _CarouselState createState() => _CarouselState();
}

class _CarouselState extends State<Carousel>
    with SingleTickerProviderStateMixin {
  final PageController _controller = PageController();
  List<Widget> _list = [];

  @override
  void initState() {

    super.initState();
  }

  void _animateSlider() {
    Future.delayed(const Duration(seconds: 2)).then((_) {
      int nextPage = _controller.page!.round() + 1;
      if (nextPage == _list.length) {
        nextPage = 0;
      }
      _controller
          .animateToPage(nextPage,
              duration: const Duration(seconds: 1), curve: Curves.linear)
          .then((_) => _animateSlider());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<IntroViewModel>(
      builder: (_, viewModel, __) {
        return FutureBuilder(
            future: viewModel.getSplash(),
            builder: (ctx, snapshots) {
              if (snapshots.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: LoadingView(),
                );
              } else {
                if (snapshots.hasData) {
                  List<SplashResponse> splashes = snapshots.data ?? [];
                  _list =
                      splashes.map((item) => SliderBox(splash: item)).toList();
                  return Column(
                    children: [
                      Expanded(
                        child: Stack(
                          children: <Widget>[
                            Container(
                                color: Colors.white,
                                margin: const EdgeInsets.only(bottom: 50),
                                child: PageView(
                                  controller: _controller,
                                  children: _list,
                                )),
                            Positioned.fill(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: PageIndicator(
                                  controller: _controller,
                                  count: _list.length,
                                  size: 8,
                                  layout: PageIndicatorLayout.WARM,
                                  color: appGrayLight,
                                  activeColor: appBlue,
                                  scale: 0.65,
                                  space: 15,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      20.height,
                      const Divider(
                        thickness: 0.7,
                        color: appGrayLight,
                      ),
                      20.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: AppFilledButton(
                                  elevation: 0,
                                  color: appBlueLight,
                                  onPressed: () {
                                    Navigator.of(context)
                                        .pushReplacementNamed(MainScreen.route);
                                  },
                                  child: Text(
                                    "Skip",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(color: appBlue),
                                  )),
                            ),
                            16.width,
                            Expanded(
                              child: AppFilledButton(
                                  elevation: 0,
                                  onPressed: () {
                                    if (_controller.page!.round() <
                                        _list.length - 1) {
                                      _controller.nextPage(
                                          duration:
                                              const Duration(milliseconds: 300),
                                          curve: Curves.easeIn);
                                    } else {
                                      Navigator.of(context)
                                          .pushReplacementNamed(
                                              MainScreen.route);
                                    }
                                  },
                                  child: Text(
                                    "Continue",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(color: appWhite),
                                  )),
                            ),
                          ],
                        ),
                      ),
                      15.height,
                    ],
                  );
                } else {
                  return const Center(
                    child: NoDataView(),
                  );
                }
              }
            });
      },
    );
  }
}

class SliderBox extends StatelessWidget {
  final SplashResponse splash; // Accept the SplashResponse directly

  const SliderBox(
      {super.key, required this.splash}); // Pass the splash directly

  @override
  Widget build(BuildContext context) {
    // var pixRatio = MediaQuery.of(context).devicePixelRatio;
    // print("Splash Banner -> ${MediaQuery.of(context).size.width*pixRatio}x${(MediaQuery.of(context).size.height*0.5)*pixRatio}");
    return Column(
      children: [
        AppNetworkImage(
          imageUrl: "$baseUrlWithProtocol/${splash.media?.path}",
          height: MediaQuery.of(context).size.height * 0.5,
          fit: BoxFit.contain,
          width: double.infinity,
        ),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            splash.title ?? '',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            splash.content ?? '',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: appGray),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
