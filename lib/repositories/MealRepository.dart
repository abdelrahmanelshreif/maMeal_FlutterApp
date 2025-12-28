import 'package:mameal_flutter/model/meal.dart';
import 'package:mameal_flutter/services/api_service.dart';
import 'package:mameal_flutter/services/database_helper.dart';

class MealRepository {
  final ApiService _apiService;
  final DatabaseHelper _dbHelper;

  MealRepository({ApiService? apiService, DatabaseHelper? dbHelper})
    : _apiService = apiService ?? ApiService(),
      _dbHelper = dbHelper ?? DatabaseHelper();

  Future<MealDetails> getMealDetails(String id) {
    return _apiService.getMealDetails(id);
  }

  Future<List<Meal>> getFavorites() {
    return _dbHelper.getFavorites();
  }

  Future<void> addFavorite(Meal meal) async {
    await _dbHelper.addFavorite(meal);
  }

  Future<void> removeFavorite(String mealId) async {
    await _dbHelper.removeFavorite(mealId);
  }

  Future<bool> isFavorite(String mealId) {
    return _dbHelper.isFavorite(mealId);
  }

  Future<List<Meal>> searchMeals(String query) {
    return _apiService.searchMeal(query);
  }

  Future<MealDetails> getRandomMeal() {
    return _apiService.getRandomMeal();
  }

  Future<List<Meal>> getMealsByCategory(String category) {
    return _apiService.getMealsByCategory(category);
  }

}
