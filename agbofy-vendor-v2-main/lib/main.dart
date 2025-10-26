import 'dart:io';
import 'package:agbofy_merchant_app/agbofy/agbofy.dart';
import 'package:agbofy_merchant_app/core/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'application.dart';
import 'core/GlobalTranslations.dart';
import 'core/app_init.dart';
import 'core/locator.dart';
import 'core/repositories/app_repository.dart';
import 'core/state_manager/simple_bloc_observer.dart';

// Classe pour désactiver la vérification SSL (DÉVELOPPEMENT UNIQUEMENT)
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  print("✓ 1. WidgetsFlutterBinding initialisé");

  // Désactiver la vérification SSL pour le développement
  HttpOverrides.global = MyHttpOverrides();
  print("✓ 2. Vérification SSL désactivée (DÉVELOPPEMENT)");

  // Mode offline: continuer directement vers le login même sans Parse Server
  print("✓ 3. Démarrage de l'application en mode offline");
  
  print("⏳ 4. Initialisation AppInit (Hive)...");
  await AppInit.init();
  print("✓ 4. AppInit initialisé");
  
  print("⏳ 5. Initialisation des traductions...");
  await translate.init();
  print("✓ 5. Traductions initialisées");
  
  print("⏳ 6. Création du repository...");
  final userRepository = AppRepository();
  print("✓ 6. Repository créé");

  print("⏳ 7. Setup du locator...");
  setupLocator(userRepository);
  print("✓ 7. Locator configuré");
  
  print("⏳ 8. Setup du BLoC observer...");
  Bloc.observer = SimpleBlocObserver();
  print("✓ 8. BLoC observer configuré");

  print("⏳ 9. Lancement de l'Application...");
  runApp(const Application());
  print("✓ 9. Application lancée");
}

Future<bool> start() async {
  Agbofy.primaryColor = primaryColor;
  try {
    bool success = await Agbofy.initialiseConnection(/** default domaine ID */"E1q9CytORA").timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        print("Timeout initialiseConnection");
        return false;
      },
    );
    if (success) {
      await AppInit.init();
    }
    return success;
  } catch (e) {
    print("Erreur start(): $e");
    return false;
  }
}
