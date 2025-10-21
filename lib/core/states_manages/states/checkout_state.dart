part of '../blocs/checkout_bloc.dart';

@immutable
abstract class CheckoutState {}

class CheckoutInitial extends CheckoutState {}


class CheckoutLoading extends CheckoutState {}


class CheckoutLoaded extends CheckoutState {
  final dynamic response;

  CheckoutLoaded(this.response);
}


class CheckoutError extends CheckoutState {
  final dynamic error;

  CheckoutError(this.error);
}


