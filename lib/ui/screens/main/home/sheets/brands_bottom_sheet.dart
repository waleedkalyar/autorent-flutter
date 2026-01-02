import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/home/sheets/components/tile_car_brand.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class BrandsBottomSheet extends StatelessWidget {
  final List<CarBody> brands;
  final Function(CarBody) onBrandSelected;

  const BrandsBottomSheet(
      {super.key, required this.brands, required this.onBrandSelected});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min, // key to wrapping content
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Container(
              width: 80,
              height: 4,
              decoration: BoxDecoration(
                color: appGrayLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          12.height,
          Align(
            alignment: AlignmentDirectional.center,
            child: Text(
              "Top Brands",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
            ),
          ),
          8.height,
          const Divider(thickness: 0.9, color: appGrayLight),
          12.height,
          Flexible( // Makes list scrollable only if needed
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: brands.length,
              itemBuilder: (ctx, index) {
                var brand = brands[index];
                return TileCarBrand(
                  name: brand.title.toString(),
                  carCount: 0,//brand.carCount ?? 0,
                  logoUrl: brand.slug == "all"
                      ? brand.image.toString()
                      : "$baseUrlWithProtocol/${brand.image}",
                  onBrandClick: () => onBrandSelected(brand),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

}
