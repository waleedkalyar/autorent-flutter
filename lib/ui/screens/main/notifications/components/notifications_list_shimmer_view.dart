import 'package:autorent/ui/screens/main/notifications/components/item_date_shimmer.dart';
import 'package:autorent/ui/screens/main/notifications/components/item_notification_shimmer.dart';
import 'package:flutter/material.dart';

class NotificationsListShimmerView extends StatelessWidget {
  const NotificationsListShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (ctx, index) {
          return const ItemNotificationShimmer();
        },
        separatorBuilder: (cz, index) {
          return const ItemDateShimmer();
        },
        itemCount: 12);
  }
}
