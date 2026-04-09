import 'package:news_app/core/errors/app_failures.dart';

class CategoryPageState<T> {
  const CategoryPageState({
    this.items = const [],
    this.page = 1,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.failure,
  });
  final List<T> items;
  final int page;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final AppFailure? failure;

  CategoryPageState<T> copyWith({
    List<T>? items,
    int? page,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    AppFailure? failure,
  }) {
    return CategoryPageState(
      items: items ?? this.items,
      page: page ?? this.page,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      failure: failure,
    );
  }
}
