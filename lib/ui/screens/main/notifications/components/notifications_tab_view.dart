import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

import 'notifications_list_view.dart';

class NotificationsTabView extends StatefulWidget {
  const NotificationsTabView({super.key});

  @override
  State<NotificationsTabView> createState() => _NotificationsTabViewState();
}

class _NotificationsTabViewState extends State<NotificationsTabView> with SingleTickerProviderStateMixin {

  late TabController _tabController;

  late PageController _pageController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _pageController = PageController(initialPage: 0, keepPage: true);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 8),
      child: Column(
        children: [
          6.height,
          Container(
            height: 38,
            decoration: BoxDecoration(
                color: appSlate, borderRadius: BorderRadius.circular(8)),
            child: TabBar(
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                dividerHeight: 0,
                controller: _tabController,
                labelStyle: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorColor: appBlack,
                labelColor: appWhite,
                unselectedLabelColor: appBlack,
                splashBorderRadius: BorderRadius.circular(8),
                indicator: BoxDecoration(
                    color: appBlue, borderRadius: BorderRadius.circular(8)),
                onTap: (index) {
                  setState(() {
                    _pageController.animateToPage(index,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.linear);
                  });
                },
                tabs: const [
                  Tab(
                    text: "General",
                  ),
                  Tab(
                    text: "Transaction",
                  ),
                ]),
          ),
          12.height,
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _tabController.index = index;
                });
              },
              clipBehavior: Clip.antiAliasWithSaveLayer,
              children: const [
                NotificationsListView(),
                NotificationsListView(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
