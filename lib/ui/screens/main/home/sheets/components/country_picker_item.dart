import 'package:cached_network_svg_image/cached_network_svg_image.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CountryPickerItem extends StatelessWidget {
 final CountryModel country;
 final bool codeMode;
  final Function(CountryModel country) onClick;

  const CountryPickerItem(
      {super.key,
      required this.country,
      required this.onClick, required this.codeMode});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        onClick(country);
      },
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: CachedNetworkSVGImage(
         "$baseUrlWithProtocol/${country.media?.path}",
          placeholder: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: 20,
              width: 25,
              color: Colors.grey.shade300,
            ),
          ),
          width: 25,
          height: 20,
          fit: BoxFit.fill,
        ),
      ),
      title: Text(
       codeMode ? "+${country.phoneCode.toString()}"  : country.name.toString(),
        style: Theme.of(context).textTheme.labelLarge,
      ),
    );
  }
}
