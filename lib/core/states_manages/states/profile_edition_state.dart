part of '../blocs/profile_edition_bloc.dart';

@immutable
abstract class ProfileEditionState {}

class ProfileEditionInitial extends ProfileEditionState {}

class ProfileEditionLoading extends ProfileEditionState {}

class ProfileEditionSuccess extends ProfileEditionState {}

class ProfileEditionError extends ProfileEditionState {
  final String error;

  ProfileEditionError({required this.error});
}