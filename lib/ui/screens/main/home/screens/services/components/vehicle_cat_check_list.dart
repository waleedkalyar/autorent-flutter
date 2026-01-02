

import 'package:autorent/ui/screens/main/home/screens/services/components/item_checkbox.dart';
import 'package:flutter/material.dart';

class VehicleCatCheckList extends StatefulWidget {
  final Function( Map<String, bool>  categories) onUpdateCats;

  const VehicleCatCheckList({super.key, required this.onUpdateCats});

  @override
  State<VehicleCatCheckList> createState() => _VehicleCatCheckListState();
}

class _VehicleCatCheckListState extends State<VehicleCatCheckList> {

  Map<String, bool> vehicleCategories = {
    "Bus": false,
    "Commercial": false,
    "Hatchback": false,
    "Luxury": false,
    "Pickups": false,
    "Sedan": false,
    "SUV": false,
  };

  @override
  Widget build(BuildContext context) {

    return GridView.builder(
      itemBuilder: (ctx, index) {
        return ItemCheckbox(
          title: vehicleCategories.keys.toList()[index],
          status: vehicleCategories.values.toList()[index],
          onCheckUpdate: (title, value) {
            vehicleCategories[title] = value;
            widget.onUpdateCats(vehicleCategories);
          },
        );
      },
      itemCount: 7,
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 0, childAspectRatio: 3),
    );
    // return GridView.builder(
    //   gridDelegate:
    //       const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
    //   itemBuilder: (BuildContext context, int index) {
    //     ItemCheckbox();
    //   },
    //   itemCount: 7,
    //   shrinkWrap: true,
    // );

  }
}


