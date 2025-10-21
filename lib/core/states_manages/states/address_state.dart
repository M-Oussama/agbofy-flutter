part of '../blocs/address_bloc.dart';

abstract class AddressState {}

class AddressInitial extends AddressState {}

/*
  AddressLoading
  AddressSuccess
  AddressError
 */
class AddressLoadingSucces extends AddressState{
  List <Address>? myAddress;

  AddressLoadingSucces({required this.myAddress});
}

class AddressLoading extends AddressState {}

class AddressSuccess extends AddressState {}

class DeleteAddressSuccess extends AddressState {
  final String? message;

  DeleteAddressSuccess({this.message});
}

class AddressError extends AddressState {
  String? error;

  AddressError({this.error});
}
