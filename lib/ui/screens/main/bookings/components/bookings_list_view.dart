import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/view/autorent_app_view.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/booking_detail/booking_detail_screen.dart';
import 'package:autorent/ui/screens/main/bookings/components/bookings_list_shimmer.dart';
import 'package:autorent/ui/screens/main/bookings/components/item_booking.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BookingsListView extends StatefulWidget {
  const BookingsListView({super.key});

  @override
  State<BookingsListView> createState() => _BookingsListViewState();
}

class _BookingsListViewState extends State<BookingsListView> with RouteAware {
  late MyBookingsViewModel viewModel;

  bool isInitialLoad = true; // <-- Flag to indicate first-time loading

  @override
  void initState() {
    super.initState();
    viewModel = context.read<MyBookingsViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchInitialOrders();
    });
  }

  void _fetchInitialOrders() async {
    try {
      await viewModel.fetchOrdersList();
    } finally {
      if (mounted) {
        setState(() {
          isInitialLoad = false; // <-- Mark initial load as complete
        });
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
    });
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    // Refresh silently (no shimmer)
    viewModel.fetchOrdersList();
  }

  @override
  void didPush() {
    // Already handled in initState
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MyBookingsViewModel>(
      builder: (_, viewModel, __) {
        final orders = viewModel.orders;

        // Show shimmer only on first load and if data is not yet available
        if (isInitialLoad && (orders == null || orders.isEmpty)) {
          return const BookingsListShimmer();
        } else if (orders == null || orders.isEmpty) {
          return  Center(
            child: NoDataView(
              imagePath: Assets.imagesNoOrder,
              message: "${AppLocalizations.of(context)?.noOrdersFound}",
            ),
          );
        }

        return RefreshIndicator(
          color: appWhite,
          backgroundColor: appBlue,
          onRefresh: () async {
            await viewModel.fetchOrdersList(); // No shimmer shown here
          },
          child: ListView.builder(
            itemCount: orders.length,
            physics: const AlwaysScrollableScrollPhysics(),
            itemBuilder: (ctx, index) {
              return ItemBooking(
                order: orders[index],
                index: index,
                onBookingClick: () {
                  viewModel.orderDetailModel = null;
                  Navigator.of(context).pushNamed(
                    BookingDetailScreen.route,
                    arguments: {
                      "index": index,
                      "orderId": orders[index].orderId ?? 0,
                      "locations": orders[index].officeLocations?.toJson()
                    },
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

