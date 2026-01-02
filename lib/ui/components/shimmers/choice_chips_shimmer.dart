import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ChoiceChipsShimmer extends StatelessWidget {
  const ChoiceChipsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (ctx, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.grey.shade400, width: 1),
                ),
                child: const SizedBox(
                  height: 20,
                  width: 60,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
