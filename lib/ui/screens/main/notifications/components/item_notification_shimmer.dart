import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:autorent/app/res/colors.dart';

class ItemNotificationShimmer extends StatelessWidget {
  const ItemNotificationShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: appGrayLight, width: 1),
                  ),
                  child: Shimmer.fromColors(
                    baseColor: appGrayLight.withValues(alpha: 0.5), // Shimmer base color
                    highlightColor: appGrayLight, // Shimmer highlight color
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: appGrayLight),
                    ),
                  ),
                ),
                8.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Shimmer.fromColors(
                        baseColor: appGrayLight.withValues(alpha: 0.5),
                        highlightColor: appGrayLight,
                        child: Container(
                          height: 16,
                          width: double.infinity,
                          color: appGrayLight,
                        ),
                      ),
                      4.height,
                      Shimmer.fromColors(
                        baseColor: appGrayLight.withValues(alpha: 0.5),
                        highlightColor: appGrayLight,
                        child: Container(
                          height: 12,
                          width: double.infinity,
                          color: appGrayLight,
                        ),
                      ),
                      4.height,
                      Shimmer.fromColors(
                        baseColor: appGrayLight.withValues(alpha: 0.5),
                        highlightColor: appGrayLight,
                        child: Container(
                          height: 10,
                          width: 100, // Placeholder width for time text
                          color: appGrayLight,
                        ),
                      ),
                    ],
                  ),
                ),
                10.width,
                Row(
                  children: [
                    Shimmer.fromColors(
                      baseColor: appGrayLight.withValues(alpha: 0.5),
                      highlightColor: appGrayLight,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: appGrayLight,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    5.width,
                    Shimmer.fromColors(
                      baseColor: appGrayLight.withValues(alpha: 0.5),
                      highlightColor: appGrayLight,
                      child: Container(
                        width: 18,
                        height: 18,
                        color: appGrayLight,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
