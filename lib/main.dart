// import 'dart:html' show window;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'application.dart';
import 'core/AppInit.dart';
import 'core/PushNotificationsManager.dart';
import 'core/locator.dart';
import 'core/repositories/AppRepository.dart';
import 'core/services/OnboardingService.dart';
import 'core/services/DeepLinkService.dart';

String domainName = "kabena-origin";
late WebSocket socket;

/// Create a [AndroidNotificationChannel] for heads up notifications
late AndroidNotificationChannel channel;

/// Initialize the [FlutterLocalNotificationsPlugin] package.
late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

Future<void> main() async {
  //
  WidgetsFlutterBinding.ensureInitialized();
  //HttpOverrides.global = MyHttpOverrides();

// if web

 /* if (kIsWeb) {
    print('${window.location.href}');
    final String host = window.location.href;//Uri.base.path;
    // http[s]://[SHOP-DOMAIN-NAME].agboshop.poc-demo.com/...
    // http[s]://agboshop-[SHOP-DOMAIN-NAME].poc-demo.com/...
    // http[s]://[SHOP-DOMAIN-NAME].poc-demo.com/...
    // http[s]://[SHOP-DOMAIN-NAME].agbofy.com/...

    String? extract = extractShopName(host);
    print("extract: $extract");
    if (extract != null) {
      domainName = extract;
    }
  }*/

  await start();
  final userRepository = AppRepository();
  setupLocator(userRepository);
  
  // Initialize DeepLinkService after locator is set up
  await DeepLinkService().init();
  
  runApp(const AgbodyApplication());
}

String? extractShopName(String url) {
  RegExp shopNameRegex = RegExp(
      r'https?://(?:[a-zA-Z-]*\.)?([a-zA-Z-]+)\.(?:poc-demo|agbofy)\.(?:com|pro|shop)');
  Match? match = shopNameRegex.firstMatch(url);
  return match?.group(1);
}


String getSousDomaine() {
  // Récupérer l'URL actuelle
  String url ="";// window.location.href;

  // Extraire le sous-domaine de l'URL
  Uri uri = Uri.parse(url);
  String host = uri.host;
  List<String> domainParts = host.split('.');

  // Vérifier s'il y a suffisamment de parties de domaine
  if (domainParts.length >= 2) {
    // Le sous-domaine est la première partie avant le domaine de premier niveau
    return domainParts[0];
  } else {
    // Retourner une chaîne vide ou une valeur par défaut en cas d'erreur
    return '';
  }
}

Future start() async {
  // Initialize Firebase.
  await AppInit.init();
  await PushNotificationsManager().init();
  
  // Initialize OnboardingService
  await OnboardingService().init();
}
