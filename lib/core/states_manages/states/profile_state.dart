part of '../blocs/profile_bloc.dart';

@immutable
abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  dynamic profile;

  ProfileSuccess({required this.profile});
}

class ProfileError extends ProfileState {
  String error;

  ProfileError({required this.error});
}
