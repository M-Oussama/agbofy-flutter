part of '../blocs/registration_bloc.dart';

@immutable
abstract class RegistrationEvent {}

class SendRegistrationDataEvent extends RegistrationEvent {
  dynamic payload;

  SendRegistrationDataEvent({required this.payload});
}
