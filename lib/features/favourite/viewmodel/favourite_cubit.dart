import 'package:bloc/bloc.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';
import 'package:meta/meta.dart';
import 'package:mameal_flutter/model/meal.dart';

part 'favourite_state.dart';

class FavouriteCubit extends Cubit<FavouriteState> {
  final MealRepository mealRepository;

  FavouriteCubit(this.mealRepository) : super(FavouriteInitial());

  Future<void> loadFavorites() async {
    emit(FavouriteLoading());
    try {
      final favorites = await mealRepository.getFavorites();
      emit(FavouriteLoaded(favorites));
    } catch (e) {
      emit(FavouriteError(e.toString()));
    }
  }
  Future<void> removeFavorite(Meal meal) async {
    try {
      await mealRepository.removeFavorite(meal.id);
      await loadFavorites();
    } catch (e) {
      emit(FavouriteError("Could not remove favorite: ${e.toString()}"));
    }
  }

  Future<void> addFavorite(Meal meal) async {
    try {
      await mealRepository.addFavorite(meal);
      await loadFavorites();
    } catch (e) {
      emit(FavouriteError("Could not add favorite: ${e.toString()}"));
    }
  }
}