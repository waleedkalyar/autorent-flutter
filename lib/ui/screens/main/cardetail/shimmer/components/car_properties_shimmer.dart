import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CarPropertiesShimmer extends StatelessWidget {
  const CarPropertiesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 0.2,
      color: appSlateBlue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildShimmerIcon(),
                    6.width,
                    _buildShimmerText(),
                  ],
                ),
                12.height,
                Row(
                  children: [
                    _buildShimmerIcon(),
                    6.width,
                    _buildShimmerText(),
                  ],
                ),
              ],
            ),
            12.width,
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildShimmerIcon(),
                    6.width,
                    _buildShimmerText(),
                  ],
                ),
                12.height,
                Row(
                  children: [
                    _buildShimmerIcon(),
                    6.width,
                    _buildShimmerText(),
                  ],
                ),
              ],
            ),
            12.width,
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildShimmerIcon(),
                    6.width,
                    _buildShimmerText(),
                  ],
                ),
                12.height,
                Row(
                  children: [
                    _buildShimmerIcon(),
                    6.width,
                    _buildShimmerText(),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerIcon() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: 16,
        height: 16,
        color: Colors.grey.shade300,
      ),
    );
  }

  Widget _buildShimmerText() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: 60,
        height: 12,
        color: Colors.grey.shade300,
      ),
    );
  }
}
