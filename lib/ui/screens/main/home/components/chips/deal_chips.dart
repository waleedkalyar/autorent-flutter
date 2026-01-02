import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/choice_chips.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/screens/main/home/vm/top_deals_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DealChips extends StatefulWidget {
  const DealChips({super.key});

  @override
  State<DealChips> createState() => _DealChipsState();
}

class _DealChipsState extends State<DealChips> {
  int selectedIndex = 0;

  late String? carMake;

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    context.read<HomeViewModel>().getCarMakes();
    return SizedBox(
      height: 50,
      child: Consumer<HomeViewModel>(
        builder: (_, viewModel, __) {
          if (viewModel.carMakes.isNotEmpty) {
            List<CarMake> makes = viewModel.carMakes;
            int defaultValue = makes.indexWhere((m) => m.id.toString() == context.read<TopDealsViewModel>().params.make) +1;
          //  print("default value after change consumed -> $defaultValue");
            return ChoiceChips(
              key: const Key("car-make-chips"),
              defaultSelected: defaultValue,
              labels: makes.map((make) => make.title.toString()).toList()
                ..insert(0, "${AppLocalizations.of(context)?.all}"),
              onChipSelect: (label) {
                if (label == "${AppLocalizations.of(context)?.all}") {
                  setState(() {
                    carMake = null;
                  });
                } else {
                  setState(() {
                    carMake = makes
                        .where((body) => body.title == label)
                        .first
                        .id
                        .toString();
                  });
                }

                context.read<TopDealsViewModel>().updateMake(carMake);
              },
            );
          } else {
            return 0.height;
          }

        },
      ),
    );
  }
}

const List<String> labels = [
  "All",
  "Mercedes",
  "Tesla",
  "BMW",
  "Toyota",
  "Volvo",
  "Bugatti",
  "Honda"
];
