import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mameal_flutter/features/components/section_header.dart';
import 'package:mameal_flutter/features/favourite/viewmodel/favourite_cubit.dart';
import 'package:mameal_flutter/features/product_details/viewmodel/product_details_cubit.dart';
import 'package:mameal_flutter/model/meal.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';

class ProductDetails extends StatelessWidget {
  final String mealId;
  const ProductDetails({super.key, required this.mealId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductDetailsCubit(
        context.read<MealRepository>(),
      )..fetchMealDetails(mealId),
      child: Scaffold(
        body: BlocConsumer<ProductDetailsCubit, ProductDetailsState>(
          listener: (context, state) {
            if (state is ProductDetailsLoaded && state.isTogglingFavorite == false) {
              context.read<FavouriteCubit>().loadFavorites();
            }
          },
          builder: (context, state) {
            if (state is ProductDetailsLoading || state is ProductDetailsInitial) {
              return Scaffold(
                appBar: AppBar(),
                body: const Center(child: CircularProgressIndicator()),
              );
            }
            // 2. Error State
            if (state is ProductDetailsError) {
              return Scaffold(
                appBar: AppBar(title: const Text('Error')),
                body: Center(child: Text(state.message)),
              );
            }
            // 3. Loaded State
            if (state is ProductDetailsLoaded) {
              return Scaffold(
                appBar: AppBar(
                  title: Text(state.meal.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  actions: [
                    if (state.isTogglingFavorite)
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.red)),
                      )
                    else
                      IconButton(
                        icon: Icon(
                          state.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        tooltip: 'Toggle Favorite',
                        onPressed: () {
                          context.read<ProductDetailsCubit>().toggleFavorite();
                        },
                      ),
                  ],
                ),
                body: _buildMealContent(state.meal),
              );
            }
            // Fallback
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildMealContent(MealDetails meal) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
              title: meal.title,
              subtitle: "${meal.area ?? 'N/A'} • ${meal.category ?? 'N/A'}"),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(meal.thumbnailUrl),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Ingredients'),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(meal.ingredients.length, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Text('• ${meal.measures[i]} ${meal.ingredients[i]}'),
              );
            }),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Instructions'),
          const SizedBox(height: 8),
          Text(
            meal.instructions.replaceAll(r'\r\n', '\n\n'),
            style: const TextStyle(height: 1.5, fontSize: 16),
          ),
        ],
      ),
    );
  }
}