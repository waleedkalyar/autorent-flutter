import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/no_data_view.dart';
import 'package:autorent/ui/screens/main/notifications/components/item_date.dart';
import 'package:autorent/ui/screens/main/notifications/components/item_notification.dart';
import 'package:autorent/ui/screens/main/notifications/vm/notifications_view_model.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'notifications_list_shimmer_view.dart';

class NotificationsListView extends StatelessWidget {
  const NotificationsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotificationsViewModel>(builder: (_, viewModel, __) {
      return FutureBuilder(
          future: viewModel.fetchInAppNotifications(),
          builder: (ctx, snapshots) {
            if (snapshots.connectionState == ConnectionState.waiting) {
              // return const Center(
              //   child: LoadingView(),
              // );
              return const NotificationsListShimmerView();
            } else {
              if (snapshots.hasData && snapshots.data?.isNotEmpty == true) {
                List<Widget> displayData = flattenGroupData(
                    viewModel.groupByDate(snapshots.data ?? []));
                return ListView.builder(
                  itemBuilder: (ctx, index) => displayData[index],
                  itemCount: displayData.length,
                );
              } else {
                return Center(
                  child: NoDataView(
                      imagePath: Assets.imagesNoNotification,
                      message:
                          "${AppLocalizations.of(context)?.noNotificationsYet}"),
                );
              }
            }
          });
    });
  }

  List<Widget> flattenGroupData(
      Map<String, List<NotificationModel>> groupData) {
    List<Widget> flattedData = [];
    groupData.forEach((date, notifications) {
      flattedData.add(ItemDate(date: date));
      for (var notification in notifications) {
        flattedData.add(ItemNotification(notification: notification));
      }
    });
    return flattedData;
  }
}
