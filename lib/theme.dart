import 'package:flutter/material.dart';

abstract final class AppColors {
  static const background = Color(0xFFF4E8E4);
  static const teal = Color(0xFF005B66);
  static const green = Color(0xFF1F9A85);
  static const navy = Color(0xFF0B3F66);
  static const muted = Color(0xFF3F6472);
  static const purple = Color(0xFF8461B8);
  static const lilac = Color(0xFFE9DDFB);
  static const cream = Color(0xFFFFFCF5);
  static const fieldBorder = Color(0xFFB9DCE6);
}

ThemeData buildAppTheme() {
  const heading = TextStyle(
    fontFamily: 'Mali',
    fontWeight: FontWeight.w700,
    color: AppColors.teal,
    height: 1.25,
  );
  OutlineInputBorder border(Color color, [double width = 1.2]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: width),
      );

  return ThemeData(
    fontFamily: 'Nunito',
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.purple,
      primary: AppColors.purple,
      secondary: AppColors.green,
      surface: AppColors.cream,
    ),
    scaffoldBackgroundColor: Colors.transparent,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(
          backgroundColor: AppColors.background,
        ),
      },
    ),
    textTheme: TextTheme(
      headlineLarge: heading.copyWith(fontSize: 32),
      headlineMedium: heading.copyWith(fontSize: 26),
      titleLarge: heading.copyWith(fontSize: 20),
      titleMedium: heading.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
      bodyLarge: const TextStyle(fontSize: 17, color: AppColors.muted),
      bodyMedium: const TextStyle(fontSize: 15, color: AppColors.muted),
      bodySmall: const TextStyle(fontSize: 13, color: AppColors.muted),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      prefixIconColor: AppColors.teal,
      border: border(AppColors.fieldBorder),
      enabledBorder: border(AppColors.fieldBorder),
      focusedBorder: border(AppColors.purple, 2),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 54),
        textStyle: const TextStyle(
          fontFamily: 'Nunito',
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 54),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.teal,
        side: const BorderSide(color: AppColors.fieldBorder, width: 1.4),
        textStyle: const TextStyle(
          fontFamily: 'Nunito',
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
