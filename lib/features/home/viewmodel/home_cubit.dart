import 'package:bloc/bloc.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';
import 'package:meta/meta.dart';
import 'package:mameal_flutter/model/meal.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final MealRepository _mealRepository;

  HomeCubit(this._mealRepository) : super(HomeInitial());

  Future<void> fetchHomeData() async {
    emit(HomeLoading());
    try {
      final results = await Future.wait([
        _mealRepository.getRandomMeal(),
        _mealRepository.getMealsByCategory("Seafood"),
      ]);

      final todaysMeal = results[0] as MealDetails;
      final suggestedMeals = results[1] as List<Meal>;

      emit(HomeLoaded(
        todaysMeal: todaysMeal,
        suggestedMeals: suggestedMeals,
      ));
    } catch (e) {
      emit(HomeError("Failed to load home screen data: ${e.toString()}"));
    }
  }
}