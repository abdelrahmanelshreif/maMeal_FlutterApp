part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final MealDetails todaysMeal;
  final List<Meal> suggestedMeals;

  HomeLoaded({required this.todaysMeal, required this.suggestedMeals});
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}