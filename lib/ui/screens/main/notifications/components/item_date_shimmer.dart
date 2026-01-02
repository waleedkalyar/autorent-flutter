import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ItemDateShimmer extends StatelessWidget {
  const ItemDateShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Shimmer.fromColors(
          baseColor: appGray.withValues(alpha: 0.5), // Shimmer base color
          highlightColor: appGrayLight, // Shimmer highlight color
          child: Container(
            width: 80, // Set width for date container (adjust as needed)
            height: 14, // Set height for date container (adjust as needed)
            color: appGray.withValues(alpha: 0.5), // Placeholder color
          ),
        ),
        12.width,
        Expanded(
          child: Shimmer.fromColors(
            baseColor: appGray.withValues(alpha: 0.5),
            highlightColor: appGrayLight,
            child: Container(
              height: 1, // Divider height
              color: appGray.withValues(alpha: 0.5),
            ),
          ),
        ),
      ],
    );
  }
}
