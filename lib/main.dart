import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mameal_flutter/features/favourite/viewmodel/favourite_cubit.dart';
import 'package:mameal_flutter/repositories/MealRepository.dart';
import 'package:mameal_flutter/routes/app_routes.dart';
import 'package:mameal_flutter/routes/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => MealRepository(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => FavouriteCubit(

              context.read<MealRepository>(),
            )..loadFavorites(),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.authentication, // Your initial route
          onGenerateRoute: (settings) => RouterGenerator.generateRoute(settings),
        ),
      ),
    );
  }
}