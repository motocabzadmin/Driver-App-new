import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
// import 'package:driver/model/intercity_order_model.dart';
// import 'package:driver/models/order_model.dart';
// import 'package:driver/ui/home_screens/order_map_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:googleapis_auth/auth_io.dart';

Future<void> firebaseMessageBackgroundHandle(RemoteMessage message) async {
  log("BackGround Message :: ${message.messageId}");
}

class NotificationService {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  initInfo() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    var request = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (request.authorizationStatus == AuthorizationStatus.authorized ||
        request.authorizationStatus == AuthorizationStatus.provisional) {
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings("@drawable/ic_notification");
      var iosInitializationSettings = const DarwinInitializationSettings();
      final InitializationSettings initializationSettings =
          InitializationSettings(
              android: initializationSettingsAndroid,
              iOS: iosInitializationSettings);
      await flutterLocalNotificationsPlugin.initialize(initializationSettings,
          onDidReceiveNotificationResponse: (payload) {});
      setupInteractedMessage();
    }
  }

  Future<void> setupInteractedMessage() async {
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      FirebaseMessaging.onBackgroundMessage(
          (message) => firebaseMessageBackgroundHandle(message));
    }

    // if (initialMessage != null) {
    //   log('Message also contained a notification: ${initialMessage.notification!.body}');
    // }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log("::::::::::::onMessage:::::::::::::::::");
      if (message.notification != null) {
        log(message.data.toString());
        display(message);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      log("::::::::::::onMessageOpenedApp:::::::::::::::::");
      if (message.notification != null) {
        log(message.data.toString());
        // display(message);
        // if (message.data['type'] == "city_order") {
          // Get.to(const OrderMapScreen(),
          //     arguments: {"orderModel": message.data['orderId']});
        // } else if (message.data['type'] == "city_order_payment_complete") {
          // OrderModel? orderModel =
          //     await FireStoreUtils.getOrder(message.data['orderId']);
          // Get.to(const CompleteOrderScreen(), arguments: {
          //   "orderModel": orderModel,
          // });
        // } else if (message.data['type'] == "intercity_order_payment_complete") {
          // InterCityOrderModel? orderModel =
          //     await FireStoreUtils.getInterCityOrder(message.data['orderId']);
          // Get.to(const CompleteIntercityOrderScreen(), arguments: {
          //   "orderModel": orderModel,
          // });
        // } else if (message.data['type'] == "chat") {
          // UserModel? customer =
          //     await FireStoreUtils.getCustomer(message.data['customerId']);
          // MyDriverUserModel? driver =
          //     await FireStoreUtils.getDriverProfile(message.data['driverId']);

          // Get.to(ChatScreens(
          //   driverId: driver!.id,
          //   customerId: customer!.id,
          //   customerName: customer.fullName,
          //   customerProfileImage: customer.profilePic,
          //   driverName: driver.fullName,
          //   driverProfileImage: driver.profilePic,
          //   orderId: message.data['orderId'],
          //   token: customer.fcmToken,
          // ));
        // }
      }
    });

    await FirebaseMessaging.instance.subscribeToTopic("Moto_driver");
  }

  static getToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    return token!;
  }

  void display(RemoteMessage message) async {
    log('Got a message whilst in the foreground!');
    log('Message data: ${message.notification!.body.toString()}');
    try {
      // final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      // String title = message.data['title'] ?? 'Default Title';
      // String messageContent = message.data['message'] ?? 'No content available';

      AndroidNotificationChannel channel = const AndroidNotificationChannel(
        '0',
        'Moto-driver',
        description: 'Show Moto Notification',
        importance: Importance.max,
      );
      AndroidNotificationDetails notificationDetails = AndroidNotificationDetails(
        channel.id, channel.name,
        channelDescription: 'your channel Description',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker',
        icon: '@drawable/ic_notification', // Your drawable icon here
        color: Color(0x00000000),
        styleInformation: BigTextStyleInformation('')
        // styleInformation: BigTextStyleInformation(
        //   messageContent,
        //   htmlFormatBigText: true, // Optional: Enable HTML formatting
        //   contentTitle: title,
        //   htmlFormatContentTitle: true,
        //   summaryText: 'Summary Text',
        //   htmlFormatSummaryText: true,
        // ),
      );
      const DarwinNotificationDetails darwinNotificationDetails =
          DarwinNotificationDetails(
              presentAlert: true, presentBadge: true, presentSound: true);
      NotificationDetails notificationDetailsBoth = NotificationDetails(
          android: notificationDetails, iOS: darwinNotificationDetails);
      await FlutterLocalNotificationsPlugin().show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        message.notification!.title?.tr,
        message.notification!.body?.tr,
        notificationDetailsBoth,
        payload: jsonEncode(message.data),
      );
    } on Exception catch (e) {
      log(e.toString());
    }
  }

  Dio dio = Dio();
  static const String _fcmUrl =
      "https://fcm.googleapis.com/v1/projects/motocabz-ddac8/messages:send";

  /// Sends a push notification to a user using their FCM token
  /// Send notification using HTTP v1 API
  static Future<void> sendNotification({
    required String token,
    required String title,
    required String body,
  }) async {
    try {
      final serviceAccountJson = await loadServiceAccountJson();

      final client = await clientViaServiceAccount(
        ServiceAccountCredentials.fromJson(jsonDecode(serviceAccountJson)),
        ["https://www.googleapis.com/auth/firebase.messaging"],
      );

      final dio = Dio(BaseOptions(headers: {
        'Authorization': 'Bearer ${client.credentials.accessToken.data}'
      }));

      final notificationPayload = {
        "message": {
          "token": token,
          "notification": {
            "title": title,
            "body": body,
          },
          "data": {"id": "1", "status": "done"}
        }
      };

      final response = await dio.post(
        _fcmUrl,
        data: jsonEncode(notificationPayload),
      );

      if (response.statusCode == 200) {
        debugPrint("Notification sent successfully");
      } else {
        debugPrint("Failed to send notification: ${response.data}");
      }
    } catch (e) {
      debugPrint("Error sending notification: $e");
    }
  }

  static Future<String> loadServiceAccountJson() async {
    final serviceAccountJson =
        await rootBundle.loadString("assets/json/service-account.json");
    return serviceAccountJson;
  }
}
