part of '../blocs/registration_bloc.dart';

@immutable
abstract class RegistrationState {}

class RegistrationInitial extends RegistrationState {}

class RegistrationLoading extends RegistrationState {}

class RegistrationSuccess extends RegistrationState {
  String token;

  RegistrationSuccess({required this.token});
}

class RegistrationError extends RegistrationState {
  String error;

  RegistrationError({required this.error});
}

