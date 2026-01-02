import 'dart:io';
import 'dart:math';

import 'package:autorent/generated/assets.dart';
import 'package:autorent/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart'
    show getApplicationDocumentsDirectory;

extension FileExtension on String {
  String extensionToIconImage() {
    switch (toLowerCase()) {
      case "pdf":
        return Assets.imagesPdf;
      case "jpg":
        return Assets.imagesJpg;
      case "jpeg":
        return Assets.imagesJpeg;
      case "png":
        return Assets.imagesPng;
      case "webp":
        return Assets.imagesWebp;
      case "docx":
        return Assets.imagesDocx;
      case "doc":
        return Assets.imagesDoc;
      default:
        return Assets.imagesDefaultDoc;
    }
  }

  String formatKey() {
    return split('_') // Split at underscores
        .map((word) => word[0].toUpperCase() + word.substring(1)) // Capitalize each
        .join(' '); // Join with space
  }
  
}

extension StatusExtension on String {
  String statusToIconSVG() {
    switch (toLowerCase()) {
      case "pending":
        return Assets.iconsPendingOrder;
      case "waiting for document":
        return Assets.iconsWaitDocOrder;
      case "waiting for delivery":
        return Assets.iconsPendingDelieveryOrder;
      case "waiting for pickup":
        return Assets.iconsWaitPickupOrder;
      case "completed":
        return Assets.iconsCompletedOrder;
      case "waiting for pickup (customer)":
        return Assets.iconsWaitCollectionOrder;
      case "collected":
        return Assets.iconsWaitCollectionOrder;
      case "extended":
        return Assets.iconsExtended;
      case "delivered":
        return Assets.iconsDelivered;
      default:
        return Assets.iconsPendingOrder;
    }
  }
}

extension ByteConversion on int {
  String toFormatSize({int decimals = 2, String languageCode = 'en'}) {
    const suffixes = {
      'en': ['B', 'KB', 'MB', 'GB', 'TB'],
      'ar': ['بايت', 'كيلو بايت', 'ميغا بايت', 'غيغا بايت', 'تيرا بايت'],
    };

    if (this == 0) return languageCode == 'ar' ? '٠ بايت' : '0 B';

    final i = (log(this) / log(1024)).floor();
    final size = this / pow(1024, i);

    final formatter = NumberFormat('#,##0.${'0' * decimals}', languageCode);
    final formattedSize = formatter.format(size);
    final suffix = suffixes[languageCode]?[i] ?? suffixes['en']![i];

    return '$formattedSize $suffix';
  }
}


Future<void> showDownloadNotification(String filePath) async {
  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'download_channel',
    'File Downloads',
    importance: Importance.high,
    groupKey: "download_files",
    priority: Priority.high,
    showProgress: false,
    onlyAlertOnce: true,
  );

  final details = await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>()
      ?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );

  debugPrint("Permission request result ios: $details");

  const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ));

  await flutterLocalNotificationsPlugin.show(
    DateTime.now().millisecondsSinceEpoch ~/ 1000,
    'Download File Completed',
    'Tap to open the file',
    platformDetails,
    payload: filePath,
  );
}
