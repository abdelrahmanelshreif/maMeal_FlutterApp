part of 'product_details_cubit.dart';

@immutable
abstract class ProductDetailsState {}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

// This state holds all the data the UI needs to display a meal's details.
class ProductDetailsLoaded extends ProductDetailsState {
  final MealDetails meal;
  final bool isFavorite;

  // An optional flag to show a loading indicator on the favorite button.
  final bool isTogglingFavorite;

  ProductDetailsLoaded({
    required this.meal,
    required this.isFavorite,
    this.isTogglingFavorite = false,
  });

  // A helper method to create a copy of the state with new values.
  // This is useful for updating just one part of the state without rebuilding everything.
  ProductDetailsLoaded copyWith({
    MealDetails? meal,
    bool? isFavorite,
    bool? isTogglingFavorite,
  }) {
    return ProductDetailsLoaded(
      meal: meal ?? this.meal,
      isFavorite: isFavorite ?? this.isFavorite,
      isTogglingFavorite: isTogglingFavorite ?? this.isTogglingFavorite,
    );
  }
}

class ProductDetailsError extends ProductDetailsState {
  final String message;
  ProductDetailsError(this.message);
}