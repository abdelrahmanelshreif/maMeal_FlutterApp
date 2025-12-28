# MaMeal Flutter 🍲

**MaMeal** is a recipe discovery application built with Flutter. It provides a seamless way for users to explore recipes, search for specific dishes, and browse by categories using real-time data from **TheMealDB API**.

## 🚀 Features

- **Random Meal Discovery:** Get a featured recipe instantly using the `getRandomMeal` service.
- **Category Filtering:** Browse recipes by specific food categories (e.g., Seafood, Chicken, Vegetarian).
- **Search Functionality:** Find recipes by name with a robust search implementation.
- **Detailed Recipe View:** Access full cooking instructions, ingredients, and high-quality meal images via unique meal IDs.
- **Robust Networking:** Built with a clean `ApiService` layer using the **Dio** package for efficient HTTP requests and error handling.

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev/) (Dart)
- **Networking:** [Dio](https://pub.dev/packages/dio) - A powerful HTTP client for Dart.
- **API:** [TheMealDB](https://www.themealdb.com/api.php) - An open, crowd-sourced database of Recipes.
- **Architecture:** Service-Model Pattern.

## 🔌 API Implementation Details

The project uses a centralized `ApiService` (located in `lib/services/api_service.dart`) to manage all network requests. 

### Key Endpoints Integrated:
| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `getRandomMeal()` | `random.php` | Fetches a random featured meal. |
| `getMealsByCategory(category)` | `filter.php?c=` | Filters meals by a specific category. |
| `searchMeal(query)` | `search.php?s=` | Searches for meals by name. |
| `getMealDetails(id)` | `lookup.php?i=` | Retrieves full details for a specific meal ID. |

## 📂 Project Structure

lib/
├── models/
│   ├── meal.dart             # Data model for meal previews
│   └── meal_details.dart     # Detailed data model for specific recipes
├── services/
│   └── api_service.dart      # Logic for fetching data from TheMealDB using Dio
└── main.dart                 # Entry point of the application

## ⚙️ Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/abdelrahmanelshreif/maMeal_FlutterApp.git
   cd maMeal_FlutterApp

Install dependencies:
flutter pub get 

3. **Run the app:**
   ```bash
   flutter run
   
