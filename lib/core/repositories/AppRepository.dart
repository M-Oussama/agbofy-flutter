import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:flutter/services.dart';
import '/core/locator.dart';
import '/core/states_manages/ThemeBloc.dart';
import '/models/cart.dart';
//import 'dart:html' as html;
import '../../constants.dart';
import '../../models/Category.dart';
import '../../models/Shop.dart';
import '../../models/User.dart';
import '../../models/article.dart';
import '../AppInit.dart';
import '../NavigationService.dart';

class AppRepository {
  String? projectVersion;
  String? appName;
  String? projectCode;
  String? _firebaseToken;
  dynamic user;
  String? useId;
  String? _token;
  String? _deviceAgent;
  String? _loginUser;
  Shop? _shop;
  List<Category>? _categories;
  List<Cart>? _cart;

  String generateUniqueId() {
    /*String localeName = html.window.navigator.language;
    String? operatingSystem = html.window.navigator.platform;
    String operatingSystemVersion = '';
    String? localHostname = html.window.location.hostname;
    String version = html.window.navigator.appVersion;
    String numberOfProcessors =
        '1'; // Les informations sur le nombre de processeurs ne sont pas disponibles en utilisant dart:html
    String executable = '';

    String uniqueId =
        '$localeName$operatingSystem$operatingSystemVersion$localHostname$version$numberOfProcessors$executable';
    return uniqueId;*/
    return "";
  }

  //ConnectivityResult? _connectivityResult;
  AppRepository._() {
    print("AppRepository");
    loadAppInfo();
    // generate unique ID base on deviceID
    useId = kIsWeb
        ? generateUniqueId()
        : (Platform.localeName +
            Platform.operatingSystem +
            Platform.operatingSystemVersion +
            Platform.localHostname +
            Platform.version +
            Platform.numberOfProcessors.toString() +
            Platform.executable);
    // delete all special characters
    useId = useId?.replaceAll(RegExp(r'[^\w\s]+'), '');
    // delete all spaces
    useId = useId?.replaceAll(RegExp(r'\s+\b|\b\s'), '');
    print("useId ");
    print("useId $useId");
  }

  String? get token => _token;

  factory AppRepository() => _instance;

  static final AppRepository _instance = AppRepository._();

  get shopName => _shop?.name?["fr"] ?? "";

  List<Cart> get carts =>
      _cart ??
      (AppInit.hiveSettingBox
              .get(storageKey + storageCartSuffix, defaultValue: []) as List)
          .map((e) {
        return Cart.fromJson(e);
      }).toList();

  int totalCartPrice() {
    double total = carts.fold(
        0,
        (previousValue, element) =>
            previousValue + ((element.article.price ?? 0) * element.quantity));
    return total.toInt();
  }

  Future<void> loadAppInfo() async {
    _firebaseToken = AppInit.hiveSettingBox
        .get(storageKey + storageDeviceTokenSuffix, defaultValue: null);
    //AppInit.prefs!.getString(storageKey + storageDeviceTokenSuffix);
    //loadUser();
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      //projectVersion = await GetVersion.projectVersion;
      //appName = await GetVersion.appName;
      //projectCode = await GetVersion.projectCode;
    } on PlatformException {
      projectVersion = '_UNKNOWN';
      appName = '_UNKNOWN';
      projectCode = '_UNKNOWN';
    }

