import 'package:flutter/material.dart';
import 'package:mameal_flutter/features/components/auth_background.dart';
import 'package:mameal_flutter/features/components/custom_button.dart';
import 'package:mameal_flutter/features/components/custom_text_field.dart';
import 'package:mameal_flutter/routes/app_routes.dart';
import 'package:mameal_flutter/services/database_helper.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Text(
            'Join Us Now',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Start planning your meals today.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 40),
          CustomButton(
            text: 'Continue with Google',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.login);
            },
            icon: Image.asset('assets/images/google_logo.png', height: 24),
          ),
          const SizedBox(height: 15),
          CustomButton(
            text: 'Continue with Email',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.signUp);
            },
            isOutlined: true,
          ),
          const SizedBox(height: 30),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.bottomNavigation);
              },
            child: const Text(
              'Continue as Guest',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                decoration: TextDecoration.underline,
                decorationColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final DatabaseHelper dbHelper = DatabaseHelper();

  void _login() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    final user = await dbHelper.getUserByEmail(email);

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("User not found!")));
      return;
    }
    if (user['password'] != password) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Invalid password!")));
      return;
    }

    Navigator.pushNamed(context, AppRoutes.bottomNavigation);
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Text('Welcome Back',),
          CustomTextField(
            controller: _emailController,
            hintText: 'Email Address',
            icon: Icons.email_outlined,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            controller: _passwordController,
            hintText: 'Password',
            icon: Icons.lock_outline,
            isPassword: true,
          ),
          const SizedBox(height: 30),
          CustomButton(
            text: 'SIGN IN',
            onPressed: _login,
          ),
          //...
        ],
      ),
    );
  }
}