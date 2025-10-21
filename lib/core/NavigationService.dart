import 'dart:convert';

import '../models/User.dart';
import '/core/RouterGenerator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'repositories/AppRepository.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  AppRepository appRepository;

  NavigationService(this.appRepository);

  Future<dynamic> navigateTo(String routeName) {
    return navigatorKey.currentState!.pushNamed(routeName);
  }

  Future<void> loginUser(User user) async {
    return await appRepository.persistUser(user);
  }

  Future<void> auth(String token) async {
    return await appRepository.persistToken(token);
  }

  Future<void> logOut() async {
    appRepository.logOut();
    navigatorKey.currentState!.pushNamedAndRemoveUntil(
        RouterGenerator.splashRoute, (Route<dynamic> route) => false);
  }

  void goBack() {
    navigatorKey.currentState!.pop();
  }
}
