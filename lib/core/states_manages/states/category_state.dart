part of '../blocs/category_bloc.dart';

@immutable
abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoriesLoaded extends CategoryState {
  List<Category>? categories;

  CategoriesLoaded(this.categories);
}

class CategoriesError extends CategoryState {
  String? message;

  CategoriesError(this.message);
}
