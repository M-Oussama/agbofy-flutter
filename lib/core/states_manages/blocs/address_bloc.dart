
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../models/Address.dart';
import '../../../models/DataResponse.dart';
import '../../RestApiResponseCodes.dart';
import '../../network_client/ApiProvider.dart';

part '../events/address_event.dart';
part '../states/address_state.dart';

class AddressBloc extends Bloc<AddressEvent, AddressState> {
  AddressBloc() : super(AddressInitial()) {
    on<AddressEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<LoadMyAddresssEvent>(loadMyAddressEvent); 
    on<DeleteMyAddresssEvent>(deleteAddressEvent); 
  }

  
  Future<FutureOr<void>> loadMyAddressEvent(
      LoadMyAddresssEvent event, Emitter<AddressState> emit) async {
    emit(AddressLoading());
    try {
      DataResponse response = await ApiProvider()
          .getMyAddress();
      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
            List<Address> items = (response.data ?? List)
            .map<Address>((e) => Address.fromJson(e))
            .toList();
        emit(AddressLoadingSucces(myAddress: items
        ));
      } else {
        emit(AddressError(
            error:
                response.statusMessage ?? "Oops! Une erreur s'est produite."));
      }
    } catch (e,stacktrace) {
        print(stacktrace);
      emit(AddressError(error: "Oops! Une erreur est survenu."));
    }
  }
  Future<FutureOr<void>> deleteAddressEvent(
     DeleteMyAddresssEvent  event, Emitter<AddressState> emit) async {
    emit(AddressLoading());
    try {
      DataResponse response = await ApiProvider()
          .deleteAddress(id: event.id);
      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        emit(DeleteAddressSuccess(message:
          response.statusMessage ?? "Addresse supprimée avec succès"));
      } else {
        emit(AddressError(
            error:
                response.statusMessage ?? "Oops! Une erreur s'est produite."));
      }
    } catch (e,stacktrace) {
        print(stacktrace);
      emit(AddressError(error: "Oops! Une erreur est survenu."));
    }
  }

}
