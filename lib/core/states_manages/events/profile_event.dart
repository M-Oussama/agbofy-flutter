part of '../blocs/profile_bloc.dart';

@immutable
abstract class ProfileEvent {}

class LoadProfileDataEvent extends ProfileEvent {
  LoadProfileDataEvent();
}
