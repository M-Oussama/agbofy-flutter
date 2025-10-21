import '/core/NavigationService.dart';
import 'package:get_it/get_it.dart';

import 'repositories/AppRepository.dart';

GetIt locator = GetIt.instance;

void setupLocator(AppRepository appRepository) {
  locator.registerLazySingleton(() => NavigationService(appRepository));
}
