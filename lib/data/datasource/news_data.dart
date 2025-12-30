import 'package:dio/dio.dart';
import 'package:news_task/data/datasource/constants.dart';
import 'package:news_task/data/models/news_model.dart';

final dio = Dio();

Future<List<NewsModel>> getNews({required String searchQuery}) async {
  final response = await dio.get(
    '$baseUrl$endPoint?q=$searchQuery&from=2025-12-22&sortBy=publishedAt&apiKey=7c07f0c86d484b30a5af1289c531cff1',
  );
  List<NewsModel> news = (response.data['articles'] as List<dynamic>)
      .map((articleJson) => NewsModel.fromJson(articleJson))
      .toList();

  return news;
}
