import 'dart:core';

import 'package:autorent/ui/utils/common.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class NotificationsViewModel extends ChangeNotifier {
  final NotificationsRepo _notificationsRepo;

  NotificationsViewModel({required NotificationsRepo notificationsRepo})
      : _notificationsRepo = notificationsRepo;

  Future<List<NotificationModel>> fetchInAppNotifications() async {
    var result = await _notificationsRepo.fetchInAppNotifications();
    if (result is NetworkSuccess) {
      List<dynamic> list = ((result as NetworkSuccess).data) as List<dynamic>;
      List<NotificationModel> notifications = [];
      for (var entry in list) {
        notifications.add(NotificationModel.fromJson(entry));
      }
      notifications.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      return Future.value(notifications.reversed.toList());
    } else if (result is NetworkError) {
      return Future.error((result as NetworkError).message);
    } else {
      return Future.error("Something went wrong");
    }
  }

  Map<String, List<NotificationModel>> groupByDate(
      List<NotificationModel> notifications) {
    Map<String, List<NotificationModel>> groupedData = {};

    for (var entry in notifications) {
      String date = entry.createdAt.toDisplayDateNotification();

      if (groupedData.containsKey(date)) {
        groupedData[date]!.add(entry);
      } else {
        groupedData[date] = [entry];
      }
    }


    return groupedData;
  }
}
