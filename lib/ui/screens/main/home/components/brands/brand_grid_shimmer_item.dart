import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:autorent/app/res/colors.dart';

class BrandGridShimmerItem extends StatelessWidget {
  const BrandGridShimmerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.all(Radius.circular(12)),
              color: appSlate,
            ),
            child: const SizedBox(
              height: 55,
              width: 75,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 13,
            width: 50,
            decoration: const BoxDecoration(
              color: appSlate,
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
          ),
        ],
      ),
    );
  }
}
