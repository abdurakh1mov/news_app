import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/features/data/models/news/news_response_model.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_page_state.dart';

class CategoryState {
  const CategoryState({this.categories = const {}, this.failure});
  final Map<String, CategoryPageState<NewsModel>> categories;
  final AppFailure? failure;

  CategoryState copyWith({
    Map<String, CategoryPageState<NewsModel>>? categories,
    AppFailure? failure,
  }) {
    return CategoryState(categories: categories ?? this.categories);
  }
}
