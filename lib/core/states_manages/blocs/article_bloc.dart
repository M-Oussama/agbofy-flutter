import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';
import '/core/RestApiResponseCodes.dart';
import '/core/network_client/ApiProvider.dart';
import '/models/DataResponse.dart';

import '../../../models/article.dart';

part '../events/article_event.dart';

part '../states/article_state.dart';

class ArticleBloc extends Bloc<ArticleEvent, ArticleState> {
  ArticleBloc() : super(ArticleInitial()) {
    on<ArticleLoadEvent>(_ArticleLoadEvent);
    on<SearchArticleEvent>(_SearchArticleEvent);
  }

  Future<FutureOr<void>> _ArticleLoadEvent(
      ArticleLoadEvent event, Emitter<ArticleState> emit) async {
    emit(ArticleInitial());
    try {
      /*
      categoryId
filter
       */
      DataResponse response = await ApiProvider().getArticles();

      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        List<Article> _articles = [];
        _articles = (response.data["items"] as List)
            .map((e) => Article.fromJson(e))
            .toList(growable: false);
        emit(ArticleLoaded(_articles));
      } else {
        emit(ArticleError(response.statusMessage ?? "Une erreur est survenue"));
      }
    } catch (ex) {
      if (kDebugMode) {
        print(ex);
      }
      emit(ArticleError("Une erreur est survenue"));
    }
  }

  _SearchArticleEvent(SearchArticleEvent event, Emitter<ArticleState> emit) async {
    emit(ArticleInitial());
    try {
      /*
      categoryId
filter
       */
      DataResponse response = await ApiProvider().getArticles(categoryId: event.categoryId, filter: event.search);

      if (response.statusCode == MOBILE_SUCCESS_OPERATION) {
        List<Article> _articles = [];
        _articles = (response.data["items"] as List)
            .map((e) => Article.fromJson(e))
            .toList(growable: false);
        emit(ArticleLoaded(_articles));
      } else {
        emit(ArticleError(response.statusMessage ?? "Une erreur est survenue"));
      }
    } catch (ex) {
      if (kDebugMode) {
        print(ex);
      }
      emit(ArticleError("Une erreur est survenue"));
    }
  }
}
