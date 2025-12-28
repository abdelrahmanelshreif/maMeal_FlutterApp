import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset(
              'assets/images/background.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 250,
                  height: 350,
                  padding: const EdgeInsets.all(4),
                  child: Image.asset(
                    'assets/images/burger.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 40),

                const Text(
                  'Plateful',
                  style: TextStyle(
                    fontSize: 52,
                    color: Color(0xFFFFD700),
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                // MEAL PLANNER Text
                const Text(
                  'MEAL PLANNER',
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFFFFFFF),
                    letterSpacing: 2,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 60),
                  child: Text(
                    'Your meal planning,\nserved on a full plate.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
