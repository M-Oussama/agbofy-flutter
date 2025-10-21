import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFFF67952);
const Color secondaryColor = Color(0xFFFF9900);
const Color bgColor = Color(0xFFFBFBFD);

const double defaultPadding = 16.0;
const double defaultBorderRadius = 12.0;

const BoxSettings = "settings";
const DEFAUT_IMAGE_ARTICLE = "assets/logos/logo.png";
const String TOKEN = "#10!auth0token!agbofy#^%561";
const String BASE_URL_DEV =
    "api.agbofy.com"; // "192.168.1.28:8089"; //"http://195.110.34.74:8095";//
// "192.168.1.65:8090";
const String BASE_URL_TEST =
    "api.agbofy.com"; // "192.168.1.28:8089"; //"http://195.110.34.74:8095";//
const String BASE_URL_PROD = "api.agbofy.com";

const String SCHEME = kReleaseMode ? "https" : "https";
const String BASE_HOST = kReleaseMode || kProfileMode
    ? BASE_URL_PROD
    : BASE_URL_DEV; // BASE_URL_DEV;

const String BASE_URL = '${SCHEME}://${BASE_HOST}';
const String storageKey = "agbofyApplication_";
const String storageDomainSuffix = "shopDomain";
const String storageSaveLoginSuffix = "loginSave";
const String storageAddressSuffix = "address";
const String storageConnectedClientSuffix = "connectedClient";
const String storageTokenSuffix = "jwtToken";
const String storageCartSuffix = "cart";
const String storageIntroReadSuffix = "introReaded";
const String storageDeviceTokenSuffix = "FcmToken";
const String storageUserSuffix = "user";
const String storageShopSuffix = "shop";
const String storageCategoriesSuffix = "categories";
const String langueSuffix = "langue";

const dynamic orderStatus = {
  "CREATED": "Créée",
  "ACCEPTED": "Acceptée",
  "PICKUP": "En cours de préparation",
  "DELIVERED": "Livrée",
  "CANCEL": "Annulée",
  "REFUND": "Remboursée",
  "PENDING": "En attente"
};
