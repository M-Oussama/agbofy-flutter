import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/DataResponse.dart';
import '../../../models/clientNotification.dart';
import '../../RestApiResponseCodes.dart';
import '../../network_client/ApiProvider.dart';
import '../events/client_notifications_event.dart';
import '../states/client_notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent,NotificationsState> {
   NotificationsBloc () : super(NotificationsInitial()){
    on<FetchClientNotificationEvent>(_ClientManageNotification);
   }


   Future<FutureOr<void>> _ClientManageNotification(event , Emitter<NotificationsState> emit) async {
    try {
      emit (NotificationsLoading());
      DataResponse<dynamic> response = await ApiProvider()
          .getClientNotifications(query: event.filter ?? ""); 


      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {

      // List<ClientNotifications> items = (response.data['data'] ?? List)
      //       .map<ClientNotifications>((e) => ClientNotifications.fromMap(e))
      //       .toList();

        emit(NotificationsLoaded(data: ClientNotifications.fromMap(response.data))); 
      } else {
        emit(
          NotificationsError(
            message: response.data ??
                response.statusMessage ??
                "Erreur de recuperation",
          ),
        );
      }
    } catch (e,stacktrace) {
      print(stacktrace);
       emit(NotificationsError(message: e.toString()));
    }
   }
    }