import 'dart:io';

import 'package:agbofy_merchant_app/core/enums/statusOrder.dart';
import 'package:agbofy_merchant_app/core/repositories/app_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'router_generator.dart';

const String TOKEN = "auth_token_mobile_Abgogfy]e)y_-xe";
// Parse Server local pour développement
const String BASE_URL_DEV = "10.0.2.2:1337"; // Parse Server depuis émulateur Android
const String BASE_URL_PROD = "agbofy-api.poc-demo.com";

const String SCHEME = kReleaseMode || kProfileMode ? "https" : "http"; // http pour Parse Server local
const String BASE_HOST = kReleaseMode || kProfileMode
    ? BASE_URL_PROD
    : BASE_URL_DEV;

const String BASE_URL = '$SCHEME://$BASE_HOST';
const String storageKey = "mobileAgbofyVendorV2Application_";
const String langueSuffix = "langue";

const String storageTokenSuffix = "jwtToken";

const String storageCountrySuffix = "countryCode";
const String storageCountryDataSuffix = "country";
const String storageConfigSuffix = "appConfig";
const String storageAlreadyReadIntro = "AlreadyReadIntro";
const String storageDeviceTokenSuffix = "FcmToken";
const String storageUserSuffix = "UserConnected";
const String storageShopSuffix = "shopConnected";
const String storageProfilCopmletSuffix = "ProfilCompleted";
const String storageIntroReadSuffix = "IntroReaded";

int FROM_GALLERY = 0;
int FROM_CAMERA = 1;

// #FF7C41 0xFFFF7C41
Map<int, Color> color0 = {
  50: const Color.fromRGBO(255, 124, 65, .1),
  100: const Color.fromRGBO(255, 124, 65, .2),
  200: const Color.fromRGBO(255, 124, 65, .3),
  300: const Color.fromRGBO(255, 124, 65, .4),
  400: const Color.fromRGBO(255, 124, 65, .5),
  500: const Color.fromRGBO(255, 124, 65, .6),
  600: const Color.fromRGBO(255, 124, 65, .7),
  700: const Color.fromRGBO(255, 124, 65, .8),
  800: const Color.fromRGBO(255, 124, 65, .9),
  900: const Color.fromRGBO(255, 124, 65, 1),
};

// #FFF7F3 0xFFFFF7F3
Map<int, Color> color1 = {
  50: const Color.fromRGBO(255, 247, 243, .1),
  100: const Color.fromRGBO(255, 247, 243, .2),
  200: const Color.fromRGBO(255, 247, 243, .3),
  300: const Color.fromRGBO(255, 247, 243, .4),
  400: const Color.fromRGBO(255, 247, 243, .5),
  500: const Color.fromRGBO(255, 247, 243, .6),
  600: const Color.fromRGBO(255, 247, 243, .7),
  700: const Color.fromRGBO(255, 247, 243, .8),
  800: const Color.fromRGBO(255, 247, 243, .9),
  900: const Color.fromRGBO(255, 247, 243, 1),
};

// 0xFF079A4B #079A4B
Map<int, Color> color2 = {
  50: const Color.fromRGBO(7, 154, 75, .1),
  100: const Color.fromRGBO(7, 154, 75, .2),
  200: const Color.fromRGBO(7, 154, 75, .3),
  300: const Color.fromRGBO(7, 154, 75, .4),
  400: const Color.fromRGBO(7, 154, 75, .5),
  500: const Color.fromRGBO(7, 154, 75, .6),
  600: const Color.fromRGBO(7, 154, 75, .7),
  700: const Color.fromRGBO(7, 154, 75, .8),
  800: const Color.fromRGBO(7, 154, 75, .9),
  900: const Color.fromRGBO(7, 154, 75, 1),
};

// 0xFF33363F #33363F
Map<int, Color> swatchColor = {
  50: const Color.fromRGBO(51, 54, 63, .1),
  100: const Color.fromRGBO(51, 54, 63, .2),
  200: const Color.fromRGBO(51, 54, 63, .3),
  300: const Color.fromRGBO(51, 54, 63, .4),
  400: const Color.fromRGBO(51, 54, 63, .5),
  500: const Color.fromRGBO(51, 54, 63, .6),
  600: const Color.fromRGBO(51, 54, 63, .7),
  700: const Color.fromRGBO(51, 54, 63, .8),
  800: const Color.fromRGBO(51, 54, 63, .9),
  900: const Color.fromRGBO(51, 54, 63, 1),
};

MaterialColor primaryColor = MaterialColor(0xFFFF7C41, color0);
MaterialColor secondaryColor = MaterialColor(0xFFFFF7F3, color1);
MaterialColor greenColor = MaterialColor(0xFFF37A57, color2);
MaterialColor primarySwatchColor = MaterialColor(0xFFF53C24, swatchColor);
MaterialColor blackColor = MaterialColor(0xFF33363F, swatchColor);
Color backgroundColor = Color.fromRGBO(255, 237, 229, 1);
const String boxSettings = 'settings';
const String Box_profile_shop = 'profile_shop';
const String Box_profile_user = 'profile_user';

