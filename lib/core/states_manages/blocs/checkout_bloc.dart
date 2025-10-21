import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '/core/network_client/ApiProvider.dart';
import '/models/DataResponse.dart';

import '../../RestApiResponseCodes.dart';

part '../events/checkout_event.dart';

part '../states/checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc() : super(CheckoutInitial()) {
    on<SendCheckoutData>(_SendCheckoutData);
  }

  Future<FutureOr<void>> _SendCheckoutData(
      SendCheckoutData event, Emitter<CheckoutState> emit) async {
    emit(CheckoutLoading());
    try {
      DataResponse response =
          await ApiProvider().sendCheckoutData(event.payload);

      if (response.statusCode != MOBILE_SUCCESS_OPERATION) {
        emit(
            CheckoutError(response.statusMessage ?? "Une erreur est survenue"));
      } else {
        emit(CheckoutLoaded(response.data));
      }
    } catch (e) {
      emit(CheckoutError(e));
    }
  }
}
