import 'package:flutter/material.dart';
import 'package:mameal_flutter/features/login/view/login_screen.dart';
import 'package:mameal_flutter/features/product_details/view/product_details.dart';
import 'package:mameal_flutter/features/signup/view/sigup_screen.dart';
import 'package:mameal_flutter/features/splash/view/splash_screen.dart';
import 'package:mameal_flutter/routes/app_routes.dart';
import 'package:mameal_flutter/routes/navigation_bar.dart';


class RouterGenerator {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.signUp:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());

      case AppRoutes.authentication:
        return MaterialPageRoute(builder: (_) => const AuthScreen());

      case AppRoutes.bottomNavigation:
        return MaterialPageRoute(builder: (_) => const MainNavigationScreen());

      case AppRoutes.mealDetails:
        if (settings.arguments is String) {
          final mealId = settings.arguments as String;
          return MaterialPageRoute(builder: (_) => ProductDetails(mealId: mealId));
        }

        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text("Error: A meal ID (String) was not provided for the mealDetails route."),
            ),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("Invalid Route")),
          ),
        );
    }
  }
}