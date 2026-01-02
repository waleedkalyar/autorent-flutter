import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class ItemDate extends StatelessWidget {
  final String date;
  const ItemDate({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
      Text(date, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: appGray.withOpacity(0.5)),),
       12.width,
        Expanded(child: Divider(thickness: 0.7, color: appGray.withOpacity(0.5),))
    ],);
  }
}
