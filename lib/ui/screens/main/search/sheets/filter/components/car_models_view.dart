import 'package:autorent/ui/components/choice_chips.dart';
import 'package:autorent/ui/components/shimmers/choice_chips_shimmer.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/vm/car_filters_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarModelsView extends StatelessWidget {
  final String? carModel;
  final Function(String? selectedModel) onModelSelect;

  const CarModelsView(
      {super.key, required this.carModel, required this.onModelSelect});

  @override
  Widget build(BuildContext context) {
    return Selector<CarFiltersViewModel, CarMake?>(
      selector: (_, viewModel) => viewModel.carMake, // Select carMake
      builder: (_, carMake, __) {
        return Container(
            child: carMake == null
                ? const SizedBox.shrink()
                : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    15.height,
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Text(
                        "Car Model",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    3.height,
                    FutureBuilder(
                        future: context
                            .read<CarFiltersViewModel>()
                            .getCarModels(int.tryParse(carMake.id.toString()) ?? 1),
                        builder: (ctx, snapshots) {
                          if(snapshots.connectionState == ConnectionState.waiting){
                            return const ChoiceChipsShimmer();
                          }
                          if (snapshots.hasData) {
                            List<CarModel> models =
                                snapshots.data as List<CarModel>;
                            int defaultValue = models
                                    .where(
                                        (model) => model.id.toString() == carModel)
                                    .isNotEmpty
                                ? models.indexWhere((model) =>
                                        model.id.toString() == carModel) +
                                    1
                                : 0;
                            return ChoiceChips(
                              key: const Key("car-model-chips"),
                              defaultSelected: defaultValue,
                              labels: models
                                  .map((make) => make.title.toString())
                                  .toList()
                                ..insert(0, "All"),
                              onChipSelect: (label) {
                                if (label == "All") {
                                  onModelSelect(null);
                                  return;
                                }
                                onModelSelect(models
                                    .where((body) => body.title == label)
                                    .first
                                    .id
                                    .toString());
                              },
                            );
                          } else {
                            return const SizedBox
                                .shrink(); // Empty space when data is loading
                          }
                        },
                      ),
                  ],
                ));
      },
    );
  }
}
