import 'package:news_app/features/data/models/news/news_model.dart';

abstract class NewsDataSource {
  Future<List<NewsModel>> fetchTopHeadlines();
}
