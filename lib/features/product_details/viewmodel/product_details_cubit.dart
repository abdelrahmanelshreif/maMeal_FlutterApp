// lib/features/product_details/viewmodel/product_details_cubit.dart

import 'package:bloc/bloc.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';
import 'package:meta/meta.dart';
import 'package:mameal_flutter/model/meal.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final MealRepository _mealRepository;

  ProductDetailsCubit(this._mealRepository) : super(ProductDetailsInitial());

  Future<void> fetchMealDetails(String mealId) async {
    emit(ProductDetailsLoading());
    try {
      final results = await Future.wait([
        _mealRepository.getMealDetails(mealId),
        _mealRepository.isFavorite(mealId),
      ]);

      final mealDetails = results[0] as MealDetails;
      final isFavorite = results[1] as bool;

      emit(ProductDetailsLoaded(meal: mealDetails, isFavorite: isFavorite));
    } catch (e) {
      emit(ProductDetailsError("Failed to fetch meal details: ${e.toString()}"));
    }
  }

  Future<void> toggleFavorite() async {
    if (state is ProductDetailsLoaded) {
      final currentState = state as ProductDetailsLoaded;
      emit(currentState.copyWith(isTogglingFavorite: true));
      final meal = currentState.meal;
      final isCurrentlyFavorite = currentState.isFavorite;
      try {
        if (isCurrentlyFavorite) {
          await _mealRepository.removeFavorite(meal.id);
        } else {
          await _mealRepository.addFavorite(meal);
        }

        emit(currentState.copyWith(
          isFavorite: !isCurrentlyFavorite,
          isTogglingFavorite: false,
        ));
      } catch (e) {
        emit(currentState.copyWith(isTogglingFavorite: false));
      }
    }
  }
}