import 'package:autorent/generated/assets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.height,
    required this.imageUrl,
    required this.width,
    this.cacheKey,
    this.maxHeightDiskCache,
    this.maxWidthDiskCache,
    this.colorFilter,
    this.shimmerShape = BoxShape.rectangle,
    this.fit,
    this.color,
    this.blendMode,
  });

  final String imageUrl;
  final double height;
  final double width;
  final String? cacheKey;
  final int? maxHeightDiskCache;
  final int? maxWidthDiskCache;
  final ColorFilter? colorFilter;
  final Color? color;
  final BlendMode? blendMode;
  final BoxFit? fit;
  final BoxShape shimmerShape;

  static network(String url,
      {double? width,
      double? height,
      BoxFit? fit,
      ColorFilter? colorFilter,
      color,
      blendMode,
      BoxShape? shimmerShape}) {
    return AppNetworkImage(
        height: height?.toDouble() ?? 100.0,
        imageUrl: url,
        cacheKey: url,
        fit: fit,
        colorFilter: colorFilter,
        color: color,
        blendMode: blendMode,
        shimmerShape: shimmerShape ?? BoxShape.rectangle,
        width: width?.toDouble() ?? double.infinity);
  }

  @override
  Widget build(BuildContext context) {

    return CachedNetworkImage(
      imageUrl: imageUrl,
      cacheKey: cacheKey,
      matchTextDirection: false,
      color: color,
      colorBlendMode: blendMode,
      fit: fit ?? BoxFit.contain,
      maxHeightDiskCache: maxHeightDiskCache ?? 800,
      maxWidthDiskCache: maxWidthDiskCache ?? 800,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            shape: shimmerShape,
            color: Colors.grey.shade300
          ),
        ),
      ),
      errorWidget: (context, url, error) {
        //print(error);
        return SizedBox(
          height: height,
          width: width,
          child:  Image.asset(Assets.logoAutorentLogo, color: Colors.grey.shade400),
        );
      },
      height: height,
      width: width,
    );
  }
}