double SIZE = 20;

bool isDesktop(BuildContext context) {
  return MediaQuery.of(context).size.width >= 1200; // Ecran large
}

enum USER_TYPE_CONNECTED { CUSTOMER, SHOP }

final List<Map<String, dynamic>> menuItems = [
  {'icon': 'Chart.svg', 'title': 'Accueil', 'path': RouterGenerator.home},
  {
    'icon': 'Bookmark.svg',
    'title': 'Catalogue',
    'path': RouterGenerator.catalog
  },
  {
    'icon': 'Category2.svg',
    'title': 'Catégories',
    'path': RouterGenerator.category
  },
  {'icon': 'Ticket.svg', 'title': 'Livreurs', 'path': RouterGenerator.delivery},
  {'icon': 'Buy.svg', 'title': 'Commandes', 'path': RouterGenerator.orders},
  // {
  //   'icon': 'notification.svg',
  //   'title': 'Notifications',
  //   'path': RouterGenerator.notification
  // },
  // {'icon': 'Show.svg', 'title': 'Parametres', 'path': RouterGenerator.settings},
];

final List<Map<String, dynamic>> menuItemsCustomer = [
  {
    'icon': 'Chart.svg',
    'title': 'Boutiques',
    'path': RouterGenerator.listeShopCustomer
  },
  {
    'icon': 'Profile.svg',
    'title': 'Mon compte',
    'path': RouterGenerator.profileAccountCustomer
  },
  {
    'icon': 'ShieldDone.svg',
    'title': 'Sécurité',
    'path': RouterGenerator.securityAccountCustomer
  },
];

