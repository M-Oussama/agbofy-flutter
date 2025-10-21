part of '../blocs/category_bloc.dart';

@immutable
abstract class CategoryEvent {}

class LoadCategoriesEvent extends CategoryEvent {}