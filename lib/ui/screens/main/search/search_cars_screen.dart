import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/screens/main/search/components/search_card_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SearchCarsScreen extends StatelessWidget {
  const SearchCarsScreen({super.key});

  static const String route = "search-cars";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appSlate,
      appBar: AppBar(
        backgroundColor: appSlate,
        leading: Container(
          width: 30,
          height: 30,
          margin: const EdgeInsets.only(left: 16),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: appGrayLight, width: 1)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => Navigator.of(context).pop(),
            child: const Icon(
              Icons.arrow_back,
              size: 24,
              color: appBlack,
            ),
          ),
        ),
        title: Text(
          "Search Cars",
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () {},
              child: SvgPicture.asset(
                Assets.iconsIcNotifications,
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SearchCardView(onSearchClick: (_,__){}, activeModes: const [],)
          ],
        ),
      )),
    );
  }
}
