import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/core/network/base_repository.dart';
import 'package:news_app/features/data/datasources/home_data_source.dart';
import 'package:news_app/features/data/models/news/news_response_model.dart';
import 'package:news_app/features/domain/repositories/home_repository.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl extends BaseRepository implements HomeRepository {
  HomeRepositoryImpl(this._dataSource);
  final HomeDataSource _dataSource;

  @override
  Future<Either<AppFailure, NewsResponseModel>> getCategories({
    required String category,
    required String language,
  }) async {
    return safeCall(() async {
      return await _dataSource.getNewsByCategory(category: category);
    });
  }
}
