import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TileCarBrand extends StatelessWidget {
  final String name;
  final String logoUrl;
  final int carCount;
  final Function onBrandClick;
  const TileCarBrand({super.key, required this.name, required this.logoUrl, required this.onBrandClick, required this.carCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          customBorder: const RoundedRectangleBorder(),
          onTap: () => onBrandClick(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: appSlate),
                    child: AppNetworkImage.network(logoUrl, height: 36, width: 36, fit:BoxFit.contain,),
                  ),
                  12.width,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
                      ),
                      Text(
                        "($carCount) Cars Available",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 12),
                      ),
                    ],
                  ),

                ],
              ),
               SvgPicture.asset(Assets.iconsArrowRight, width: 22, height: 22, colorFilter: const ColorFilter.mode(appGray, BlendMode.srcIn),)
            ],
          ),
        ),
        const Divider(thickness: 0.7, color: appGrayLight,)
      ],
    );
  }
}
