part of 'news_list_bloc.dart';

sealed class NewsListEvent {}

class FetchNewsList extends NewsListEvent {
  String searchQuery;
  FetchNewsList(this.searchQuery);
}
