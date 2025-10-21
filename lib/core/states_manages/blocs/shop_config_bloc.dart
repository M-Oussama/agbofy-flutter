import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '/core/network_client/ApiProvider.dart';
import '/core/repositories/AppRepository.dart';
import '/models/DataResponse.dart';

import '../../RestApiResponseCodes.dart';

part '../events/shop_config_event.dart';

part '../states/shop_config_state.dart';

class ShopConfigBloc extends Bloc<ShopConfigEvent, ShopConfigState> {
  ShopConfigBloc() : super(ShopConfigInitial()) {
    on<LoadShopConfigEvent>(_LoadShopConfigEvent);
  }

  Future<FutureOr<void>> _LoadShopConfigEvent(
      LoadShopConfigEvent event, Emitter<ShopConfigState> emit) async {
    emit(ShopConfigInitial());
    try {
      DataResponse<dynamic> dataResponse =
          await ApiProvider().getShopConfig(event.domainName);

      switch (dataResponse.statusCode ?? 500) {
        case MOBILE_SERVER_ERROR:
          emit(ShopConfigErrorState(
              dataResponse.statusMessage ?? "Une erreur s'est produite"));
          break;
        case MOBILE_SUCCESS_OPERATION:
          // App repository : insert token in repository
          if (!(AppRepository().hasUser() && AppRepository().hasToken())) {
            AppRepository().persistToken(dataResponse.data);
          }
          emit(ShopConfigLoadedState(dataResponse.data));
          break;
        default:
          emit(ShopConfigErrorState(
              dataResponse.statusMessage ?? "Une erreur s'est produite"));
          break;
      }
    } catch (e) {
      print(e);
      emit(ShopConfigErrorState(e.toString()));
    }
  }
}
