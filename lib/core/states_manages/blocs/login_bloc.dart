import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '/core/RestApiResponseCodes.dart';
import '/core/network_client/ApiProvider.dart';
import '/models/DataResponse.dart';

import '../../repositories/AppRepository.dart';

part '../events/login_event.dart';

part '../states/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<AuthEvent>(_AuthEvent);
  }

  Future<FutureOr<void>> _AuthEvent(
      AuthEvent event, Emitter<LoginState> emit) async {
    emit(LoginLoading());
    try {
      DataResponse response = await ApiProvider().login(event.payload);

      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        String token = response.data as String;
        AppRepository().persistToken(token);
        emit(LoginSuccess(token));
      } else {
        emit(LoginFailure(
            response.statusMessage ?? "Oups, vous devez réessayer plus tard"));
      }

    } catch (e) {
      emit(LoginFailure("Oups, vous devez réessayer plus tard"));
    }
  }
}
