import 'package:flutter/material.dart';

class AppColors {
  static const dark = Color(0xFF1F1E3A);
  static const darkCard = Color(0xFF302F4F);
  static const blue = Color(0xFF4F63FF);
  static const lime = Color(0xFFDFFF3F);
  static const lightBg = Color(0xFFF6F7FB);
  static const textDark = Color(0xFF202039);
  static const muted = Color(0xFF8C8EA3);
  static const border = Color(0xFFE1E4F0);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: AppColors.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.blue,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.dark,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      backgroundColor: AppColors.dark,
      indicatorColor: AppColors.blue,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: Colors.white);
        }
        return const IconThemeData(color: Colors.white54);
      }),
    ),
  );
}