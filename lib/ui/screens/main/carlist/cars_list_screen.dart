import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/carlist/components/cars_list_view.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/screens/main/search/components/search_card_view.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/vm/car_filters_view_model.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarsListScreen extends StatelessWidget {
  static const String route = "cars-list";

  const CarsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, Object?>;
    int? makeId = int.tryParse(arguments["makeId"].toString());
    int? categoryId = int.tryParse(arguments["categoryId"].toString());
    int? bodyId = int.tryParse(arguments["bodyId"].toString());
    //debugPrint("car category id : $categoryId");
    //debugPrint("car make id : $makeId");
    //debugPrint("car body id : $bodyId");
    context.read<CarFiltersViewModel>().preFetchFilters();
    return Scaffold(
      backgroundColor: appWhite,
      body: SafeArea(
          child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: const BoxDecoration(color: appWhite),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 22,
                        color: appBlack,
                      ),
                    )),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "${AppLocalizations.of(context)?.carsAvailable}",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                          color: appBlack,
                          fontWeight: FontWeight.w700,
                          fontSize: 20),
                    ),
                    InkWell(
                      onTap: () => context.showMyTopModelBottomSheet(
                          bottomSheet: SearchCardView(onSearchClick: (startTime,endTime) {
                            context.read<CarsListViewModel>().filterByLocation();
                          }, activeModes: const [PriceMode.DAILY,PriceMode.WEEKLY,PriceMode.MONTHLY],),
                          dismissible: true),
                      child: Row(
                        children: [
                          Selector<AppViewModel, ({DateTime start,DateTime end})>(
                            builder: (_,dateRange,__) {
                              return Text(
                                "${dateRange.start.toTime12MonthNameDate()} - ${dateRange.end.toTime12MonthNameDate()}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 12),
                              );
                            }, selector: (_ , vm ) => (start:vm.startDate, end:vm.endDate),
                          ),
                          4.width,
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 16,
                            color: appBlack,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {},
                  child: const Padding(
                    padding: EdgeInsets.all(6.0),
                    child: Icon(
                      Icons.more_vert,
                      size: 24,
                      color: appTransparent,
                    ),
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  CarsListView(
                    makeId: makeId,
                    catId: categoryId,
                    bodyId: bodyId,
                  ),
                ],
              ),
            ),
          )
        ],
      )),
    );
  }
}
