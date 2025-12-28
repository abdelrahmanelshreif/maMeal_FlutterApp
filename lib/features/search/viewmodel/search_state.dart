// lib/features/search/viewmodel/search_state.dart

part of 'search_cubit.dart';

@immutable
abstract class SearchState {}

// Initial state: Before the user has searched for anything.
class SearchInitial extends SearchState {}

// Loading state: When we are actively fetching data from the API.
class SearchLoading extends SearchState {}

// Loaded state: When we have successfully found search results.
class SearchLoaded extends SearchState {
  final List<Meal> meals;
  SearchLoaded(this.meals);
}

// Error state: When the API call fails for any reason.
class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}