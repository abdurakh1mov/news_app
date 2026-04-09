import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/data/models/news/news_response_model.dart';
import 'package:news_app/features/domain/repositories/home_repository.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';

part 'home_state.dart';
part 'home_event.dart';
part 'home_bloc.freezed.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository, this._sharedPrefRepository)
    : super(const _HomeState()) {
    on<_FetchNewsByCategory>(_fetchBreakingNews);
  }
  final HomeRepository _repository;
  final SharedPrefRepository _sharedPrefRepository;

  Future<void> _fetchBreakingNews(
    _FetchNewsByCategory event,
    Emitter<HomeState> emit,
  ) async {
    // emit(const HomeState.loadInProgress());
    final language = await _sharedPrefRepository.getLanguage();
    final result = await _repository.getCategories(
      category: event.category,
      language: language,
    );
    final newsByCategory = state.newsByCategory;
    // newsByCategory?[event.category] = result.fold(
    //   (failure) => null,
    //   (newsResponse) => newsResponse,
    // );
    result.fold(
      (failure) =>
          emit(state.copyWith(errorMessage: failure.message, isLoading: false)),
      (newsResponse) => emit(
        state.copyWith(
          newsByCategory: {...?newsByCategory, event.category: newsResponse},
          isLoading: false,
        ),
      ),
    );
  }
}
