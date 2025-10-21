part of '../blocs/shop_config_bloc.dart';

@immutable
abstract class ShopConfigState {}

class ShopConfigInitial extends ShopConfigState {}


class ShopConfigEmptyState extends ShopConfigState {}

class ShopConfigLoadedState extends ShopConfigState {
  final dynamic data;

  ShopConfigLoadedState(this.data);
}

class ShopConfigErrorState extends ShopConfigState {
  final String message;

  ShopConfigErrorState(this.message);
}