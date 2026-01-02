import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class DetailImagesSliderShimmer extends StatelessWidget {
  const DetailImagesSliderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy media list of 8 elements for shimmer effect
    List<String> dummyMedia = List.generate(8, (index) => 'media_$index');

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Static container showing thumbnails
        SizedBox(height: 230,
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            height: 230,
            width: double.infinity,
            color: appGrayLight,
          ),
        ),
        ),
        12.height,
        SizedBox(
          height: 30, // Set the height for the thumbnails container
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: dummyMedia.isEmpty
                ? _buildShimmerThumbnailList() // Show shimmer if empty
                : ListView.builder(
              itemCount: dummyMedia.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (ctx, index) {
                return _buildThumbnail(index);
              },
            ),
          ),
        ),
      ],
    );
  }

  // Shimmer effect for the thumbnail images list
  Widget _buildShimmerThumbnailList() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        itemCount: 8, // Set a fixed number of shimmer items
        scrollDirection: Axis.horizontal,
        itemBuilder: (ctx, index) {
          return _buildThumbnail(index,); // Set to true to show shimmer for each item
        },
      ),
    );
  }

  // Build individual thumbnail
  Widget _buildThumbnail(int index) {
    return Container(
      width: 40,
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: appGrayLight,
      ),
      child:_buildShimmerThumbnail() // Shimmer for individual thumbnail

    );
  }

  // Shimmer effect for individual thumbnail
  Widget _buildShimmerThumbnail() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        color: Colors.white,
        width: double.infinity,
        height: 20,
      ),
    );
  }
}
