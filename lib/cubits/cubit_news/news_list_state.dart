part of 'news_list_cubit.dart';

sealed class NewsListState {}

class NewsListLoding extends NewsListState {}

class NewsListLoaded extends NewsListState {
  final List<NewsModel> news;

  NewsListLoaded(this.news);
}

class NewsListError extends NewsListState {
  final String message;

  NewsListError(this.message);
}
