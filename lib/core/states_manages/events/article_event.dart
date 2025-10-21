part of '../blocs/article_bloc.dart';

@immutable
abstract class ArticleEvent {}

class ArticleLoadEvent extends ArticleEvent {}
class SearchArticleEvent extends ArticleEvent {
  String? search;
  String? categoryId;

  SearchArticleEvent({this.search, this.categoryId});
}

