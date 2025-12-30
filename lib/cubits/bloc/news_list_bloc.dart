import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_task/data/datasource/news_data.dart';
import 'package:news_task/data/models/news_model.dart';

part 'news_list_event.dart';
part 'news_list_state.dart';

class NewsListBloc extends Bloc<NewsListEvent, NewsListState> {
  NewsListBloc() : super(NewsListLoding()) {
    on<FetchNewsList>((event, emit) async {
      try {
        List<NewsModel> news = await getNews(searchQuery: event.searchQuery);
        emit(NewsListLoaded(news));
      } catch (e) {
        emit(NewsListError('Failed to fetch news'));
      }
    });
  }
}
