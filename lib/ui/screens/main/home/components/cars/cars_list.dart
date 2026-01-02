import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/cardetail/car_detail_screen.dart';
import 'package:autorent/ui/screens/main/carlist/cars_list_screen.dart';
import 'package:autorent/ui/screens/main/carlist/components/loading_car_grid_view.dart';
import 'package:autorent/ui/screens/main/carlist/components/loading_car_list_view.dart';
import 'package:autorent/ui/screens/main/home/components/cars/car_tile.dart';
import 'package:autorent/ui/screens/main/home/vm/top_deals_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarsList extends StatelessWidget {
  const CarsList({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    return Consumer<TopDealsViewModel>(
      builder: (_, viewModel, __) {
        return FutureBuilder(
            future: viewModel.fetchCarsPaginatedList(),
            builder: (ctx, snapshots) {
              if (snapshots.connectionState == ConnectionState.waiting) {
                return isTablet? const LoadingCarGridView() : const LoadingCarListView();
              } else {
                if (snapshots.hasData && snapshots.data?.isNotEmpty == true) {
                  List<CarResponse> cars = snapshots.data as List<CarResponse>;
                  return isTablet
                      ? GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (ctx, index) {
                            if (index < cars.length) {
                              var car = cars[index];
                              return CarTile(
                                car: car,
                                index: index,
                                onClick: () {
                                  _setCarDurationByPriceMode(context, car);
                                  Navigator.of(context).pushNamed(
                                      CarDetailScreen.route,
                                      arguments: {
                                        "index": index,
                                        "car": car.toJson(),
                                        "priceMode": PriceMode.DAILY.value
                                      });
                                },
                              );
                            } else {
                              return Column(mainAxisSize: MainAxisSize.min,children: [
                                4.height,
                                InkWell(
                                  customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  onTap: (){
                                   // debugPrint("Explore more tapped -> ${context.read<TopDealsViewModel>().getMakeId()}");
                                    int id = context.read<TopDealsViewModel>().getMakeId();
                                    Navigator.of(context).pushNamed(
                                        CarsListScreen.route,
                                        arguments: {"makeId": id});
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        color: appSlate),
                                    child: Center(
                                        child: Text(
                                          "${AppLocalizations.of(context)?.exploreMoreVehicles}",
                                          style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                                        )),
                                  ),
                                ),
                              ],);
                            }
                          },
                          itemCount: cars.length +1,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                          ),
                        )
                      : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (ctx, index) {
                                var car = cars[index];
                                return CarTile(
                                  car: car,
                                  index: index,
                                  onClick: () {
                                    _setCarDurationByPriceMode(context, car);
                                    Navigator.of(context).pushNamed(
                                        CarDetailScreen.route,
                                        arguments: {
                                          "index": index,
                                          "car": car.toJson(),
                                          "priceMode": PriceMode.DAILY.value
                                        });
                                  },
                                );
                              },
                              itemCount: cars.length,
                            ),
                          4.height,
                          InkWell(
                            customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                            onTap: (){
                             // debugPrint("Explore more tapped -> ${context.read<TopDealsViewModel>().getMakeId()}");
                              int id = context.read<TopDealsViewModel>().getMakeId();
                              Navigator.of(context).pushNamed(
                                  CarsListScreen.route,
                                  arguments: {"makeId": id});
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: appSlate),
                              child: Center(
                                  child: Text(
                                    "${AppLocalizations.of(context)?.exploreMoreVehicles}",
                                    style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                                  )),
                            ),
                          ),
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

  void _setCarDurationByPriceMode(BuildContext context, CarResponse car) {
    DateTime startDate =
    DateTime.now().add(const Duration(days: 1)).copyWith(hour: 11, minute: 0);

    DateTime endDate = startDate.add(const Duration(days: 1)).copyWith(hour: 8, minute: 0);

    if(!car.isDailyActive){
      endDate = startDate.add(const Duration(days: 7)).copyWith(hour: 8, minute: 0);
    }

    if(!car.isDailyActive && !car.isWeeklyActive){
      endDate = startDate.add(const Duration(days: 30)).copyWith(hour: 8, minute: 0);
    }

    //debugPrint("_setCarDurationByPriceMode home ${car.title} called");
    context
        .read<AppViewModel>()
        .setStartEndDates(startDate, endDate);
  }
}
