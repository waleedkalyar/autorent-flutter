import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/bookings/components/bookings_list_view.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class BookingTabsView extends StatefulWidget {
  const BookingTabsView({super.key});

  @override
  State<BookingTabsView> createState() => _BookingTabsViewState();
}

class _BookingTabsViewState extends State<BookingTabsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late PageController _pageController;

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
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
                color: appWhite, borderRadius: BorderRadius.circular(8)),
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
                    text: "Ongoing",
                  ),
                  Tab(
                    text: "Completed",
                  ),
                  Tab(
                    text: "Canceled",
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
                BookingsListView(),
                BookingsListView(),
                BookingsListView(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
