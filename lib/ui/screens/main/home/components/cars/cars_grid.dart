import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/cardetail/car_detail_screen.dart';
import 'package:autorent/ui/screens/main/home/components/cars/car_grid_item.dart';
import 'package:autorent/ui/screens/main/home/vm/top_deals_view_model.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarsGrid extends StatelessWidget {
  const CarsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TopDealsViewModel>(
      builder: (_, viewModel, __) {
        return FutureBuilder(
            future: viewModel.fetchCarsPaginatedList(),
            builder: (ctx, snapshots) {
              if (snapshots.connectionState == ConnectionState.waiting) {
                return const SizedBox(
                  width: double.infinity,
                  height: 500,
                  child: Center(
                    child: LoadingView(),
                  ),
                );
              } else {
                if (snapshots.hasData) {
                  List<CarResponse> cars = snapshots.data as List<CarResponse>;
                  return GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.8,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8),
                    itemBuilder: (ctx, index) {
                      var car = cars[index];
                      return CarGridItem(
                        car: car,
                        index: index,
                        onClick: (url) {
                          Navigator.of(context).pushNamed(CarDetailScreen.route,
                              arguments: {
                                "index": index,
                                "car": car.toJson(),
                                "priceMode": PriceMode.DAILY.value
                              });
                        },
                      );
                    },
                    itemCount: cars.length,
                  );
                } else {
                  return const Center(
                    child: NoDataView(),
                  );
                }
              }
            });
      },
    );
  }
}

const Map<String, String> carsMap = {
  "BMW M4 Series":
      "https://cdn.imgbin.com/9/4/22/imgbin-2018-bmw-m4-2017-bmw-m4-car-2018-bmw-m3-bmw-NjvakFzte9zcjY6dZLzG0QS4u.jpg",
  "Camaro Sports":
      "https://euroring.hu/wp-content/uploads/2023/02/chevorlet-camaro-elmenyvezetes-2-e1702814689356.jpg",
  "Audi Sports":
      "https://banner2.cleanpng.com/20180421/uuq/kisspng-audi-r8-lms-2016-sports-car-luxury-vehicle-cars-audi-5adad9d2cb5ed0.507965881524292050833.jpg",
  "McLaren Supercar":
      "https://png.pngitem.com/pimgs/s/5-52448_green-mclaren-675lt-spider-super-car-mclaren-675.png",
  "Sedan Series":
      "https://w7.pngwing.com/pngs/129/1014/png-transparent-lexus-gs-lexus-rx-car-honda-car-compact-car-sedan-car.png",
  "Ferrari Sports":
      "https://img1.pnghut.com/17/24/8/jQUe23fS1i/car-model-test-drive-supercar-ferrari.jpg",
};
