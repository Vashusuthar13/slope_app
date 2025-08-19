import 'package:flutter/material.dart';
import 'package:slope_app/view/screens/home_screen/home_screen.dart';
import 'package:slope_app/view/screens/login_screen/login_screen.dart';
import 'package:slope_app/view/screens/onboarding_screen/onboarding_screen.dart';
import 'package:slope_app/view/screens/sign_up_screen/signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      initialRoute: "/welcome",
      routes: {
        "/welcome": (_) => const OnboardingScreen(),
        "/login": (_) => const LoginScreen(),
        "/signup": (_) => const SignupScreen(),
        "/home": (_) => const HomeScreen(),
      },
    );
  }
}
