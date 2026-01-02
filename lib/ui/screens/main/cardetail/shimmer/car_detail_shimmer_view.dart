import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/cardetail/shimmer/components/car_price_tabs_shimmer.dart';
import 'package:autorent/ui/screens/main/cardetail/shimmer/components/car_properties_shimmer.dart';
import 'package:autorent/ui/screens/main/cardetail/shimmer/components/detail_image_slider_shimmer.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CarDetailShimmerView extends StatelessWidget {
  const CarDetailShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    const DetailImagesSliderShimmer(),
                    16.height,
                    // const Divider(
                    //   thickness: 0.9,
                    //   color: appGrayLight,
                    // ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      margin: const EdgeInsets.only(left: 6.0, right: 150),
                      child: Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                          height: 20,
                          // You can adjust the height based on your requirements
                          color: Colors.white,
                        ),
                      ),
                    ),

                    8.height,

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const CarPriceTabViewShimmer(),
                        12.height,
                        const CarPropertiesShimmer(),
                        12.height,
                        SizedBox(
                          width: 80,
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              height: 15,
                              // You can adjust the height based on your requirements
                              color: Colors.white,
                            ),
                          ),
                        ),
                        6.height,
                        SizedBox(
                          width: 60,
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey.shade200,
                            highlightColor: Colors.grey.shade50,
                            child: Container(
                              height: 10,
                              // You can adjust the height based on your requirements
                              color: Colors.white,
                            ),
                          ),
                        ),
                        12.height,
                        SizedBox(
                          width: 80,
                          child: Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              height: 15,
                              // You can adjust the height based on your requirements
                              color: Colors.white,
                            ),
                          ),
                        ),
                        6.height,
                        Row(
                          children: [
                            SizedBox(
                              width: 80,
                              child: Shimmer.fromColors(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                child: Container(
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: appWhite,
                                    borderRadius: BorderRadius.circular(12)
                                  ),
                                  // You can adjust the height based on your requirements
                                ),
                              ),
                            ),
                            8.width,
                            SizedBox(
                              width: 80,
                              child: Shimmer.fromColors(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                child: Container(
                                  height: 28,
                                  decoration: BoxDecoration(
                                      color: appWhite,
                                      borderRadius: BorderRadius.circular(12)
                                  ),
                                  // You can adjust the height based on your requirements
                                ),
                              ),
                            ),
                            8.width,
                            SizedBox(
                              width: 80,
                              child: Shimmer.fromColors(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                child: Container(
                                  height: 28,
                                  decoration: BoxDecoration(
                                      color: appWhite,
                                      borderRadius: BorderRadius.circular(12)
                                  ),
                                  // You can adjust the height based on your requirements
                                ),
                              ),
                            ),
                          ],
                        ),
                      ]),
                    ),
                  ]),
            ),
          ),
          Material(
            elevation: 2,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8)),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: appWhite,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8)),
                boxShadow: [
                  BoxShadow(
                    color: appGray.withValues(alpha: 0.1),
                    spreadRadius: 1.3,
                    blurRadius: 6,
                    offset: const Offset(0, -3), // changes position of shadow
                  ),
                ],
              ),
              child: Column(
                children: [
                  8.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Shimmer effect on the original discount price
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: 120,  // Adjust width as needed
                              height: 16,  // Adjust height as needed
                              color: Colors.grey.shade300,
                            ),
                          ),
                          5.height,
                          // Shimmer effect on the original price
                          Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              width: 140,  // Adjust width as needed
                              height: 20,  // Adjust height as needed
                              color: Colors.grey.shade300,
                            ),
                          ),
                        ],
                      ),
                      16.width,
                      Expanded(
                        child: Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(
                            height: 38, // Adjust height for button size
                            decoration: BoxDecoration(
                              color: appRed,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  32.height,
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
