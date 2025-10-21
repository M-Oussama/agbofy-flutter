part of '../blocs/profile_edition_bloc.dart';

@immutable
abstract class ProfileEditionEvent {}

class ProfileEditionInfos extends ProfileEditionEvent {
  dynamic payload;

  ProfileEditionInfos( this.payload);
}