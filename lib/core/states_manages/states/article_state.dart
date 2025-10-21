part of '../blocs/article_bloc.dart';

@immutable
abstract class ArticleState {}

class ArticleInitial extends ArticleState {}

class ArticleLoaded extends ArticleState {
  final List<Article> articles;

  ArticleLoaded(this.articles);
}

class ArticleError extends ArticleState {
  final String message;

  ArticleError(this.message);
}
