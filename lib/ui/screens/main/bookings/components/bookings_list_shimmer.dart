import 'package:autorent/ui/screens/main/bookings/components/item_booking_shimmer.dart';
import 'package:flutter/material.dart';

class BookingsListShimmer extends StatelessWidget {
  const BookingsListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (ctx, index) {
        return const ItemBookingShimmer();
      },
      itemCount: 12,
    );
  }
}
