import 'package:flutter/material.dart';
import 'package:mameal_flutter/features/components/auth_background.dart';
import 'package:mameal_flutter/features/components/custom_button.dart';
import 'package:mameal_flutter/features/components/custom_text_field.dart';
import 'package:mameal_flutter/routes/app_routes.dart';
import 'package:mameal_flutter/services/database_helper.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final DatabaseHelper dbHelper = DatabaseHelper();

  void _signUp() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Email and password cannot be empty!")),
      );
      return;
    }

    try {
      await dbHelper.insertUser(email, password);
      Navigator.pushNamed(context, AppRoutes.login);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("User already exists!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Text('Join Us Now'),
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
          CustomButton(text: 'SIGN UP', onPressed: _signUp),
          //...
        ],
      ),
    );
  }
}
