import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CarDetailsShimmer extends StatelessWidget {
  const CarDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Left Column
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  shimmerRow(),
                  const SizedBox(height: 12),
                  shimmerRow(),
                  const SizedBox(height: 12),
                  shimmerRow(),
                ],
              ),
              const SizedBox(width: 12),
              // Right Column
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  shimmerRow(),
                  const SizedBox(height: 12),
                  shimmerRow(),
                  const SizedBox(height: 12),
                  shimmerRow(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget shimmerRow() {
    return Row(
      children: [
        // Placeholder for icon
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        // Placeholder for text
        Container(
          width: 80,
          height: 14,
          color: Colors.white,
        ),
      ],
    );
  }
}
