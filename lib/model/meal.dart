// A general Meal object, often used for lists where you don't need all details.
class Meal {
  final String id;
  final String title;
  final String thumbnailUrl;
  // FIX: Made these nullable as some API list endpoints might not provide them.
  // This makes the model more robust and prevents potential null errors.
  final String? category;
  final String? area;

  const Meal({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    this.category,
    this.area,
  });

  // Factory constructor to create a Meal from JSON.
  // This is typically used when fetching a list of meals.
  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      title: json['strMeal'],
      thumbnailUrl: json['strMealThumb'],
      // FIX: The correct keys from TheMealDB API are 'strCategory' and 'strArea'.
      category: json['strCategory'],
      area: json['strArea'],
    );
  }

  // IMPROVEMENT: Added a 'toMap' method.
  // This is essential for inserting data into a local database like sqflite.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'category': category,
      'area': area,
    };
  }

  // IMPROVEMENT: Added a factory for creating a Meal from a database map.
  factory Meal.fromDb(Map<String, dynamic> map) {
    return Meal(
      id: map['id'],
      title: map['title'],
      thumbnailUrl: map['thumbnailUrl'],
      category: map['category'],
      area: map['area'],
    );
  }
}

// A detailed Meal object that inherits from Meal and adds more properties.
class MealDetails extends Meal {
  final String instructions;
  final String? tags;
  final List<String> ingredients;
  final List<String> measures;

  // FIX: The constructor was corrected to properly pass parent properties.
  // You don't redeclare `category` and `area` here. You pass them to the
  // parent constructor using `super`.
  const MealDetails({
    required super.id,
    required super.title,
    required super.thumbnailUrl,
    required super.category, // Pass to parent
    required super.area,     // Pass to parent
    required this.instructions,
    this.tags,
    required this.ingredients,
    required this.measures,
  });

  // Factory constructor to create MealDetails from the detailed meal API endpoint.
  factory MealDetails.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    List<String> measures = [];

    // This loop correctly parses the 20 possible ingredients and measures.
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      // Only add if the ingredient is present and not an empty string.
      if (ingredient != null && ingredient.isNotEmpty) {
        ingredients.add(ingredient);
        measures.add(measure ?? ''); // Add measure, or empty string if it's null
      }
    }

    return MealDetails(
      id: json['idMeal'],
      title: json['strMeal'],
      thumbnailUrl: json['strMealThumb'],
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      tags: json['strTags'],
      ingredients: ingredients,
      measures: measures,
    );
  }
}