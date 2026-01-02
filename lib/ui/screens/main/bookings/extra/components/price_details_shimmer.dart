import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class PriceDetailsShimmer extends StatelessWidget {
  const PriceDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    Color shimmerBaseColor = Colors.grey.shade300;
    Color shimmerHighlightColor = Colors.grey.shade100;

    Widget shimmerBox({double width = 80, double height = 16}) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: shimmerBaseColor,
          borderRadius: BorderRadius.circular(4),
        ),
      );
    }

    return Shimmer.fromColors(
      baseColor: shimmerBaseColor,
      highlightColor: shimmerHighlightColor,
      child: Column(
        children: [
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(width: 140, height: 18),
              shimmerBox(width: 80, height: 18),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(width: 150, height: 18),
              shimmerBox(width: 40, height: 18),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(width: 130, height: 18),
              shimmerBox(width: 100, height: 18),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(width: 130, height: 18),
              shimmerBox(width: 100, height: 18),
            ],
          ),
          const SizedBox(height: 5),
          Divider(
            thickness: 0.7,
            color: shimmerBaseColor.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              shimmerBox(width: 100, height: 16),
              shimmerBox(width: 120, height: 20),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
