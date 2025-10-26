import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

import '../../models/data_response.dart';
import '../../network/api_provider.dart';
import '../../repositories/app_repository.dart';

part '../events/authentification_event.dart';

part '../state/authentification_state.dart';

class AuthentificationBloc
    extends Bloc<AuthentificationEvent, AuthentificationState> {
  AuthentificationBloc() : super(AuthentificationInitial()) {
    on<SubmitRegisterShopEvent>(_RegisterShopEvent);
    on<SubmitLoginShopEvent>(_LoginShopEvent);
  }

  Future<FutureOr<void>> _RegisterShopEvent(SubmitRegisterShopEvent event,
      Emitter<AuthentificationState> emit) async {
    try {
      emit(AuthLoading());

      Map data = {
        "name": event.name,
        "email": event.email,
        "password": event.password, 
        "phone": event.phone
      };
      DataResponse<dynamic> response = await ApiProvider().register(data);

      if (response.hasOk) {
        AppRepository().persistToken(response.data);
        emit(RegisterSuccess(token: response.data));
      } else {
        emit(
          RegisterFailed(
            message: response.data ??
                response.statusMessage ??
                "Création de compte echouée",
                
            code: response.statusCode ?? 500,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(const RegisterFailed(
          message: "Création de compte echouée", code: 500));
    }
  }

  Future<FutureOr<void>> _LoginShopEvent(
      SubmitLoginShopEvent event, Emitter<AuthentificationState> emit) async {
    try {
      emit(AuthLoading());

      Map data = {
        "login": event.login,
        "password": event.password,
        "rememberMe": event.rememberMe
      };

      DataResponse<dynamic> response = await ApiProvider().login(data);

      if (response.hasOk) {
        // Extract token from response data (Map)
        String? token;
        if (response.data is Map) {
          token = response.data['token'] as String?;
        } else if (response.data is String) {
          token = response.data as String;
        }
        AppRepository().persistToken(token);
        emit(LoginSuccess(data: response.data ?? response.statusMessage ?? ""));
      } else {
        emit(
          LoginFailed(
            message: response.data ??
                response.statusMessage ??
                "Connexion au compte echouée",
            code: response.statusCode ?? 500,
          ),
        );
      }
    } catch (e) {
      debugPrint("Error: $e");
      emit(
          const LoginFailed(message: "Connexion au compte echouée", code: 500));
    }
  }
}
