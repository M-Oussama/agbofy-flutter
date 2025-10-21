import 'dart:async';

import 'package:bloc/bloc.dart';
import '/core/RestApiResponseCodes.dart';
import '/core/network_client/ApiProvider.dart';
import '/models/DataResponse.dart';

part '../events/my_orders_event.dart';

part '../states/my_orders_state.dart';

class MyOrdersBloc extends Bloc<MyOrdersEvent, MyOrdersState> {
  MyOrdersBloc() : super(MyOrdersInitial()) {
    on<LoadMyOrdersEvent>(_LoadMyOrdersEvent); 
  }

  Future<FutureOr<void>> _LoadMyOrdersEvent(
      LoadMyOrdersEvent event, Emitter<MyOrdersState> emit) async {
    emit(MyOrdersLoading());
    try {
      DataResponse response = await ApiProvider()
          .getMyOrders(startDate: event.startDate, endDate: event.endDate);
      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        emit(MyOrdersSuccess(orders: response.data["items"]));
      } else {
        emit(MyOrdersError(
            error:
                response.statusMessage ?? "Oops! Une erreur s'est produite."));
      }
    } catch (e) {

      emit(MyOrdersError(error: "Oops! Une erreur s'est produite."));
    }
  }
}
