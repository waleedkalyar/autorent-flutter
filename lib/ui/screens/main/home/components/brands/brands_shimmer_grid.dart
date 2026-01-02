import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/home/components/brands/brand_grid_shimmer_item.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BrandsShimmerGrid extends StatelessWidget {
  const BrandsShimmerGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(TextSpan(children: [
          TextSpan(
            text:  "A fleet that meets",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700, color: appBlue),
          ),
          TextSpan(
            text:  " your needs",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700, color: appRed),
          ),
        ])),
        const SizedBox(height: 5),
        SizedBox(
          height: 130, // This controls the height of the shimmer row
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 8,
            itemBuilder: (ctx, index) => const BrandGridShimmerItem(),
            separatorBuilder: (ctx, index){
              return const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),);
            },
          ),
        ),
      ],
    );
  }
}

