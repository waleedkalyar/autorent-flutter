import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/loading_view.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/carlist/cars_list_screen.dart';
import 'package:autorent/ui/screens/main/home/components/brands/brand_grid_item.dart';
import 'package:autorent/ui/screens/main/home/components/brands/brands_shimmer_grid.dart';
import 'package:autorent/ui/screens/main/home/screens/services/corporate_lease_screen.dart';
import 'package:autorent/ui/screens/main/home/sheets/brands_bottom_sheet.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BrandsGrid extends StatelessWidget {
  const BrandsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    var viewModel = context.read<HomeViewModel>();
    viewModel.getHomeBrandsMake();

    return Consumer<HomeViewModel>(builder: (_, viewModel, __) {
      if (viewModel.isBrandsLoading) {
        return const SizedBox(
          width: double.infinity,
          child: Center(
            child: BrandsShimmerGrid(),
          ),
        );
      } else {
        if (viewModel.brands.isEmpty) {
          return const Center(
            child: NoDataView(),
          );
        } else {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(TextSpan(children: [
                TextSpan(
                  text: "${AppLocalizations.of(context)?.aFleetThatMeet}",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: appBlue),
                ),
                TextSpan(
                  text: " ${AppLocalizations.of(context)?.yourNeeds}",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 18, fontWeight: FontWeight.w700, color: appRed),
                ),
              ])),
              5.height,
              SizedBox(
                height: 120,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (ctx, index) {
                    var brand = viewModel.brands[index];
                    // return Container(
                    //   margin: EdgeInsets.symmetric(horizontal: 2,vertical: 4),
                    //   height: 20, width: 10, color: appBlue,);
                    return BrandGridItem(
                      name: brand.title.toString(),
                      logoUrl: brand.slug == "all"
                          ? brand.image.toString()
                          : "$baseUrlWithProtocol/${brand.image}",
                      onBrandClick: () {
                        if (brand.slug == "all") {
                          context.showMyModelBottomSheetWithHeight(
                              useSafeArea: true,
                              dismissible: true,
                              height: 0.7,
                              bottomSheet: BrandsBottomSheet(
                                  brands: viewModel.bodies.sublist(7),
                                  onBrandSelected: (brand) {
                                    Navigator.pop(context);
                                    Navigator.of(context).pushNamed(
                                        CarsListScreen.route,
                                        arguments: {"bodyId": brand.id});
                                  }));
                        } else {
                          if (brand.count == null || brand.count! == 0) {
                            Navigator.of(context)
                                .pushNamed(CorporateLeaseScreen.route);
                          } else {
                            Navigator.of(context).pushNamed(
                                CarsListScreen.route,
                                arguments: {"bodyId": brand.id});
                          }
                        }
                      },
                    );
                  },
                  separatorBuilder: (ctx, index) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    );
                  },
                  itemCount: viewModel.brands.length,
                ),
              ),
            ],
          );
        }
      }
    });
  }
}
