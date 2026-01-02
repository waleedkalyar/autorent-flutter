import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CarTileShimmer extends StatelessWidget {
  const CarTileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        elevation: 0.3,
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Column(
            children: [
              const Stack(
                children: [
                  ShimmerBox(height: 200, width: double.infinity),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: ShimmerBox(height: 32, width: 32, shape: BoxShape.circle),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 12,
                    child: ShimmerBox(height: 32, width: 32, shape: BoxShape.circle),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ShimmerBox(height: 16, width: 190),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(3, (index) => Row(
                  children: [
                    if (index > 0)
                      Container(
                        height: 50,
                        width: 1,
                        color: Colors.grey.shade300,
                      ),
                    const SizedBox(width: 10),
                    const Column(
                      children: [
                        ShimmerBox(height: 16, width: 60),
                        SizedBox(height: 5),
                        ShimmerBox(height: 20, width: 80),
                      ],
                    ),
                  ],
                )),
              ),
              const SizedBox(height: 10),
              const ShimmerBox(height: 1, width: double.infinity),
              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ShimmerBox(height: 34, width: 100),
                    ShimmerBox(height: 34, width: 90),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double height;
  final double width;
  final BoxShape shape;

  const ShimmerBox({
    super.key,
    required this.height,
    required this.width,
    this.shape = BoxShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: shape,
          borderRadius: shape == BoxShape.rectangle ? BorderRadius.circular(4) : null,
        ),
      ),
    );
  }
}

class LoadingCarGridView extends StatelessWidget {
  const LoadingCarGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (ctx, index) {
        return const CarTileShimmer();
      },
      itemCount: 12, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
    ),
    );
  }
}
