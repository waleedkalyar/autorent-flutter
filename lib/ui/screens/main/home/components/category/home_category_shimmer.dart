import 'package:autorent/app/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeCategoryShimmer extends StatelessWidget {
  const HomeCategoryShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text.rich(TextSpan(children: [
          //   TextSpan(
          //     text: "Car",
          //     style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          //         fontSize: 18, fontWeight: FontWeight.w700, color: appBlue),
          //   ),
          //   TextSpan(
          //     text: " categories",
          //     style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          //         fontSize: 18, fontWeight: FontWeight.w700, color: appRed),
          //   ),
          // ])),
          // const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (ctx, index) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: InkWell(
                    customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    onTap: (){},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                );
              },
              itemCount: 16,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
            ),
          ),
        ],
      ),
    );
  }
}
