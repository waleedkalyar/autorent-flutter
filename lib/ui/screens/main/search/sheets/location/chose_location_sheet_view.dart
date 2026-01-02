import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/search/sheets/location/item_location.dart';
import 'package:autorent/ui/screens/main/search/sheets/location/vm/office_locations_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChoseLocationSheetView extends StatelessWidget {
  final String title;
  final Function(Area area) onSelect;

  const ChoseLocationSheetView(
      {super.key, this.title = "Pick-Up Location", required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhite,
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          45.height,
          AppBar(
            backgroundColor: appWhite,
            surfaceTintColor: appWhite,
            leading: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                customBorder: const CircleBorder(),
                child: const Icon(
                  Icons.close,
                  size: 24,
                )),
            title: Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.only(left: 12.0, right: 12, bottom: 12),
          //   child: Column(
          //     mainAxisSize: MainAxisSize.max,
          //     children: [
          //       SearchFilterField(
          //         onClick: () {},
          //         showFilterIcon: false,
          //         readOnly: false,
          //         hintText: "Search airport, city, station etc",
          //       ),
          //     ],
          //   ),
          // ),
          15.height,
          Consumer<OfficeLocationsViewModel>(
            builder: (_, viewModel, __) {
              return FutureBuilder(
                  future: viewModel.getOfficeLocations(),
                  builder: (ctx, snapshots) {
                    if (snapshots.connectionState == ConnectionState.waiting) {
                      return const Expanded(
                          child: Center(
                        child: LoadingView(),
                      ));
                    } else {
                      if (snapshots.hasData) {
                        List<Area> areas = snapshots.data ?? [];
                        return Expanded(
                          child: ListView.separated(
                              itemBuilder: (ctx, index) {
                                return ItemLocation(
                                  area: areas[index],
                                  onItemClick: (location) {
                                    Navigator.of(context).pop();
                                    onSelect(location);

                                  },
                                );
                              },
                              separatorBuilder: (ctx, index) {
                                return const Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 12.0),
                                  child: Divider(
                                    color: appGrayLight,
                                    thickness: 0.7,
                                  ),
                                );
                              },
                              itemCount: areas.length),
                        );
                      } else {
                        return const Expanded(
                            child: Center(
                          child: NoDataView(),
                        ));
                      }
                    }
                  });
            },
          )
        ],
      ),
    );
  }
}
