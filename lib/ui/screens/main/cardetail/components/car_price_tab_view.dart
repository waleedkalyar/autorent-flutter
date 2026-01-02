import 'dart:ffi';

import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/ui/screens/main/cardetail/vm/car_detail_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarPriceTabView extends StatefulWidget {
  final CarDetail car;
  final PriceMode mode;

  const CarPriceTabView({super.key, required this.car, required this.mode});

  @override
  State<CarPriceTabView> createState() => _CarPriceTabViewState();
}

class _CarPriceTabViewState extends State<CarPriceTabView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late PreferenceManager preferenceManager;

  late CarDetailViewModel viewModel;
  late AppViewModel appViewModel;

  int _selectedIndex = 0;

  late List<PriceMode> activeTabsList;

  @override
  void initState() {
    preferenceManager = PreferenceManager.getInstance();

    activeTabsList = [];
    if(preferenceManager.getCurrentCountry().isDailyPriceActive && widget.car.isDailyActive){
      activeTabsList.add(PriceMode.DAILY);
    }
    if(preferenceManager.getCurrentCountry().isWeeklyPriceActive && widget.car.isWeeklyActive){
      activeTabsList.add(PriceMode.WEEKLY);
    }
    if(preferenceManager.getCurrentCountry().isMonthlyPriceActive && widget.car.isMonthlyActive){
      activeTabsList.add(PriceMode.MONTHLY);
    }



    _tabController = TabController(length: activeTabsList.length, vsync: this);
    viewModel = context.read<CarDetailViewModel>();
    appViewModel = context.read<AppViewModel>();


    if (widget.mode == PriceMode.DAILY) {
      setState(() {
        _selectedIndex = 0;
      });
    } else if (widget.mode == PriceMode.WEEKLY) {
      _selectedIndex = 1;
    } else {
      setState(() {
        _selectedIndex = 2;
      });
    }
    _tabController.index = _selectedIndex;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.addListener(_onPriceModeChanged);
      appViewModel.addListener(_onPriceDurationChange);
      viewModel.setPriceModeByDuration(appViewModel.duration);
      //debugPrint("price mode -> ${context.read<CarDetailViewModel>().priceMode}");
    });


    //context.read<AppViewModel>().addListener(_onPriceModeChanged);

    super.initState();
  }


  void _onPriceDurationChange(){
    int duration = appViewModel.duration;
    viewModel.setPriceMode(appViewModel.priceMode);
    //debugPrint("_onPriceDurationChange duration()()()()()()()() -> $duration");
    if(duration<7){
      setState(() {
        _selectedIndex = 0;
        _tabController.animateTo(_selectedIndex);
      });
    } else if(duration>=7 && duration<30 && preferenceManager.getCurrentCountry().isWeeklyPriceActive){
     setState(() {
       _selectedIndex = 1;
       _tabController.animateTo(_selectedIndex);
     });
    } else if(duration>=30 && preferenceManager.getCurrentCountry().isMonthlyPriceActive) {
      setState(() {
         _selectedIndex = 2;
         _tabController.animateTo(_selectedIndex);
       });
    }
  }

  void _onPriceModeChanged() {
   // debugPrint("_onPriceModeChanged duration -> wetwetwet--------------8989898989 -> ${appViewModel.priceMode}");
    if(activeTabsList[_selectedIndex]!= appViewModel.priceMode){
      setState(() {
        _selectedIndex = activeTabsList.indexOf(appViewModel.priceMode);
        _tabController.animateTo(_selectedIndex);
      });
    }
    //debugPrint("onPriceModeChanged() called.... for mode -> ${viewModel.priceMode}");
    // if (viewModel.priceMode != widget.mode) {
    //   if (viewModel.priceMode == PriceMode.DAILY) {
    //     setState(() {
    //       _selectedIndex = 0;
    //       _tabController.index = _selectedIndex;
    //     });
    //   } else if (viewModel.priceMode ==
    //       PriceMode.WEEKLY) {
    //     setState(() {
    //       _selectedIndex = 1;
    //       _tabController.index = _selectedIndex;
    //     });
    //   } else {
    //     setState(() {
    //       _selectedIndex = 2;
    //       _tabController.index = _selectedIndex;
    //     });
    //   }
    // }
  }

  @override
  void dispose() {
    viewModel.removeListener(_onPriceModeChanged);
    appViewModel.removeListener(_onPriceDurationChange);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: appWhite,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: appGray.withOpacity(0.1),
              spreadRadius: 0.3,
              blurRadius: 1,
              offset: const Offset(0, -2), // changes position of shadow
            ),
          ],
        ),
        child: TabBar(
            overlayColor: WidgetStateProperty.all(Colors.transparent),
            dividerHeight: 0,
            controller: _tabController,
            labelStyle: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(fontWeight: FontWeight.w700),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: appBlack,
            labelColor: appWhite,
            unselectedLabelColor: appBlack,
            splashBorderRadius: BorderRadius.circular(4),
            indicator: BoxDecoration(
                color: appBlue10, borderRadius: BorderRadius.circular(8)),
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
              context.read<CarRentBookViewModel>().setPriceMode(activeTabsList[index]);

              context.read<AppViewModel>().setPriceMode(activeTabsList[index]);

              viewModel.setPriceMode(activeTabsList[index]);
            },
            tabs: [
             if(activeTabsList.contains(PriceMode.DAILY)) priceTab(widget.car, PriceMode.DAILY, activeTabsList[_selectedIndex] == PriceMode.DAILY),
              if(activeTabsList.contains(PriceMode.WEEKLY)) priceTab(widget.car, PriceMode.WEEKLY, activeTabsList[_selectedIndex] == PriceMode.WEEKLY),
              if(activeTabsList.contains(PriceMode.MONTHLY)) priceTab(widget.car, PriceMode.MONTHLY, activeTabsList[_selectedIndex] == PriceMode.MONTHLY),
            ]),
      ),
    );
  }

  Widget priceTab(
    CarDetail car,
    PriceMode mode,
    bool selected,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        4.height,
        Text(
         PreferenceManager.getInstance().getCurrentLocale().languageCode == "ar" ? mode.valueAr : mode.name,
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(color: appBlueDark),
        ),
        2.height,
        Text(
          "${car.getPriceFromMode(mode)}".toDisplayAfterVatAppliedAmount().toCurrencyWithPosition(),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: selected ? appBlue : appGrayDark,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              fontSize: 14),
        ),
        PreferenceManager.getInstance()
            .getCurrentCountry()
            .isSalePriceActive &&   car.getNoDiscountPriceFromMode(mode)?.isNotEmpty == true
            ? Text(
                car.getNoDiscountPriceFromMode(mode)?.isNotEmpty ==
                        true
                    ? "${car.getNoDiscountPriceFromMode(mode)?.toDisplayAfterVatAppliedAmount().toCurrencyWithPosition()}"
                    : "",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: appRed,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: appRed),
              )
            : 0.height,
      ],
    );
  }
}
