import 'package:animated_visibility/animated_visibility.dart';
import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/load_more_grid_view.dart';
import 'package:autorent/ui/components/load_more_list_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/components/search_filter_field.dart';
import 'package:autorent/ui/screens/main/cardetail/car_detail_screen.dart';
import 'package:autorent/ui/screens/main/carlist/components/loading_car_grid_view.dart';
import 'package:autorent/ui/screens/main/carlist/components/loading_car_list_view.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/screens/main/home/components/cars/car_tile.dart';
import 'package:autorent/ui/screens/main/home/components/cars/cars_grid.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/cars_filter_stateless_sheet.dart';
import 'package:autorent/ui/screens/main/search/sheets/sort/cars_sort_sheet.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class CarsListView extends StatefulWidget {
  final int? makeId;
  final int? catId;
  final int? bodyId;

  const CarsListView({super.key,  this.makeId,  this.catId, this.bodyId});

  @override
  State<CarsListView> createState() => _CarsListViewState();
}

class _CarsListViewState extends State<CarsListView> {
  late PriceMode priceMode;

  final ScrollController _scrollController = ScrollController();

  bool _hasNextData = true;
  Map<int, CarResponse> list = {};

  bool _isNeedToRefresh = true;

  bool _noData = false;

  bool _isLoading = true;

  bool _isFilterVisible = true;

  int? _lastLocation;

  late CarsListViewModel viewModel;

  late AppViewModel appViewModel;

  @override
  void initState() {
    viewModel = Provider.of<CarsListViewModel>(context, listen: false);
    appViewModel = context.read<AppViewModel>();
    viewModel.clearFilters();
    viewModel.setMake(widget.makeId);
    viewModel.setBody(widget.bodyId);
    //debugPrint("make id received -> ${widget.makeId}");
    viewModel.setCategory(widget.catId);
    priceMode = PriceMode.DAILY;
    if (carsMap.values.toList().isEmpty) {
      //print("cars list size on load -> ${carsMap.length}");
      _isNeedToRefresh = true;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.addListener(_onPickUpLocationChanged);
    });

