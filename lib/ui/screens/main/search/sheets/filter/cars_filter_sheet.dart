import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/choice_chips.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/components/price_range_bar.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/vm/car_filters_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class CarsFilterSheet extends StatefulWidget {
  final Function(String priceMode, String sortMode, String? carBody,
      String? carMake, double minRange, double maxRange) onFilterApply;
  final Function? onResetFilter;
  final PriceMode priceMode;
  const CarsFilterSheet(
      {super.key, required this.onFilterApply, this.onResetFilter, required this.priceMode});

  @override
  State<CarsFilterSheet> createState() => _CarsFilterSheetState();
}

class _CarsFilterSheetState extends State<CarsFilterSheet> {
  late CarsListViewModel viewModel;

  late String priceMode;
  late String sortMode;
  late String? carBody;
  late String? carMake;
  late String? carModel;

  late double maxRange, minRange;

  @override
  void initState() {
    viewModel = Provider.of<CarsListViewModel>(context, listen: false);

    priceMode = priceMode;
    sortMode = viewModel.params.sortBy ?? SortOrder.values.first.value;
    carBody = viewModel.params.bodyType;
    carMake = viewModel.params.make;
    carModel = carMake != null ? viewModel.params.model : null;

    minRange = 0;

    maxRange = 0;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: 16.allPadding,
        child: Wrap(
          children: [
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
                "Sort & Filter",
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
            12.height,
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      "Car Body",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                  3.height,
                 FutureBuilder(
                          future: context.read<CarFiltersViewModel>().getCarBodies(),
                          builder: (ctx, snapshots) {
                            if (snapshots.hasData) {
                              List<CarBody> bodies =
                                  snapshots.data as List<CarBody>;
                              int defaultValue = bodies
                                      .where((body) =>
                                          body.id.toString() == carBody)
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
                    },
                  ),
                  15.height,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      "Car Brand",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                  3.height,
                  FutureBuilder(
                          future: context.read<CarFiltersViewModel>().getCarMakes(),
                          builder: (ctx, snapshots) {
                            if (snapshots.hasData) {
                              List<CarMake> makes =
                                  snapshots.data as List<CarMake>;
                              int defaultValue = makes
                                      .where((make) =>
                                          make.id.toString() == carMake)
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
                                    setState(() {
                                      carMake = null;
                                      carModel = null;
                                      viewModel.params.model = null;
                                    });

                                    return;
                                  }
                                  setState(() {
                                    carMake = makes
                                        .where((body) => body.title == label)
                                        .first
                                        .id
                                        .toString();
                                    carModel = null;
                                    viewModel.params.model = null;
                                  });
                                },
                              );
                            } else {
                              return 0.height;
                            }
                    },
                  ),
                  // carMake != null ? 15.height : 0.height,
                  // carMake != null
                  //     ? Padding(
                  //         padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //         child: Text(
                  //           "Car Model",
                  //           style: Theme.of(context)
                  //               .textTheme
                  //               .headlineMedium
                  //               ?.copyWith(
                  //                   fontSize: 16, fontWeight: FontWeight.w600),
                  //         ),
                  //       )
                  //     : 0.height,
                  // carMake != null ? 3.height : 0.height,
                  // carMake != null
                  //     ? Consumer<CarFiltersViewModel>(
                  //         builder: (_, viewModel, __) {
                  //           return FutureBuilder(
                  //               future: viewModel.getCarModels(
                  //                   int.tryParse(carMake ?? "1") ?? 1),
                  //               builder: (ctx, snapshots) {
                  //                 if (snapshots.hasData) {
                  //                   List<CarModel> models =
                  //                       snapshots.data as List<CarModel>;
                  //                   int defaultValue = models
                  //                           .where((model) =>
                  //                               model.id.toString() == carModel)
                  //                           .isNotEmpty
                  //                       ? models.indexWhere((model) =>
                  //                               model.id.toString() ==
                  //                               carModel) +
                  //                           1
                  //                       : 0;
                  //                   // if (carModel == null) defaultValue = 0;
                  //                   print("Model default -> $defaultValue");
                  //                   return ChoiceChips(
                  //                     key: const Key("car-model-chips"),
                  //                     defaultSelected: defaultValue,
                  //                     labels: models
                  //                         .map((make) => make.title.toString())
                  //                         .toList()
                  //                       ..insert(0, "All"),
                  //                     onChipSelect: (label) {
                  //                       if (label == "All") {
                  //                         carModel = null;
                  //                         return;
                  //                       }
                  //                       carModel = models
                  //                           .where(
                  //                               (body) => body.title == label)
                  //                           .first
                  //                           .id
                  //                           .toString();
                  //                     },
                  //                   );
                  //                 } else {
                  //                   return 0.height;
                  //                 }
                  //               });
                  //         },
                  //       )
                  //     : 0.height,
                  15.height,
                  Consumer<CarFiltersViewModel>(
                      builder: (_, filtersViewModel, __) {
                    return FutureBuilder(
                        future: filtersViewModel.getPriceRanges(),
                        builder: (ctx, snapshots) {
                          if (snapshots.hasData) {
                            PriceRange range = snapshots.data as PriceRange;
                            minRange = viewModel.params.min != null
                                ? double.parse(viewModel.params.min ?? "0")
                                : range.toMinMaxFromMode(widget.priceMode).key;
                            maxRange = viewModel.params.max != null
                                ? double.parse(viewModel.params.max ?? "0")
                                : double.parse(range.monthly?.max ?? "0");
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4.0),
                                  child: Text(
                                    "Price Range",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600),
                                  ),
                                ),
                                3.height,
                                PriceRangeBar(
                                  defaultRange:
                                      SfRangeValues(minRange, maxRange),
                                  min: double.parse(range.daily?.min ?? "0"),
                                  max: double.parse(range.monthly?.max ?? "1"),
                                  intervalSize: 450,
                                  onRangeChange: (range) {
                                    minRange = range.start;
                                    maxRange = range.end;
                                  },
                                ),
                                40.height
                              ],
                            );
                          } else {
                            return 0.height;
                          }
                        });
                  }),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //   child: Text(
                  //     "Sort By",
                  //     style: Theme.of(context)
                  //         .textTheme
                  //         .headlineMedium
                  //         ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                  //   ),
                  // ),
                  // 3.height,
                  // ChoiceChips(
                  //   defaultSelected: SortOrder.values
                  //       .indexWhere((order) => order.value == sortMode),
                  //   labels:
                  //       SortOrder.values.map((order) => order.name).toList(),
                  //   onChipSelect: (label) {
                  //     print(SortOrder.fromName(label).value);
                  //     sortMode = SortOrder.fromName(label).value;
                  //   },
                  // ),
                  20.height,
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  //   child: Text(
                  //     "Rating",
                  //     style: Theme.of(context)
                  //         .textTheme
                  //         .headlineMedium
                  //         ?.copyWith(
                  //             fontSize: 16, fontWeight: FontWeight.w600),
                  //   ),
                  // ),
                  // 3.height,
                  // ChoiceChips(
                  //   labels: const ["All", "★ 5", "★ 4", "★ 3", "★ 2", "★ 1"],
                  //   onChipSelect: (label) {},
                  // ),
                ],
              ),
            ),
            10.height,
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            30.height,
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: AppFilledButton(
                      color: appGrayLight,
                      elevation: 0,
                      child: Text(
                        "Reset",
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      onPressed: () {
                        if (widget.onResetFilter != null) {
                          widget.onResetFilter!();
                        }
                        Navigator.of(context).pop();
                      }),
                ),
                24.width,
                Expanded(
                  child: AppFilledButton(
                      elevation: 0,
                      child: Text(
                        "Apply",
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(color: appWhite),
                      ),
                      onPressed: () {
                        widget.onFilterApply(priceMode, sortMode, carBody,
                            carMake, minRange, maxRange);
                        Navigator.of(context).pop();
                      }),
                )
              ],
            ),
            70.height,
          ],
        ));
  }
}
