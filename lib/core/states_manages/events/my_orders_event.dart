part of '../blocs/my_orders_bloc.dart';

abstract class MyOrdersEvent {}

class LoadMyOrdersEvent extends MyOrdersEvent {
  String? startDate;
  String? endDate;

  LoadMyOrdersEvent({this.startDate, this.endDate});
} 