import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/repositories/home_repository.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_page_state.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_state.dart';

@injectable
class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this._repository) : super(const CategoryState());
  final HomeRepository _repository;

  Future<void> fetchFirst(String category) async {
    final current = state.categories[category];

    // Agar allaqachon yuklangan bo‘lsa qayta fetch qilmaslik uchun (optional cache)
    if (current != null && current.items.isNotEmpty) return;

    emit(
      state.copyWith(
        categories: {
          ...state.categories,
          category: const CategoryPageState(isLoading: true),
        },
      ),
    );

    final result = await _repository.getCategories(
      category: category.toLowerCase(),
      language: 'en',
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            categories: {
              ...state.categories,
              category: CategoryPageState(isLoading: false, failure: failure),
            },
          ),
        );
      },
      (response) {
        emit(
          state.copyWith(
            categories: {
              ...state.categories,
              category: CategoryPageState(
                items: response.articles,
                page: 1,
                hasMore: response.articles.isNotEmpty,
                isLoading: false,
              ),
            },
          ),
        );
      },
    );
  }

  Future<void> loadMore(String category) async {
    final current = state.categories[category];
    if (current == null || current.isLoadingMore || !current.hasMore) return;

    emit(
      state.copyWith(
        categories: {
          ...state.categories,
          category: current.copyWith(isLoadingMore: true),
        },
      ),
    );

    // final nextPage = current.page + 1;
    // final result = await _repository.getCategories(category: category, page: nextPage);

    // emit(
    //   state.copyWith(
    //     categories: {
    //       ...state.categories,
    //       category: current.copyWith(
    //         items: [...current.items, ...result.items],
    //         page: nextPage,
    //         hasMore: result.hasMore,
    //         isLoadingMore: false,
    //       ),
    //     },
    //   ),
    // );
  }
}
