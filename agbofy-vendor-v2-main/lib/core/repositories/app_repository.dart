import 'dart:async';

import '../models/Profile.dart';
import '../models/Shop.dart';

import '../app_init.dart';
import '../constants.dart';

class AppRepository {
  String? projectVersion;
  String? appName;
  String? projectCode;
  String? _firebaseToken;
  Shop? shop;
  Profile? user;
  String? _token;

  AppRepository._() {}

  String? get token => _token;

  factory AppRepository() => _instance;

  static final AppRepository _instance = AppRepository._();

  String? get firebaseToken => _firebaseToken;

  Future<void> deleteToken() async {
    /// delete from keystore/keychain
    _token = null;
    AppInit.clearHive();
    return;
  }

  Future<void> persistToken(String? token) async {
    /// write to keystore/keychain
    _token = token;
    return await AppInit.hiveSettingBox
        .put("$storageKey$storageTokenSuffix", token);
  }

  Future<void> persistShop(Shop shop) async {
    this.shop = shop;
    return await AppInit.hiveProfileShopBox
        .put("$storageKey$storageShopSuffix", shop);
  }

  Future<void> persistUser(Profile profile) async {
    user = profile;
    return await AppInit.hiveProfileUserBox
        .put("$storageKey$storageUserSuffix", profile);
  }

  Future<String?> getToken() async {
    return await AppInit.hiveSettingBox.get("$storageKey$storageTokenSuffix");
  }

  Future<bool> hasToken() async {
    String? token = AppInit.hiveSettingBox
        .get("$storageKey$storageTokenSuffix", defaultValue: null);
    return token != null && token.isNotEmpty;
  }

  Future<bool> hasShop() async {
    return loadShop() != null;
  }

  Shop? loadShop() {
    shop = AppInit.hiveProfileShopBox
        .get(storageKey + storageShopSuffix, defaultValue: null);
    return shop;
  }

  Future<void> logOut() async {
    shop = null;
    await deleteToken();
  }
}
