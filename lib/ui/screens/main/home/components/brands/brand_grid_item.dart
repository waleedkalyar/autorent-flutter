import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class BrandGridItem extends StatelessWidget {
  final String name;
  final String logoUrl;
  final Function onBrandClick;
  const BrandGridItem({super.key, required this.name, required this.logoUrl, required this.onBrandClick});

  @override
  Widget build(BuildContext context) {
   // debugPrint("Name -> $name, URL -> $logoUrl");
    return InkWell(
      onTap: () => onBrandClick(),
      borderRadius: BorderRadius.circular(12),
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
            child: AppNetworkImage.network(
              logoUrl,
              height: 55,
              width: 75,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
