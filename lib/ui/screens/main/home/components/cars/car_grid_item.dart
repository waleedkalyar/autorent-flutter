import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:autorent/ui/utils/country_extensions.dart';

class CarGridItem extends StatelessWidget {
  final CarResponse car;
  final int index;
  final Function(CarResponse car) onClick;

  const CarGridItem(
      {super.key,
      required this.index,
      required this.onClick,
      required this.car});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onTap: () => onClick(car),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: appSlate,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0.1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                "$baseUrlWithProtocol${car.media?.path}",
                height: 140,
                width: 160,
                fit: BoxFit.cover,
                // ),
              ),
            ),
          ),
          Text(
            "${car.title}",
            style:
                Theme.of(context).textTheme.labelMedium?.copyWith(fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          3.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // const Icon(
              //   Icons.star,
              //   size: 17,
              //   color: appBlack,
              // ),
              car.getNoDiscountPriceFromMode(PriceMode.DAILY)?.isNotEmpty ==
                      true
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          car.getNoDiscountPriceFromMode(
                                          PriceMode.DAILY)
                                      ?.isNotEmpty ==
                                  true
                              ? "${car.getNoDiscountPriceFromMode(PriceMode.DAILY)?.toCurrencyWithPosition()}"
                              : "",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: appGray,   decoration: TextDecoration.lineThrough,),
                        ),
                      ],
                    )
                  : 0.height,
              car.getNoDiscountPriceFromMode(PriceMode.DAILY)?.isNotEmpty ==
                      true
                  ? 8.width
                  : 0.width,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(4),
                    color: appSlate),
                child:
                    Text("New", style: Theme.of(context).textTheme.bodySmall),
              )
            ],
          ),
          3.height,
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                    color: appBlue, borderRadius: BorderRadius.circular(4)),
                child: Text(
                  "${car.getPriceFromMode(PriceMode.DAILY)?.toCurrencyWithPosition()}",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: appWhite),
                ),
              ),
              Text(
                " /Daily",
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
