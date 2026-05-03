import 'package:flutter/material.dart';
import './screens/onboarding_screen.dart';
import './screens/login_screen.dart';
import './screens/signup_screen.dart';
import './screens/main_shell.dart';
void main() {
  runApp(const SkillUpAcademyApp());
}

class SkillUpAcademyApp extends StatelessWidget {
  const SkillUpAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillUp Academy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF1F1E3A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F63FF),
          brightness: Brightness.light,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const MainShell(),
      },
    );
  }
}