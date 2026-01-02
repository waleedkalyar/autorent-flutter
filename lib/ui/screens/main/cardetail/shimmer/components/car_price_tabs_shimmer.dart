import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart'; // Import shimmer package

import 'package:autorent/app/res/colors.dart';

class CarPriceTabViewShimmer extends StatelessWidget {
  const CarPriceTabViewShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: appWhite,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: appGray.withOpacity(0.1),
              spreadRadius: 0.3,
              blurRadius: 1,
              offset: const Offset(0, -2), // changes position of shadow
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child:  Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  4.height,
                  shimmerText(50, 15), // Shimmer for the price mode name
                  2.height,
                  shimmerText(100, 20),
                  2.height,// Shimmer for the car price text
                  shimmerText(100, 20), // Shimmer for the discounted price (if any)
                ],
              ),
            ),
            8.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  4.height,
                  shimmerText(50, 15), // Shimmer for the price mode name
                  2.height,
                  shimmerText(100, 20),
                  2.height,// Shimmer for the car price text
                  shimmerText(100, 20), // Shimmer for the discounted price (if any)
                ],
              ),
            ),
            8.width,
            Expanded(
              child:  Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  4.height,
                  shimmerText(50, 15), // Shimmer for the price mode name
                  2.height,
                  shimmerText(100, 20),
                  2.height,// Shimmer for the car price text
                  shimmerText(100, 20), // Shimmer for the discounted price (if any)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Shimmer effect for a generic text widget
  Widget shimmerText(double width, double height) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        color: Colors.white,
      ),
    );
  }
}
