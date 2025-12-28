import 'package:flutter/material.dart';
import 'package:mameal_flutter/model/meal.dart';
import 'package:mameal_flutter/routes/app_routes.dart';


class MealCard extends StatelessWidget {
  final Meal meal;
  final double? width;
  final double height;

  const MealCard({
    super.key,
    required this.meal,
    this.width,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.mealDetails,
        arguments: meal.id,
      ),
      child: Container(
        width: width,
        height: height,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildMealImage(),
              _buildGradientOverlay(),
              _buildMealInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealImage() {
    return Image.network(
      meal.thumbnailUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[300],
          child: const Icon(Icons.restaurant_menu, size: 50, color: Colors.grey),
        );
      },
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black.withOpacity(0.7), Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          stops: const [0.0, 0.5],
        ),
      ),
    );
  }

  Widget _buildMealInfo() {
    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: Text(
        meal.title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
          shadows: [Shadow(color: Colors.black54, blurRadius: 2)],
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}