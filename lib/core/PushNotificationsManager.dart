import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../main.dart';

class PushNotificationsManager {
  PushNotificationsManager._();

  factory PushNotificationsManager() => _instance;

  static final PushNotificationsManager _instance =
      PushNotificationsManager._();

  bool _initialized = false;

  String? token;

  Future<void> init() async {
    if (!_initialized) {
      try {
        _initialized = true;

        if (!kIsWeb) {
          channel = AndroidNotificationChannel(
            'high_importance_channel_agbofy_${domainName}', // id
            'Notification importante pour ${domainName}', // title
            description:
                'Le canal utilisé pour les notifications de l\'application ${domainName}.',
            // description
            importance: Importance.high,
          );

          flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

          // initialise the plugin. app_icon needs to be a added as a drawable
          // resource to the Android head project
          const AndroidInitializationSettings initializationSettingsAndroid =
              AndroidInitializationSettings('ic_action_name');

          DarwinInitializationSettings initializationSettingsDarwin =
              DarwinInitializationSettings(
                  requestSoundPermission: false,
                  requestBadgePermission: false,
                  requestAlertPermission: false);

          InitializationSettings initializationSettings =
              InitializationSettings(
            android: initializationSettingsAndroid,
            iOS: initializationSettingsDarwin,
          );

          await flutterLocalNotificationsPlugin.initialize(
            initializationSettings,
            onDidReceiveNotificationResponse: (NotificationResponse details) {
              if (details.payload == null) return;
            },
          );

          /// Create an Android Notification Channel.
          /// We use this channel in the `AndroidManifest.xml` file to override the
          /// default FCM channel to enable heads up notifications.
          await flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>()
              ?.createNotificationChannel(channel);

          /// Update the iOS foreground notification presentation options to allow
          /// heads up notifications.
        }
        ///
        _requestPermissions();
      } catch (e, s) {
        print(e);
      }
    }
  }

  void onDidReceiveLocalNotification(
      int? id, String? title, String? body, String? payload) async {
    if (kDebugMode) {
      print("onDidReceiveLocalNotification");
    }
    showNotification(
      title: title ?? "Nouvelle notification",
      body: body ?? "Vous avez une nouvelle notification",
      payload: payload,
    );
    // display a dialog with the notification details,
    // tap ok to go to another page
    //showDialog(
    //  context: context,
    //  builder: (BuildContext context) => CupertinoAlertDialog(
    //    title: Text(title),
    //    content: Text(body),
    //    actions: [
    //      CupertinoDialogAction(
    //        isDefaultAction: true,
    //        child: const Text('Ok'),
    //        onPressed: () async {
    //          Navigator.of(context, rootNavigator: true).pop();
    //          await Navigator.push(
    //            context,
    //            MaterialPageRoute(
    //              builder: (context) => Container(),
    //            ),
    //          );
    //        },
    //      )
    //    ],
    //  ),
    //);
  }

  void _requestPermissions() {
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static void showNotification({
    int notificationId = 0,
    required String title,
    required String body,
    String? imageUrl,
    String? payload,
  }) async {
    BigPictureStyleInformation? bigPictureStyleInformation;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      //print("imageUrl $imageUrl");
      final http.Response responseData = await http.get(Uri.parse(imageUrl));
      var uint8list = responseData.bodyBytes;
      var buffer = uint8list.buffer;
      ByteData byteData = ByteData.view(buffer);
      bigPictureStyleInformation = BigPictureStyleInformation(
        ByteArrayAndroidBitmap.fromBase64String(
          base64Encode(
            buffer.asUint8List(
              byteData.offsetInBytes,
              byteData.lengthInBytes,
            ),
          ),
        ),
        largeIcon: ByteArrayAndroidBitmap.fromBase64String(
          base64Encode(
            buffer.asUint8List(
              byteData.offsetInBytes,
              byteData.lengthInBytes,
            ),
          ),
        ),
      );
    }
    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      icon: "ic_stat_name",
      playSound: true,
      styleInformation: bigPictureStyleInformation,
    );

    DarwinNotificationDetails iOSNotificationDetails =
        const DarwinNotificationDetails();

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iOSNotificationDetails,
    );
    await flutterLocalNotificationsPlugin.show(
      notificationId,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }
}
