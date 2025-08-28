import 'package:flutter/material.dart';
import 'screens/onboarding/signup_screen.dart';

void main() {
  runApp(const BokchiApp());
}

class BokchiApp extends StatelessWidget {
  const BokchiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bokchi Table',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const SignupScreen(),
    );
  }
}