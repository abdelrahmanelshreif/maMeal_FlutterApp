import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mameal_flutter/features/components/meal_card.dart';
import 'package:mameal_flutter/features/components/section_header.dart';
import 'package:mameal_flutter/features/search/viewmodel/search_cubit.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';

class SearchMealScreen extends StatelessWidget {
  const SearchMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(context.read<MealRepository>()),
      child: Builder(builder: (context) {
        final searchCubit = context.read<SearchCubit>();
        final searchController = TextEditingController();

        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: "Search for Meal",
                    subtitle: "Find meals by name, country, ingredient or category.",
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: searchController,
                    onChanged: (query) => searchCubit.searchMeals(query),
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: 'what is your meal ?',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          searchCubit.clearSearch();
                        },
                      ),
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const SectionHeader(title: "Search Results"),
                  const SizedBox(height: 12),
                  Expanded(
                    child: _buildResultsView(),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildResultsView() {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is SearchInitial) {
          return const Center(child: Text("Start by searching for a meal!"));
        }
        if (state is SearchLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is SearchError) {
          return Center(child: Text("An error occurred: ${state.message}"));
        }
        if (state is SearchLoaded) {
          if (state.meals.isEmpty) {
            return const Center(child: Text("No meals found for your search."));
          }
          return ListView.builder(
            itemCount: state.meals.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: MealCard(meal: state.meals[index], height: 200),
              );
            },
          );
        }
        // Fallback
        return const SizedBox.shrink();
      },
    );
  }
}