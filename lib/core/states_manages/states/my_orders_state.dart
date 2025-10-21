part of '../blocs/my_orders_bloc.dart';

abstract class MyOrdersState {}

class MyOrdersInitial extends MyOrdersState {}

class MyOrdersLoading extends MyOrdersState {}

class MyOrdersSuccess extends MyOrdersState {
  List<dynamic>? orders;

  MyOrdersSuccess({this.orders});
}

class MyOrdersError extends MyOrdersState {
  String? error;

  MyOrdersError({this.error});
}

