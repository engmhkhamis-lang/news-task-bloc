import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_task/data/datasource/news_data.dart';
import 'package:news_task/data/models/news_model.dart';

part 'news_list_state.dart';

class NewsListCubit extends Cubit<NewsListState> {
  NewsListCubit() : super(NewsListLoding());

  Future<void> fetchNews(String searchQuery) async {
    try {
      emit(NewsListLoding());
      List<NewsModel> news = await getNews(searchQuery: searchQuery);
      emit(NewsListLoaded(news));
    } catch (e) {
      emit(NewsListError(e.toString()));
    }
  }
}
