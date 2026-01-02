import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/choice_chips.dart';
import 'package:autorent/ui/components/shimmers/choice_chips_shimmer.dart';
import 'package:autorent/ui/components/shimmers/price_range_bar_shimmer.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/components/car_models_view.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/components/price_range_bar.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/components/price_range_by_mode_view.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/vm/car_filters_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class CarsFilterStatelessSheet extends StatelessWidget {
  final Function(
    String? carBody,
    String? carMake,
    String? carModel,
    String? carTransmission,
    String? carDoors,
    String? carFuelType,
    String? carCategory,
    double? minRange,
    double? maxRange,
    String rangeType,
  ) onFilterApply;
  final Function? onResetFilter;

  const CarsFilterStatelessSheet(
      {super.key, required this.onFilterApply, this.onResetFilter});

  @override
  Widget build(BuildContext context) {
    var viewModel = Provider.of<CarsListViewModel>(context, listen: false);
    var viewModelFilters =
        Provider.of<CarFiltersViewModel>(context, listen: false);

    String? carBody = viewModel.params.bodyType;
    String? carCategory = viewModel.params.carCategory;
    //debugPrint("car doors selected: ${viewModel.params.doors}");
    String? carTransmission = viewModel.params.transmission;
    String? carDoors = viewModel.params.doors;

    String? carFuelType = viewModel.params.fuelType;
    String? carMake = viewModel.params.make;
    String rangeType =
        viewModel.params.priceType ?? PriceMode.DAILY.name.toLowerCase();
    String? carModel =
        viewModel.params.make != null ? viewModel.params.model : null;
    if (viewModel.params.make == null) {
      context.read<CarFiltersViewModel>().setCarMake(null);
    } else {
      context
          .read<CarFiltersViewModel>()
          .setCarMake(CarMake(id: int.parse(viewModel.params.make ?? "0")));
    }
    double minRange = 0;

    double maxRange = 0;

    return AnimatedContainer(
        padding: 16.verticalPadding,
        duration: const Duration(seconds: 2), // Duration of the animation
        curve: Curves.easeInOut,
        child: Column(
          children: [
            Padding(
              padding: 16.horizontalPadding,
              child: Column(children: [
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Container(
                    width: 80,
                    height: 4,
                    decoration: BoxDecoration(
                        color: appGrayLight,
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                12.height,
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Text(
                    "${AppLocalizations.of(context)?.filter}",
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
                  ),
                ),
                8.height,
                const Divider(
                  thickness: 0.7,
                  color: appGrayLight,
                ),
              ],),
            ),


            Expanded(
              child: Container(
                color: appBlue10.withValues(alpha: 0.01),
                padding: 16.horizontalPadding,
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      12.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          "${AppLocalizations.of(context)?.carBody}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      3.height,
                      Consumer<CarFiltersViewModel>(
                        builder: (_, viewModel, __) {
                          return FutureBuilder(
                              future: viewModel.getCarBodies(),
                              builder: (ctx, snapshots) {
                                if (viewModel.isBodyLoading) {
                                  return const ChoiceChipsShimmer();
                                } else if (snapshots.hasData) {
                                  List<CarBody> bodies =
                                      snapshots.data as List<CarBody>;
                                  int defaultValue = bodies
                                          .where(
                                              (body) => body.id.toString() == carBody)
                                          .isNotEmpty
                                      ? bodies.indexWhere((body) =>
                                              body.id.toString() == carBody) +
                                          1
                                      : 0;
                                  return ChoiceChips(
                                    key: const Key("car-body-chips"),
                                    defaultSelected: defaultValue,
                                    labels: bodies
                                        .map((body) => body.title.toString())
                                        .toList()
                                      ..insert(0, "All"),
                                    onChipSelect: (label) {
                                      if (label == "All") {
                                        carBody = null;
                                        return;
                                      }
                                      carBody = bodies
                                          .where((body) => body.title == label)
                                          .first
                                          .id
                                          .toString();
                                    },
                                  );
                                } else {
                                  return 0.height;
                                }
                              });
                        },
                      ),
                      15.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          "${AppLocalizations.of(context)?.carCategory}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      3.height,
                      Consumer<CarFiltersViewModel>(
                        builder: (_, viewModel, __) {
                          return FutureBuilder(
                              future: viewModel.getCarCategories(),
                              builder: (ctx, snapshots) {
                                if (viewModel.isBodyLoading) {
                                  return const ChoiceChipsShimmer();
                                } else if (snapshots.hasData) {
                                  List<CarCategory> categories =
                                  snapshots.data as List<CarCategory>;
                                  int defaultValue = categories
                                      .where(
                                          (cat) => cat.id.toString() == carCategory)
                                      .isNotEmpty
                                      ? categories.indexWhere((cat) =>
                                  cat.id.toString() == carCategory) +
                                      1
                                      : 0;
                                  return ChoiceChips(
                                    key: const Key("car-body-chips"),
                                    defaultSelected: defaultValue,
                                    labels: categories
                                        .map((cat) => cat.title.toString())
                                        .toList()
                                      ..insert(0, "All"),
                                    onChipSelect: (label) {
                                      if (label == "All") {
                                        carCategory = null;
                                        return;
                                      }
                                      carCategory = categories
                                          .where((cat) => cat.title == label)
                                          .first
                                          .id
                                          .toString();
                                    },
                                  );
                                } else {
                                  return 0.height;
                                }
                              });
                        },
                      ),
                      15.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          "${AppLocalizations.of(context)?.carBrand}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      3.height,
                      Consumer<CarFiltersViewModel>(
                        builder: (_, viewModelCarFilter, __) {
                          return FutureBuilder(
                              future: viewModelCarFilter.getCarMakes(),
                              builder: (ctx, snapshots) {
                                if (viewModelCarFilter.isBrandLoading) {
                                  return const ChoiceChipsShimmer();
                                } else if (snapshots.hasData) {
                                  List<CarMake> makes =
                                      snapshots.data as List<CarMake>;
                                  int defaultValue = makes
                                          .where(
                                              (make) => make.id.toString() == carMake)
                                          .isNotEmpty
                                      ? makes.indexWhere((make) =>
                                              make.id.toString() == carMake) +
                                          1
                                      : 0;
                                  return ChoiceChips(
                                    key: const Key("car-make-chips"),
                                    defaultSelected: defaultValue,
                                    labels: makes
                                        .map((make) => make.title.toString())
                                        .toList()
                                      ..insert(0, "All"),
                                    onChipSelect: (label) {
                                      if (label == "All") {
                                        viewModelFilters.setCarMake(null);
                                        carMake = null;
                                        return;
                                      }
                                      carMake = makes
                                          .where((body) => body.title == label)
                                          .first
                                          .id
                                          .toString();

                                      viewModelFilters.setCarMake(makes
                                          .where((body) => body.title == label)
                                          .first);
                                    },
                                  );
                                } else {
                                  return 0.height;
                                }
                              });
                        },
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 500),
                        // Set the duration for the size animation
                        curve: Curves.linear,
                        child: CarModelsView(
                          carModel: carModel,
                          onModelSelect: (model) {
                            carModel = model;
                          },
                        ),
                      ),
                      15.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          "${AppLocalizations.of(context)?.carTransmission}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      3.height,
                      FutureBuilder(
                          future: viewModelFilters.getCarTransmissions(),
                          builder: (ctx, snapshots) {
                            if (viewModelFilters.isBodyLoading) {
                              return const ChoiceChipsShimmer();
                            } else if (snapshots.hasData) {
                              List<TransmissionModel> transmissions =
                                  snapshots.data as List<TransmissionModel>;
                              int defaultValue = transmissions
                                      .where((transmission) =>
                                          transmission.id.toString() ==
                                          carTransmission)
                                      .isNotEmpty
                                  ? transmissions.indexWhere((transmission) =>
                                          transmission.id.toString() ==
                                          carTransmission) +
                                      1
                                  : 0;
                              return ChoiceChips(
                                key: const Key("car-transmission-chips"),
                                defaultSelected: defaultValue,
                                labels: transmissions
                                    .map((body) => body.title.toString())
                                    .toList()
                                  ..insert(0, "All"),
                                onChipSelect: (label) {
                                  if (label == "All") {
                                    carTransmission = null;
                                    return;
                                  }
                                  carTransmission = transmissions
                                      .where((body) => body.title == label)
                                      .first
                                      .id
                                      .toString();

                                  debugPrint(
                                      "car transmission value: $carTransmission");
                                },
                              );
                            } else {
                              return 0.height;
                            }
                          }),
                      15.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          "${AppLocalizations.of(context)?.carDoors}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      3.height,

                      FutureBuilder(
                          future: viewModelFilters.getCarDoors(),
                          builder: (ctx, snapshots) {
                            // debugPrint(
                            //     "car doors selected 2: ${viewModel.params.doors}");
                            if (viewModelFilters.isBodyLoading) {
                              return const ChoiceChipsShimmer();
                            } else if (snapshots.hasData) {
                              List<DoorModel> doors =
                                  snapshots.data as List<DoorModel>;
                              int defaultValue = doors
                                      .where((door) =>
                                          door.id.toString() ==
                                          viewModel.params.doors)
                                      .isNotEmpty
                                  ? doors.indexWhere((transmission) =>
                                          transmission.id.toString() ==
                                          carTransmission) +
                                      1
                                  : 0;
                              //debugPrint("car doors default value: $defaultValue");
                              return ChoiceChips(
                                key: const Key("car-doors-chips"),
                                defaultSelected:
                                    int.parse(viewModel.params.doors ?? "0") - 1,
                                labels: doors
                                    .map((door) => door.title.toString())
                                    .toList()
                                  ..insert(0, "All"),
                                onChipSelect: (label) {
                                  if (label == "All") {
                                    carDoors = null;
                                    return;
                                  }
                                  carDoors = doors
                                      .where((door) => door.title == label)
                                      .first
                                      .id
                                      .toString();
                                },
                              );
                            } else {
                              return 0.height;
                            }
                          }),
                      15.height,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Text(
                          "${AppLocalizations.of(context)?.fuelType}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      3.height,
                      FutureBuilder(
                          future: viewModelFilters.getCarFuelTypes(),
                          builder: (ctx, snapshots) {
                            if (viewModelFilters.isBodyLoading) {
                              return const ChoiceChipsShimmer();
                            } else if (snapshots.hasData) {
                              List<FuelTypeModel> fuelTypes =
                                  snapshots.data as List<FuelTypeModel>;
                              debugPrint("fuel types: ${fuelTypes.length}");
                              int defaultValue = fuelTypes
                                      .where((fuelType) =>
                                          fuelType.id.toString() == carFuelType)
                                      .isNotEmpty
                                  ? fuelTypes.indexWhere((fuelType) =>
                                          fuelType.id.toString() == carFuelType) +
                                      1
                                  : 0;
                              return ChoiceChips(
                                key: const Key("car-fuel-type-chips"),
                                defaultSelected: defaultValue,
                                labels: fuelTypes
                                    .map((fuelType) => fuelType.title.toString())
                                    .toList()
                                  ..insert(0, "All"),
                                onChipSelect: (label) {
                                  if (label == "All") {
                                    carFuelType = null;
                                    return;
                                  }
                                  carFuelType = fuelTypes
                                      .where((fuelType) => fuelType.title == label)
                                      .first
                                      .id
                                      .toString();
                                },
                              );
                            } else {
                              return 0.height;
                            }
                          }),
                      15.height,
                      //daily range
                      Consumer<CarFiltersViewModel>(
                          builder: (_, filtersViewModel, __) {
                        return FutureBuilder(
                            future: filtersViewModel.getPriceRanges(),
                            builder: (ctx, snapshots) {
                              if (filtersViewModel.isPriceRangeLoading) {
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Text(
                                        "${AppLocalizations.of(context)?.priceRange}",
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    3.height,
                                    const PriceRangeBarShimmer(),
                                    40.height
                                  ],
                                );
                              } else if (snapshots.hasData) {
                                PriceRange range = snapshots.data as PriceRange;
                                return PriceRangeByModeView(
                                    range: range,
                                    defaultRange: SfRangeValues(viewModel.params.min, viewModel.params.max),
                                    defaultPriceType: viewModel.params.priceType ?? PriceMode.DAILY.name.toLowerCase(),
                                    onRangeTypeChange: (type) {
                                      rangeType = type;
                                    },
                                    onRangeChange: (range) {
                                      minRange = range.start;
                                      maxRange = range.end;
                                    });
                              } else {
                                return 0.height;
                              }
                            });
                      }),

                    // 20.height,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: 16.horizontalPadding,
              child: Column(children: [
                const Divider(
                  thickness: 0.7,
                  color: appGrayLight,
                ),
                10.height,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: AppFilledButton(
                          color: appGrayLight,
                          elevation: 0,
                          child: Text(
                            "${AppLocalizations.of(context)?.reset}",
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          onPressed: () {
                            if (onResetFilter != null) {
                              onResetFilter!();
                            }
                            Navigator.of(context).pop();
                          }),
                    ),
                    24.width,
                    Expanded(
                      child: AppFilledButton(
                          elevation: 0,
                          child: Text(
                            "${AppLocalizations.of(context)?.apply}",
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: appWhite),
                          ),
                          onPressed: () {
                            onFilterApply(
                                carBody,
                                carMake,
                                carModel,
                                carTransmission,
                                carDoors,
                                carFuelType,
                                carCategory,
                               minRange >0 ? minRange : null,
                               maxRange > 0 ? maxRange : null,
                                rangeType);
                            Navigator.of(context).pop();
                          }),
                    )
                  ],
                ),
                20.height,
              ],),
            )

          ],
        ));
  }
}
