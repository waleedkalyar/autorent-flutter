import 'dart:async';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/carlist/cars_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/home/components/category/home_category_shimmer.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';

class HomeCategoryView extends StatelessWidget {
  const HomeCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    var viewModel = context.read<HomeViewModel>();
    viewModel.getCarCategories();
    return SizedBox(
      width: double.infinity,
      child: Consumer<HomeViewModel>(
          builder: (_, viewModel,__) {
            if (viewModel.isCategoriesLoading) {
              return const HomeCategoryShimmer();
            }
            final categories = viewModel.carCategories;
           // debugPrint("car categories are -> ${categories.length}");
            if(categories.isEmpty) return 0.height;
            return Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(TextSpan(children: [
                  TextSpan(
                    text: "${AppLocalizations.of(context)?.car}",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 18, fontWeight: FontWeight.w700, color: appBlue),
                  ),
                  TextSpan(
                    text: " ${AppLocalizations.of(context)?.categories}",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 18, fontWeight: FontWeight.w700, color: appRed),
                  ),
                ])),
                5.height,
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length * 1000, // simulate infinite
                    itemBuilder: (context, index) {
                      final item = categories[index % categories.length];
                      return GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          //_autoScrollTimer?.cancel();
                          Navigator.of(context).pushNamed(CarsListScreen.route,
                              arguments: {"categoryId": item.id});
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: appSlate,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${item.title}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: appBlue,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => 10.width,
                  ),
                ),
                12.height,
              ],
            );
          }),
    );
  }
}
