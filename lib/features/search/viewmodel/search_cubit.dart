// lib/features/search/viewmodel/search_cubit.dart

import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';
import 'package:meta/meta.dart';
import 'package:mameal_flutter/model/meal.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final MealRepository _mealRepository;
  Timer? _debounce;

  SearchCubit(this._mealRepository) : super(SearchInitial());

  void searchMeals(String query) {
    if (query.isEmpty) {
      _debounce?.cancel();
      emit(SearchInitial());
      return;
    }
    if (_debounce?.isActive ?? false) {
      _debounce!.cancel();
    }

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      emit(SearchLoading());
      try {
        final meals = await _mealRepository.searchMeals(query);
        emit(SearchLoaded(meals));
      } catch (e) {
        emit(SearchError("Failed to fetch search results: ${e.toString()}"));
      }
    });
  }

  void clearSearch() {
    _debounce?.cancel();
    emit(SearchInitial());
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}