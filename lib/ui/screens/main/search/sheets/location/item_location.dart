import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class ItemLocation extends StatelessWidget {
  final Area area;
  final Function(Area area) onItemClick;
  const ItemLocation({super.key, required this.onItemClick, required this.area});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
      dense: true,
      onTap: (){
        onItemClick(area);
      },
      title: Text(
        area.city.toSpaceFromDash.toCapitalized,
        style: Theme.of(context).textTheme.labelLarge,
      ),
      subtitle: Text(
        area.title,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: appGray),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 20,
        color: appBlack,
      ),
    );
  }
}
