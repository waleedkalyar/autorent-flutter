import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ReviewLauncher {
  static Future<void> openStoreReviewPage() async {
    const String androidAppId = 'com.autorentcab.app'; // Replace with your Android package name
    const String iosAppId = '6451241886'; // Replace with your iOS App Store ID

    final Uri androidUrl = Uri.parse("https://play.google.com/store/apps/details?id=$androidAppId");
    final Uri iosUrl = Uri.parse("https://apps.apple.com/app/id$iosAppId?action=write-review");

    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        if (await canLaunchUrl(androidUrl)) {
          await launchUrl(androidUrl, mode: LaunchMode.externalApplication);
        }
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        if (await canLaunchUrl(iosUrl)) {
          await launchUrl(iosUrl, mode: LaunchMode.externalApplication);
        }
      } else {
        throw UnsupportedError("Unsupported platform");
      }
    } catch (e) {
      debugPrint("Could not launch store URL: $e");
    }
  }
}
