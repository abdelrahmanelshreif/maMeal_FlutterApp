import 'package:dio/dio.dart';
import 'package:mameal_flutter/model/meal.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: "https://www.themealdb.com/api/json/v1/1/",
  ));

  Future<MealDetails> getRandomMeal() async {
    try {
      final response = await _dio.get('random.php');
      final meals = response.data['meals'];
      if (meals == null || meals.isEmpty) {
        throw Exception('No meals found in response');
      }
      return MealDetails.fromJson(meals[0]);
    } catch (e) {
      throw Exception('Failed to load random meal: $e');
    }
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    try {
      final response = await _dio.get('filter.php?c=$category');
      final List? meals = response.data['meals'];
      if (meals == null || meals.isEmpty) {
        return [];
      }
      return meals.map((json) => Meal.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load meals for category $category: $e');
    }
  }

  Future<List<Meal>> searchMeal(String query) async {
    try {
      final response = await _dio.get('search.php?s=$query');
      final List? meals = response.data['meals'];
      if (meals == null || meals.isEmpty) {
        return [];
      }
      return meals.map((json) => Meal.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search for meals: $e');
    }
  }

  Future<MealDetails> getMealDetails(String id) async {
    try {
      final response = await _dio.get('lookup.php?i=$id');
      final meals = response.data['meals'];
      if (meals == null || meals.isEmpty) {
        throw Exception('No details found for meal id $id');
      }
      return MealDetails.fromJson(meals[0]);
    } catch (e) {
      throw Exception('Failed to load meal details for id $id: $e');
    }
  }
}
