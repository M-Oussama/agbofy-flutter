import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '/core/repositories/AppRepository.dart';
import '/models/Shop.dart';

import '../../../models/DataResponse.dart';
import '../../RestApiResponseCodes.dart';
import '../../network_client/ApiProvider.dart';

part '../events/shop_infos_event.dart';

part '../states/shop_infos_state.dart';

class ShopInfosBloc extends Bloc<ShopInfosEvent, ShopInfosState> {
  ShopInfosBloc() : super(ShopInfosInitial()) {
    on<LoadShopInfosEvent>(_LoadShopInfosEvent);
  }

  Future<FutureOr<void>> _LoadShopInfosEvent(
      LoadShopInfosEvent event, Emitter<ShopInfosState> emit) async {
    emit(ShopInfosInitial());

    try {
      DataResponse<dynamic> dataResponse = await ApiProvider().getShopInfos();

      switch (dataResponse.statusCode ?? 500) {
        case MOBILE_SERVER_ERROR:
          emit(ShopInfosErrorState(
              dataResponse.statusMessage ?? "Une erreur s'est produite"));
          break;
        case MOBILE_SUCCESS_OPERATION:
          // App repository : insert token in repository

          Shop shop = Shop.fromJson(dataResponse.data);
          AppRepository().persistShop(shop);
          emit(ShopInfosLoadedState(shop));
          break;
        default:
          emit(ShopInfosErrorState(
              dataResponse.statusMessage ?? "Une erreur s'est produite"));
          break;
      }
    } catch (e) {
      print(e);
      emit(ShopInfosErrorState(e.toString()));
    }
  }
}
