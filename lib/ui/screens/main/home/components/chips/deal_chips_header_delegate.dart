import 'package:autorent/app/res/colors.dart';
import 'package:flutter/cupertino.dart';

class DealChipsHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  DealChipsHeaderDelegate({required this.child});

  @override
  double get minExtent => 60; // Adjust based on DealChips height
  @override
  double get maxExtent => 60;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: appGrayBackground, // Set background to avoid transparency during scroll
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant DealChipsHeaderDelegate oldDelegate) {
    return false;
  }
}
