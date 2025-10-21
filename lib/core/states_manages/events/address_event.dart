part of '../blocs/address_bloc.dart';

@immutable
abstract class AddressEvent {}

class LoadMyAddresssEvent extends AddressEvent {}
class DeleteMyAddresssEvent extends AddressEvent {
  final String? id;

  DeleteMyAddresssEvent({required this.id});
}
