import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '/core/RestApiResponseCodes.dart';
import '/core/network_client/ApiProvider.dart';
import '/models/DataResponse.dart';

part '../events/profile_edition_event.dart';

part '../states/profile_edition_state.dart';

class ProfileEditionBloc
    extends Bloc<ProfileEditionEvent, ProfileEditionState> {
  ProfileEditionBloc() : super(ProfileEditionInitial()) {
    on<ProfileEditionInfos>(_ProfileEditionInfos);
  }

  Future<FutureOr<void>> _ProfileEditionInfos(
      ProfileEditionInfos event, Emitter<ProfileEditionState> emit) async {
    emit(ProfileEditionLoading());

    try {
      DataResponse dataResponse =
          await ApiProvider().updateProfile(event.payload);

      if (dataResponse.statusCode == MOBILE_SUCCESS_OPERATION) {
        emit(ProfileEditionSuccess());
      } else {
        emit(ProfileEditionError(
            error: dataResponse.statusMessage ?? "Une erreur est survenue"));
      }
    } catch (e) {
      emit(ProfileEditionError(error: e.toString()));
    }
  }
}