final List<Map<String, dynamic>> catalogList = [
  {
    'picture': "assets/images/product1.PNG",
    'product': 'Folon',
    'category': 'Homme',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product2.PNG",
    'product': 'Cerelac',
    'category': 'Viande',
    'prix': '2 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product3.PNG",
    'product': 'Siege ',
    'category': 'Chat ',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product4.PNG",
    'product': 'Chaussure',
    'category': 'Viande,chat',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product6.PNG",
    'product': 'TOTO',
    'category': 'Viande',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product3.PNG",
    'product': 'Siege ',
    'category': 'Chat,Homme,viande ',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product6.PNG",
    'product': 'TOTO',
    'category': 'Viande',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product3.PNG",
    'product': 'Siege ',
    'category': 'Chat,Homme,viande ',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
  {
    'picture': "assets/images/product4.PNG",
    'product': 'Chaussure',
    'category': 'Viande,chat',
    'prix': '10 000',
    'created_date': '26 octobre 2023 a 14 51',
  },
];

final List<Map<String, dynamic>> categoryProduct = [
  {'picture': "assets/images/chat.PNG", 'name': 'Chat', 'description': ''},
  {
    'picture': "assets/images/homme.PNG",
    'name': 'Hommes',
    'description': '',
  },
  {
    'picture': "assets/images/legume.PNG",
    'name': 'Legumes ',
    'description': ' '
  },
  {'picture': "assets/images/viande.PNG", 'name': 'Viandes', 'description': ''},
  {'picture': "assets/images/chat.PNG", 'name': 'Chat', 'description': ''},
  {
    'picture': "assets/images/homme.PNG",
    'name': 'Hommes',
    'description': '',
  },
  {
    'picture': "assets/images/legume.PNG",
    'name': 'Legumes ',
    'description': ' '
  },
  {'picture': "assets/images/viande.PNG", 'name': 'Viandes', 'description': ''},
];

final List<Map<String, dynamic>> deliveryPersonnList = [
  {
    'picture': "assets/images/chat.PNG",
    'name': 'Test',
    'prenom': 'traore',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/homme.PNG",
    'name': 'jhones',
    'prenom': 'Moussavou',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/legume.PNG",
    'name': 'Nikes ',
    'prenom': 'koko',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/viande.PNG",
    'name': 'Livreurs',
    'prenom': 'testeur',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/homme.PNG",
    'name': 'jhones',
    'prenom': 'Moussavou',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/legume.PNG",
    'name': 'Nikes ',
    'prenom': 'koko',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/viande.PNG",
    'name': 'Livreurs',
    'prenom': 'testeur',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/homme.PNG",
    'name': 'jhones',
    'prenom': 'Moussavou',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/legume.PNG",
    'name': 'Nikes ',
    'prenom': 'koko',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
  {
    'picture': "assets/images/viande.PNG",
    'name': 'Livreurs',
    'prenom': 'testeur',
    'telephone': 'O575043093',
    'email': 'traore@gmail.com'
  },
];

final List<Map<String, dynamic>> ordersList = [
  {
    'client': "super fan",
    'contact': '6598356786',
    'adresse': 'EMPT ,Rue Adje Bingerville Abidjan',
    'created_date': '5 novembre 2023 22:45',
    'statut': 'remis au client',
    'livreur': 'Jhon Moussavou'
  },
  {
    'client': "super fan",
    'contact': '6598356786',
    'adresse': 'EMPT ,Rue Adje Bingerville Abidjan',
    'created_date': '5 novembre 2023 22:45',
    'statut': 'remis au client',
    'livreur': 'Jhon Moussavou'
  },
  {
    'client': "super fan",
    'contact': '6598356786',
    'adresse': 'EMPT ,Rue Adje Bingerville Abidjan',
    'created_date': '5 novembre 2023 22:45',
    'statut': 'remis au client',
    'livreur': 'Jhon Moussavou'
  },
  {
    'client': "super fan",
    'contact': '6598356786',
    'adresse': 'EMPT ,Rue Adje Bingerville Abidjan',
    'created_date': '5 novembre 2023 22:45',
    'statut': 'remis au client',
    'livreur': 'Jhon Moussavou'
  },
  {
    'client': "super fan",
    'contact': '6598356786',
    'adresse': 'EMPT ,Rue Adje Bingerville Abidjan',
    'created_date': '5 novembre 2023 22:45',
    'statut': 'remis au client',
    'livreur': 'Jhon Moussavou'
  },
  {
    'client': "super fan",
    'contact': '6598356786',
    'adresse': 'EMPT ,Rue Adje Bingerville Abidjan',
    'created_date': '5 novembre 2023 22:45',
    'statut': 'remis au client',
    'livreur': 'Jhon Moussavou'
  },
];

class Item {
  final int id;
   String title;
   String icon;
   String text1;
   String text2;
  STATUS_ORDER? cardStatus;

  Item({
    required this.id,
    required this.title,
    required this.icon,
    required this.text1,
    required this.text2,
    this.cardStatus,
  });
}

List<Item> homeItemList = [
  Item(
    id: 1,
    title: "0",
    icon: 'dollar.svg',
    text1: 'ventes',
    text2: '',
  ),
  Item(
    id: 2,
    title: "0",
    icon: 'truck.svg',
    text1: 'Livraison en cours',
    text2: '',
  ),
  Item(
    id: 3,
    title: "0",
    icon: 'Buy2.svg',
    text1: 'Produits en vente',
    text2: '',
  ),
  Item(
    id: 4,
    title: "0",
    icon: 'category.svg',
    text1: 'Catégories',
    text2: '',
  ),
];

List<Item> OrderItemList = [
  Item(
    id: 1,
    title: "0",
    icon: 'PaperNegative.svg',
    text1: 'Nouvelles Commandes',
    text2: '',
    cardStatus: STATUS_ORDER.CREATED,
  ),
  Item(
    id: 2,
    title: "0",
    icon: 'Buy2.svg',
    text1: 'Livraison en attente',
    text2: '',
    cardStatus: STATUS_ORDER.ONGOING,
  ),
  Item(
    id: 3,
    title: "0",
    icon: 'Buy2.svg',
    text1: 'Commandes Effetuées',
    cardStatus: STATUS_ORDER.DELIVRED,
    text2: '',
  ),
  Item(
    id: 4,
    cardStatus: STATUS_ORDER.CANCEL,
    title: "0",
    icon: 'Buy2.svg',
    text1: 'Commandes Annulées',
    text2: '',
  ),
];

final List<String> titleListOrders = [
  'Toutes les commandes',
  'Nouvelles commandes',
  'Attente de traitements',
];

final List<String> titleListProduct = [
  'Tous les produits',
  'Chat',
  'Homme',
  'Viande',
  'Legumes',
];

const List<String> imagesExtensions = ["png", "jpeg", "gif", "jpg", "tiff"];
const List<String> documentsExtensions = [
  "pdf",
  "doc",
  "xls",
  "xlsx",
  "ppt",
  "pub",
  "docx"
];

extension ExtensionParsing on File {
  bool isImage() {
    return imagesExtensions.any((element) =>
        (path.toLowerCase().contains(element) &&
            path.toLowerCase().lastIndexOf(element) > -1 &&
            path.toLowerCase().lastIndexOf(element) + element.length ==
                path.toLowerCase().length));
  }

  bool isDocument() {
    return documentsExtensions.any((element) =>
        (path.toLowerCase().contains(element) &&
            path.toLowerCase().lastIndexOf(element) > -1 &&
            path.toLowerCase().lastIndexOf(element) + element.length ==
                path.toLowerCase().length));
  }
}

extension CurrencyFormater on String {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
// locale eu or fr_FR
  String formatCurrency({String locale = "eu", int decimalDigits = 0}) {
    if (isEmpty || toLowerCase() == "null") return "";

    String symbol = AppRepository().loadShop()?.currency ?? "F CFA";

    return NumberFormat.currency(
            locale: locale, decimalDigits: decimalDigits, symbol: symbol)
        .format(double.parse(this));
  }

  String formatDateyMMMd() {
    if (isEmpty) return "";
    DateFormat f = DateFormat.yMMMd("FR-fr");
    return f.format(DateTime.parse(this));
  }
}

List<BoxShadow> boxShadowSM = [
  BoxShadow(
    color: Colors.black12,
    spreadRadius: 0,
    blurRadius: 2,
  ),
  BoxShadow(
    color: Colors.black12.withOpacity(.01),
    spreadRadius: 1,
    blurRadius: 5,
  )
];
