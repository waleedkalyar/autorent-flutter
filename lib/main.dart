import 'dart:io';

import 'package:autorent/app/autorent_app.dart';
import 'package:data/lib.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:open_file/open_file.dart';

// import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {

  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  //FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  FlutterNativeSplash.remove();
  //await dotenv.load(fileName: kReleaseMode ? "config/.env.release" : "config/.env.dev");
  await dotenv.load(fileName: "config/.env.release");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await initializeNotifications();
  await initFCM();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  //Stripe.publishableKey = dotenv.env['publishableKey']??'';
  //Stripe.merchantIdentifier = 'Autorent';
  //Stripe.urlScheme = 'flutterstripe';
  //await Stripe.instance.applySettings();
  Provider.debugCheckInvalidValueType = null;
  await PreferenceManager.getInstance().initSharedPreferences();
  FlutterNativeSplash.remove();


  runApp(const AutorentApp());
}

initFCM() async {
  final notificationSettings =
      await FirebaseMessaging.instance.requestPermission();

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  if (Platform.isIOS) {
    String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
    //await Future.delayed(const Duration(seconds: 1));
    //debugPrint('apnsToken: $apnsToken');
  }
  final fcmToken = await FirebaseMessaging.instance.getToken();

  //debugPrint('fcmToken: $fcmToken');


  FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
    debugPrint("New FCM Token: $fcmToken");
  }, onError: (error) {
   // debugPrint("Error refreshing FCM Token: $error");
  });

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //debugPrint('Got a message whilst in the foreground!');
    // debugPrint('Message data: ${message.data}');
    //debugPrint("Handling a forground message: ${message.messageId}");
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    if (notification != null  && android != null) {
      flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel', // Must match the created channel
            'High Importance Notifications',
            icon: '@drawable/autorent_notification_logo',
          ),
        ),
      );
      // debugPrint('Message also contained a notification: ${message.notification}');
    }


  });
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  // await Firebase.initializeApp();

}

Future<void> initializeNotifications() async {
  const AndroidInitializationSettings androidInit =
      AndroidInitializationSettings('@drawable/autorent_notification_logo');

  const DarwinInitializationSettings iOSInit = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  const InitializationSettings initSettings =
      InitializationSettings(android: androidInit, iOS: iOSInit);
  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) async {
      debugPrint("payload is -> ${response.payload}");
      if (response.payload != null) {
        if (Platform.isAndroid && response.payload!.startsWith('content://')) {
          const MethodChannel('plugin_ccavenue')
              .invokeMethod('openContentUri', {'uri': response.payload});
        } else {
          OpenFile.open(response.payload); // Open file on tap
        }
      }
    },
  );
}
