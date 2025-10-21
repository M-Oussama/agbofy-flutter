import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '/core/RestApiResponseCodes.dart';
import '/core/network_client/ApiProvider.dart';
import '/core/repositories/AppRepository.dart';
import '/models/DataResponse.dart';

part '../events/registration_event.dart';

part '../states/registration_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  RegistrationBloc() : super(RegistrationInitial()) {
    on<SendRegistrationDataEvent>(_SendRegistrationDataEvent);
  }

  Future<FutureOr<void>> _SendRegistrationDataEvent(
      SendRegistrationDataEvent event, Emitter<RegistrationState> emit) async {
    emit(RegistrationLoading());

    try {
      DataResponse response =
          await ApiProvider().sendRegistrationData(event.payload);

      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        String token = response.data as String;
        AppRepository().persistToken(token);
        emit(RegistrationSuccess(token: token));
      } else {
        emit(RegistrationError(
            error: response.statusMessage ?? "Une erreur est survenue"));
      }
    } catch (e) {
      emit(RegistrationError(error: "Une erreur est survenue, veuillez réessayer plus tard"));
    }
  }
}
