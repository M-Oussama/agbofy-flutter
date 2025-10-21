part of '../blocs/login_bloc.dart';

@immutable
abstract class LoginEvent {}

class AuthEvent extends LoginEvent {
  dynamic payload;

  AuthEvent(this.payload);
}