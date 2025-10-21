part of '../blocs/shop_config_bloc.dart';

@immutable
abstract class ShopConfigEvent {}

class LoadShopConfigEvent extends ShopConfigEvent {
  String domainName;

  LoadShopConfigEvent(this.domainName);
}
