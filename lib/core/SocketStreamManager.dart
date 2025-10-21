import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../main.dart';
import '../constants.dart';
import 'NavigationService.dart';
import 'PushNotificationsManager.dart';
import 'locator.dart';

class SocketStreamManager {
  SocketStreamManager._() {
    connectToSocketServer();
  }

  static final SocketStreamManager _instance = SocketStreamManager._();

  factory SocketStreamManager() => _instance;

  Future<void> connectToSocketServer() async {
    var context = locator<NavigationService>().navigatorKey.currentContext!;

    socket = await WebSocket.connect(
        'wss://${BASE_HOST}/start-websocket/CLIENT/${locator<NavigationService>().appRepository.shop?.id}/${locator<NavigationService>().appRepository.useId}');
    if (kDebugMode) {
      print("===SocketStreamManager===  ${socket.extensions}");
    }
    socket.listen((event) async {
      if (kDebugMode) {
        print("===SocketStreamManager=== SOKECT ");
        print(event);
      }

      try {
        dynamic data = json.decode(event);

        if (data["title"] != null && data["message"] != null) {
          // local push notification
          PushNotificationsManager.showNotification(
              title: data["title"], body: data["message"], imageUrl: data["image"]);
        }
        if (data["event"] != null) {
          if (kDebugMode) {
            print('SocketStreamManager event');
          }
        }
      } catch (ex) {
        print('SocketStreamManager exception $ex');
      }
    });
  }
}