    super.initState();
  }

  void _onPickUpLocationChanged() {
    if (_lastLocation != appViewModel.pickUpLocation?.id) {
      _lastLocation = appViewModel.pickUpLocation?.id;
      loadRefreshCars(viewModel);
    }
  }

  @override
  void dispose() {
    appViewModel.clearDateLocationFilter();
    viewModel.removeListener(_onPickUpLocationChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    if (_isNeedToRefresh) {
      loadRefreshCars(viewModel);
    }
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          10.height,
          SearchFilterField(
            cars: list.values.toList(),
            onItemSelect: (car) {
              Navigator.of(context)
                  .pushNamed(CarDetailScreen.route, arguments: {
                "index": list.values.toList().indexWhere((c) => c.id == car.id),
                "car": car.toJson(),
                "priceMode": priceMode.value
              });
            },
            onClick: () {},
            onFilterClick: () => context.showMyModelBottomSheet(
                bottomSheet: CarsFilterStatelessSheet(
                  onFilterApply:
                      (carBody, carMake, carModel,carTransmission,carDoors ,carFuelType , carCategory, minRange, maxRange, rangeType) {
                    viewModel.updateFilterParams(
                        carBody, carMake, carModel, carTransmission,carDoors ,carFuelType, carCategory,  minRange, maxRange, rangeType);
                    setState(() {
                      _isLoading = true;
                      loadRefreshCars(viewModel);
                    });
                  },
                  onResetFilter: () {
                    setState(() {
                      _isLoading = true;
                      viewModel.clearFilters();
                      loadRefreshCars(viewModel);
                    });
                  },
                ),
                dismissible: true,
                useSafeArea: true),
          ),
          // 8.height,
          _noData ? 5.height : 0.height,
          // Align(
          //         alignment: AlignmentDirectional.centerStart,
          //         child: ChoiceChips(
          //             labels: PriceMode.values.map((p) => p.value).toList(),
          //             onChipSelect: (label) {
          //               setState(() {
          //                 priceMode = PriceMode.fromValue(label);
          //               });
          //               // Provider.of<CarsListViewModel>(context, listen: false).updatePriceMode(label);
          //             })),
          2.height,
          Flexible(
            child: _isLoading
                ? isTablet ? const LoadingCarGridView() : const LoadingCarListView()
                : _noData
                    ? const NoDataView()
                    : NotificationListener<ScrollNotification>(
                        onNotification: (scroll) {
                          // print('inside the onNotification');
                          if (_scrollController.position.userScrollDirection ==
                              ScrollDirection.reverse) {
                            // print('scrolled down');
                            setState(() {
                              _isFilterVisible = false;
                            });
                            //the setState function
                          } else if (_scrollController
                                  .position.userScrollDirection ==
                              ScrollDirection.forward) {
                            // print('scrolled up');
                            setState(() {
                              _isFilterVisible = true;
                            });
                            //setState function
                          }
                          return true;
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 0,
                              bottom: 0,
                              child: isTablet ?
                              LoadMoreGridView.builder(
                                shrinkWrap: true,
                                // physics: const ClampingScrollPhysics(),

                                itemBuilder: (ctx, index) {
                                  return CarTile(
                                    index: index,
                                    car: list.values.toList()[index],
                                    //priceMode: priceMode,
                                    onClick: () {
                                      // print(
                                      //     "car list slug -> ${list.values.toList()[index].slug}");
                                      if(_setCarDurationByPriceMode(context, list.values.toList()[index])) {
                                        Navigator.of(context).pushNamed(
                                            CarDetailScreen.route,
                                            arguments: {
                                              "index": index,
                                              "car": list.values
                                                  .toList()[index]
                                                  .toJson(),
                                              "priceMode": priceMode.value
                                            });
                                      } else {
                                        context.showSnack(message: "This Car is not available for selected duration. please adjust the date and time");
                                      }
                                    },
                                  );
                                },
                                itemCount: list.values.toList().length,
                                hasMoreItem: _hasNextData,
                                controller: _scrollController,
                                restorationId: "car-list",
                                //viewModel.page?.hasMoreData() ?? false,
                                onLoadMore: () => loaMoreList(viewModel),
                                onRefresh: () => loadRefreshCars(viewModel), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                              ),
                              ) :  LoadMoreListView.builder(
                                shrinkWrap: true,
                                // physics: const ClampingScrollPhysics(),

                                itemBuilder: (ctx, index) {
                                  return CarTile(
                                    index: index,
                                    car: list.values.toList()[index],
                                    //priceMode: priceMode,
                                    onClick: () {
                                      // print(
                                      //     "car list slug -> ${list.values.toList()[index].slug}");
                                      if(_setCarDurationByPriceMode(context, list.values.toList()[index])) {
                                        Navigator.of(context).pushNamed(
                                            CarDetailScreen.route,
                                            arguments: {
                                              "index": index,
                                              "car": list.values
                                                  .toList()[index]
                                                  .toJson(),
                                              "priceMode": priceMode.value
                                            });
                                      } else {
                                        context.showSnack(message: "This Car is not available for selected duration. please adjust the date and time");
                                      }
                                    },
                                  );
                                },
                                itemCount: list.values.toList().length,
                                hasMoreItem: _hasNextData,
                                controller: _scrollController,
                                restorationId: "car-list",
                                //viewModel.page?.hasMoreData() ?? false,
                                onLoadMore: () => loaMoreList(viewModel),
                                onRefresh: () => loadRefreshCars(viewModel),
                              ),
                            ),
                            Positioned(
                                bottom: 16,
                                child: AnimatedVisibility(
                                  visible: _isFilterVisible,
                                  enter: slideInVertically(),
                                  exit: slideOutVertically(),
                                  enterDuration:
                                      const Duration(milliseconds: 200),
                                  exitDuration:
                                      const Duration(milliseconds: 200),
                                  child: Material(
                                    color: appBlue,
                                    clipBehavior: Clip.antiAlias,
                                    borderRadius: BorderRadius.circular(8),
                                    elevation: 0.2,
                                    child: IntrinsicHeight(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              context.showMyModelBottomSheet(
                                                  bottomSheet: CarsSortSheet(
                                                    onUpdateSort: () =>
                                                        loadRefreshCars(
                                                            viewModel,
                                                            forceShowReload:
                                                                true),
                                                  ),
                                                  dismissible: true,
                                                  useSafeArea: true);
                                            },
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 4),
                                              child:
                                                  Text.rich(TextSpan(children: [
                                                WidgetSpan(child: 5.width),
                                                WidgetSpan(
                                                    child: SvgPicture.asset(
                                                  Assets.iconsSort,
                                                  width: 16,
                                                  height: 16,
                                                  colorFilter:
                                                      const ColorFilter.mode(
                                                          appWhite,
                                                          BlendMode.srcIn),
                                                )),

                                                WidgetSpan(child: 4.width),
                                                TextSpan(
                                                  text: "${AppLocalizations.of(context)?.sort}",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge
                                                      ?.copyWith(
                                                          color: appWhite,
                                                          fontSize: 15),
                                                ),
                                              ])),
                                            ),
                                          ),
                                          const VerticalDivider(
                                            thickness: 0.7,
                                            color: appWhite,
                                          ),
                                          InkWell(
                                            onTap: () =>
                                                context.showMyModelBottomSheet(
                                                    bottomSheet:
                                                        CarsFilterStatelessSheet(
                                                      onFilterApply: (carBody,
                                                          carMake,
                                                          carModel,
                                                          carTransmission,
                                                          carDoors,
                                                          carFuelType,
                                                          carCategory,
                                                          minRange,
                                                          maxRange, rangeType) {
                                                        viewModel
                                                            .updateFilterParams(
                                                                carBody,
                                                                carMake,
                                                                carModel,
                                                                carTransmission,
                                                                carDoors,
                                                                carFuelType,
                                                                carCategory,
                                                                minRange,
                                                                maxRange, rangeType);
                                                        setState(() {
                                                          _isLoading = true;
                                                          loadRefreshCars(
                                                              viewModel);
                                                        });
                                                      },
                                                      onResetFilter: () {
                                                        setState(() {
                                                          _isLoading = true;
                                                          viewModel
                                                              .clearFilters();
                                                          loadRefreshCars(
                                                              viewModel);
                                                        });
                                                      },
                                                    ),
                                                    dismissible: true,
                                                    useSafeArea: true),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 4),
                                              child:
                                                  Text.rich(TextSpan(children: [
                                                WidgetSpan(
                                                    child: SvgPicture.asset(
                                                  Assets.iconsIcFilter,
                                                  width: 16,
                                                  height: 16,
                                                  colorFilter:
                                                      const ColorFilter.mode(
                                                          appWhite,
                                                          BlendMode.srcIn),
                                                )),
                                                WidgetSpan(child: 4.width),
                                                TextSpan(
                                                  text: "${AppLocalizations.of(context)?.filter}",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge
                                                      ?.copyWith(
                                                          color: appWhite,
                                                          fontSize: 15),
                                                ),
                                                WidgetSpan(child: 5.width),
                                              ])),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                )),
                          ],
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Future loaMoreList(CarsListViewModel viewModel) async {
    // await Future.delayed(const Duration(seconds: 1)); //tod: remove fake wait
    await viewModel.loadMore().then(
      (moreCars) {
        for (var car in moreCars) {
          list[car.id ?? 0] = car;
        }
        setState(() {
          _hasNextData = viewModel.page?.hasMoreData() ?? false;
        });
      },
    );
  }

  loadRefreshCars(CarsListViewModel viewModel,
      {bool forceShowReload = false}) async {
    //list.clear();
    setState(() {
      (list.isEmpty == true || forceShowReload == true)
          ? _isLoading = true
          : _isLoading = false;
    });
    // await Future.delayed(
    //     const Duration(seconds: 3)); // //tod: remove fake wait
    await viewModel.fetchCarsPaginatedList().then((cars) {
      list.clear();
      setState(() {
        for (var car in cars) {
          list[car.id ?? 0] = car;
        }
        // print("list size after refresh first -> ${list.length}");
        _hasNextData = viewModel.page?.hasMoreData() ?? false;
        _isNeedToRefresh = false;
        _noData = list.isEmpty;
        _isLoading = false;
      });
    });
  }


  bool _setCarDurationByPriceMode(BuildContext context, CarResponse car) {


    //TOD(DONE) (VIM): here need to check if the app viewmodel already contains start and end time date from the cars
    // list page. then validate its duration availability for current car, if ok proceed otherwise we need to warn user that
    // your selected duration is not available and resetting time and date.


    var activePriceModes = getActiveModes(car);

    if(activePriceModes.contains(appViewModel.priceMode)) {
      return true;
    } else {

      return false;
    }




    // int duration = appViewModel.duration;
    //
    // if(duration<7 && (!currentCountry.isDailyPriceActive || !car.isDailyActive) && (currentCountry.isWeeklyPriceActive && car.isWeeklyActive)){
    //   end = start.add(const Duration(days: 7)).copyWith(hour: 8, minute: 0);
    // }
    //
    // if(duration<7 && (!currentCountry.isDailyPriceActive || !car.isDailyActive) && (currentCountry.isMonthlyPriceActive && car.isMonthlyActive)){
    //   end = start.add(const Duration(days: 30)).copyWith(hour: 8, minute: 0);
    // }
    //
    // if(duration>=7 && duration <30 && !currentCountry.isWeeklyPriceActive || !car.isWeeklyActive){
    //
    // }


    //--------------- Old legacy code (need to replace)-----------------------------------------//

    // DateTime startDate =
    // DateTime.now().add(const Duration(days: 1)).copyWith(hour: 11, minute: 0);
    //
    // DateTime endDate = startDate.add(const Duration(days: 1)).copyWith(hour: 8, minute: 0);
    //
    // if(!car.isDailyActive){
    //   endDate = startDate.add(const Duration(days: 7)).copyWith(hour: 8, minute: 0);
    // }
    //
    // if(!car.isDailyActive && !car.isWeeklyActive){
    //   endDate = startDate.add(const Duration(days: 30)).copyWith(hour: 8, minute: 0);
    // }
    //
    //
    //
    // debugPrint("_setCarDurationByPriceMode ${car.title} called");
    // appViewModel
    //     .setStartEndDates(startDate, endDate);
  }



  List<PriceMode> getActiveModes(CarResponse car) {
    var currentCountry = PreferenceManager.getInstance().getCurrentCountry();

    List<PriceMode> activeModes = [];
    if(car.isDailyActive && currentCountry.isDailyPriceActive){
      activeModes.add(PriceMode.DAILY);
    }
    if(car.isWeeklyActive && currentCountry.isWeeklyPriceActive){
      activeModes.add(PriceMode.WEEKLY);
    }
    if(car.isMonthlyActive && currentCountry.isMonthlyPriceActive){
      activeModes.add(PriceMode.MONTHLY);
    }

    return activeModes;
  }


}
