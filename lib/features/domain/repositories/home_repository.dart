import 'package:dartz/dartz.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/features/data/models/news/news_response_model.dart';

abstract interface class HomeRepository {
  Future<Either<AppFailure, NewsResponseModel>> getCategories({
    required String category,
    required String language,
  });
}
