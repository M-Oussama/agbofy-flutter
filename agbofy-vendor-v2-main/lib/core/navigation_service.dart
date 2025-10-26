import 'package:agbofy_merchant_app/core/models/Shop.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'router_generator.dart';
import 'repositories/app_repository.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  AppRepository appRepository;

  NavigationService(this.appRepository);

  Future<dynamic> navigateTo(String routeName) {
    return navigatorKey.currentState!.pushNamed(routeName);
  }

  Future<void> loginUser(Shop data) async {
    return await appRepository.persistShop(data);
  }

  Future<void> auth(String token) async {
    return await appRepository.persistToken(token);
  }

  Future<void> logOut() async {
    await appRepository.logOut();
    navigatorKey.currentState!.pushNamedAndRemoveUntil(
        RouterGenerator.loginRoute, (Route<dynamic> route) => false);
  }

  void goBack() {
    navigatorKey.currentState!.pop();
  }
}
