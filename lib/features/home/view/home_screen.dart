import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mameal_flutter/features/components/meal_card.dart';
import 'package:mameal_flutter/features/components/section_header.dart';
import 'package:mameal_flutter/features/home/viewmodel/home_cubit.dart';
import 'package:mameal_flutter/model/meal.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(
        context.read<MealRepository>(),
      )..fetchHomeData(),
      child: Scaffold(
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Something went wrong!\n${state.message}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
            if (state is HomeLoaded) {
              return SafeArea(
                child: RefreshIndicator(
                  onRefresh: () => context.read<HomeCubit>().fetchHomeData(),
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const SectionHeader(
                          title: "Morning, User",
                          subtitle: "What are we cooking today?"),
                      const SizedBox(height: 24),
                      const SectionHeader(
                          title: "Today's Meal",
                          subtitle: "Picked for you today"),
                      const SizedBox(height: 16),
                      // Use the data from the 'HomeLoaded' state
                      MealCard(meal: state.todaysMeal, height: 250),
                      const SizedBox(height: 24),
                      const SectionHeader(
                          title: "Seafood", subtitle: "Suggested cuisine"),
                      const SizedBox(height: 12),
                      // Use the data from the 'HomeLoaded' state
                      _buildHorizontalMealList(state.suggestedMeals),
                    ],
                  ),
                ),
              );
            }
            // Fallback for any other unhandled state
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHorizontalMealList(List<Meal> meals) {
    if (meals.isEmpty) {
      return const Center(child: Text("No meals in this category."));
    }
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: 16),
            child: MealCard(meal: meals[index]),
          );
        },
      ),
    );
  }
}