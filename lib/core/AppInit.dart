import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '/main.dart';

import '../constants.dart';

class AppInit {
  static Box? _hiveSettingBox;
  static Box? _hiveCategoryBox;
  static Box? _hiveArticleBox;
  static Box? _hiveAddressBox;
  static Box? _hiveDeliveryManBox;
  static Box? _hiveOrderBox;
  static Box? _hiveFavoriteBox;
  static Box? _hiveCartBox;

  static Future init() async {
    // transform domainName to base64 string
    String domainBase64 = "hive_access_shop_agbofy_secure_key_$domainName";

    print(domainBase64);
    // encription key
    List<int> encryptionKey = sha256.convert(utf8.encode(domainBase64)).bytes;

    // cipher
    HiveCipher cipher = HiveAesCipher(encryptionKey);
    await Hive.initFlutter();
    await Hive.openBox(BoxSettings, encryptionCipher: cipher);

    // check if last domain in storage is the same as current domain
    // if not, clear storage
    if (hiveSettingBox.get(storageKey + storageDomainSuffix) == null ||
        hiveSettingBox.get(storageKey + storageDomainSuffix) != domainName) {
      await clearHive();
      hiveSettingBox.put(storageKey + storageDomainSuffix, domainName);
    }
    hiveSettingBox.delete(storageKey + storageCartSuffix);
  }

  static Box get hiveSettingBox {
    _hiveSettingBox ??= Hive.box(BoxSettings);
    return _hiveSettingBox!;
  }

  static Future<void> clearHive() async {
    await hiveSettingBox.clear();
  }
}
