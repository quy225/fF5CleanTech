import 'package:flutter/material.dart';

/// Thiết kế tham khảo: [Figma dattnm](https://www.figma.com/design/stIYvOvgXD3w6I9pOlWqfX/dattnm)
abstract final class AppColors {
  static const Color primary = Color(0xFF2196F3);
  static const Color cardTint = Color(0xFFC9F0FF);
  static const Color textMuted = Color(0xFF7A7A7A);
  static const Color starYellow = Color(0xFFFFF200);
  static const Color splashBlue = Color(0xFF2196F3);
  static const Color logoCircle = Color(0xFFB3E5FC);
}

abstract final class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary,
      surface: Colors.white,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.cardTint,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardTint,
        hintStyle: const TextStyle(color: AppColors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide.none,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: AppColors.cardTint,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }
}