    // load country
  }

  Future<void> deleteToken() async {
    /// delete from keystore/keychain
    await AppInit.clearHive();
    /*if (loginUser.isEmpty) {
      AppInit.hiveSettingBox.delete("$storageKey$storageSaveLoginSuffix");
    }*/
    return;
  }

  Future<void> persistToken(String? token,
      {bool connectedClient = false}) async {
    /// write to keystore/keychain
    _token = token;
    await AppInit.hiveSettingBox
        .put("$storageKey$storageConnectedClientSuffix", connectedClient);
    return await AppInit.hiveSettingBox
        .put("$storageKey$storageTokenSuffix", token);
  }

  Future<void> persistUser(dynamic user) async {
    this.user = user;
    await AppInit.hiveSettingBox.put("$storageKey$storageUserSuffix", user);
  }

  Future<void> persistShop(Shop shop) async {
    _shop = shop;
    await AppInit.hiveSettingBox
        .put("$storageKey$storageShopSuffix", shop.toJson());
  }

  Future<void> persistCategories(List<Category> categories) async {
    _categories = categories;
    await AppInit.hiveSettingBox.put("$storageKey$storageCategoriesSuffix",
        categories.map((e) => e.toJson()));
  }

  bool hasToken() {
    String? token = AppInit.hiveSettingBox
        .get("$storageKey$storageTokenSuffix", defaultValue: null);
    return token != null && token.isNotEmpty;
  }

  bool hasUser() {
    /// read from keystore/keychain
    user = user ??
        AppInit.hiveSettingBox
            .get("$storageKey$storageUserSuffix", defaultValue: null);
    return user != null;
  }

  dynamic loadUser() {
    /// read from keystore/keychain
    ///
    if (kDebugMode) {
      print("loadUser");
    }
    user = AppInit.hiveSettingBox
        .get(storageKey + storageUserSuffix, defaultValue: null);
    return AppInit.hiveSettingBox
        .get(storageKey + storageUserSuffix, defaultValue: null);
  }

  Future<void> introRead(bool introReaded) async {
    await AppInit.hiveSettingBox
        .put("$storageKey$storageIntroReadSuffix", introReaded);
    return;
  }

  void logOut() {
    user = null;
    deleteToken();
  }

  String? get firebaseToken => _firebaseToken;

  set firebaseToken(String? value) {
    _firebaseToken = value;
    if (value == null) {
      AppInit.hiveSettingBox.delete("$storageKey$storageDeviceTokenSuffix");
    } else {
      AppInit.hiveSettingBox.put("$storageKey$storageDeviceTokenSuffix", value);
    }
  }

  String? get deviceAgent => _deviceAgent;

  String? get loginUser => _loginUser;

  Shop? get shop => _shop;

  List<Category> get categories => _categories ?? [];

  set categories(List<Category> value) {
    _categories = value;
  }

  Future<bool> hasSaveLogin() async {
    String loginUser = AppInit.hiveSettingBox
        .get("$storageKey$storageSaveLoginSuffix", defaultValue: "");
    return loginUser.trim().isNotEmpty;
  }

  Future<void> saveLogin(String login) async {
    _loginUser = login;
    if (kDebugMode) {
      print("_loginUser $_loginUser");
    }
    await AppInit.hiveSettingBox
        .put("$storageKey$storageSaveLoginSuffix", login);
  }

  bool alreadyInCart(Article article) {
    try {
      List<Cart> carts = _cart ??
          (AppInit.hiveSettingBox.get(storageKey + storageCartSuffix,
                  defaultValue: []) as List)
              .map((e) => Cart.fromJson(e))
              .toList();

      _cart ??= carts;

      // add if not exist
      if (carts.isEmpty ||
          !carts.any((element) => element.article.id == article.id)) {
        return false;
      } else {
        return true;
      }
    } catch (e) {
      print(e);
      clearCart();
      return false;
    }
  }

  bool addProductToCart(Cart cart) {
    List<Cart> carts = (AppInit.hiveSettingBox
            .get(storageKey + storageCartSuffix, defaultValue: []) as List)
        .map((e) => Cart.fromJson(e))
        .toList();

    // add if not exist
    if (carts.isEmpty ||
        !carts.any((element) => element.article.id == cart.article.id)) {
      carts.add(cart);
    } else {
      return false;
    }
    _cart = carts;
    AppInit.hiveSettingBox.put(
        storageKey + storageCartSuffix, carts.map((e) => e.toJson()).toList());
    return true;
  }

  // remove product from cart

  void removeProductFromCart(Cart cart) {
    List<Cart> carts = (AppInit.hiveSettingBox
            .get(storageKey + storageCartSuffix, defaultValue: []) as List)
        .map((e) => Cart.fromJson(e))
        .toList();

    // add if not exist
    if (carts.isNotEmpty &&
        carts.any((element) => element.article.id == cart.article.id)) {
      carts.removeWhere((element) => element.article.id == cart.article.id);
    }
    _cart = carts;

    AppInit.hiveSettingBox.put(
        storageKey + storageCartSuffix, carts.map((e) => e.toJson()).toList());
  }

  void clearCart() {
    _cart = [];
    AppInit.hiveSettingBox.put(storageKey + storageCartSuffix, []);
  }

  void decrementCartItemQuantity(Cart cart) {
    List<Cart> carts = (AppInit.hiveSettingBox
            .get(storageKey + storageCartSuffix, defaultValue: []) as List)
        .map((e) => Cart.fromJson(e))
        .toList();

    // decrement if not exist
    if (carts.isNotEmpty &&
        carts.any((element) => element.article.id == cart.article.id)) {
      carts
          .firstWhere((element) => element.article.id == cart.article.id)
          .quantity--;

      if (carts
              .firstWhere((element) => element.article.id == cart.article.id)
              .quantity ==
          0) {
        carts.removeWhere((element) => element.article.id == cart.article.id);
      }
    }
    _cart = carts;

    AppInit.hiveSettingBox.put(
        storageKey + storageCartSuffix, carts.map((e) => e.toJson()).toList());
  }

  void incrementCartItemQuantity(Cart cart) {
    List<Cart> carts = (AppInit.hiveSettingBox
            .get(storageKey + storageCartSuffix, defaultValue: []) as List)
        .map((e) => Cart.fromJson(e))
        .toList();

    // decrement if not exist
    if (carts.isNotEmpty &&
        carts.any((element) => element.article.id == cart.article.id)) {
      carts
          .firstWhere((element) => element.article.id == cart.article.id)
          .quantity++;
    }
    _cart = carts;

    AppInit.hiveSettingBox.put(
        storageKey + storageCartSuffix, carts.map((e) => e.toJson()).toList());
  }

  Future<void> saveAddress(String address, String phone, String ville,
      dynamic lon, dynamic lat) async {
    dynamic data = {
      "address": address,
      "phone": phone,
      "city": ville,
      "lon": lon,
      "lat": lat,
    };
    await AppInit.hiveSettingBox.put("$storageKey$storageAddressSuffix", data);
  }
}
