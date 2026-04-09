import 'package:injectable/injectable.dart';
import 'package:news_app/core/constants/env/env.dart';
import 'package:news_app/core/network/base_datasource.dart';
import 'package:news_app/features/data/models/news/news_response_model.dart';

abstract class HomeDataSource {
  Future<NewsResponseModel> getNewsByCategory({required String category});
}

@Injectable(as: HomeDataSource)
class HomeDataSourceImpl extends BaseDataSource implements HomeDataSource {
  HomeDataSourceImpl(super.dio);
  @override
  Future<NewsResponseModel> getNewsByCategory({
    required String category,
  }) async {
    return await get('top-headlines', (data) {
      return NewsResponseModel.fromJson(data);
    }, queryParameters: {'apikey': Env.apiKey, 'category': category});
  }
}
