import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_network_image.dart';
import 'package:autorent/ui/screens/intro/legal/legal_info_screen.dart';
import 'package:autorent/ui/screens/main/cardetail/car_detail_screen.dart'
    show CarDetailScreen;
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';

class OfferSliderItem extends StatelessWidget {
  final SpecialOfferResponse offer;
  final double? height;

  const OfferSliderItem({super.key, required this.offer, this.height});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()  {
        debugPrint('slug is -> ${offer.carSlug} || flag -> ${offer.flag}');
        if (offer.carSlug != null && offer.flag == "0"){
          Navigator.of(context).pushNamed(CarDetailScreen.route, arguments: {
            "index": 0,
            "car": Car(slug: offer.carSlug).toJson(),
            "priceMode": PriceMode.DAILY.value
          });
        } else if(offer.carSlug!= null && offer.flag == "1"){
          Navigator.of(context).pushNamed(
              LegalInfoScreen.route,
              arguments: {
                "slug": "Special-Offers",
                "url": offer.carSlug
              });
        }
      },
      customBorder:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Card(
        color: appSlate,
        elevation: 0.1,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Hero(
          tag: "offer_${offer.id}",
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AppNetworkImage.network(
              "$baseUrlWithProtocol/${offer.media?.path}",
              fit: BoxFit.cover,
              height: height ?? 100.0,
            ),
          ),
        ),
      ),
    );
  }
}
