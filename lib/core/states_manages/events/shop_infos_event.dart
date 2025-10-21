part of '../blocs/shop_infos_bloc.dart';

@immutable
abstract class ShopInfosEvent {}

class LoadShopInfosEvent extends ShopInfosEvent {
  LoadShopInfosEvent();
}
