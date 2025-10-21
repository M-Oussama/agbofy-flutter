part of '../blocs/checkout_bloc.dart';

@immutable
abstract class CheckoutEvent {}

class SendCheckoutData extends CheckoutEvent {
  final dynamic payload; 

  SendCheckoutData(this.payload);
} 
