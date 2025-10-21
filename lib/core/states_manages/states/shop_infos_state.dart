part of '../blocs/shop_infos_bloc.dart';

@immutable
abstract class ShopInfosState {}

class ShopInfosInitial extends ShopInfosState {}

class ShopInfosLoadedState extends ShopInfosState {
  final Shop shop;

  ShopInfosLoadedState(this.shop);
}

class ShopInfosErrorState extends ShopInfosState {
  final String message;

  ShopInfosErrorState(this.message);
}

