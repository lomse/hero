import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color.fromRGBO(162, 29, 19, 1);
  static const Color primaryAccent = Color.fromRGBO(120, 14, 14, 1);
  static const Color secondary = Color.fromRGBO(45, 45, 45, 1);
  static const Color secondaryAccent = Color.fromRGBO(35, 35, 35, 1);
  static const Color titleColor = Color.fromRGBO(200, 200, 200, 1);
  static const Color textColor = Color.fromRGBO(150, 150, 150, 1);
  static const Color successColor = Color.fromRGBO(9, 149, 110, 1);
  static const Color highlightColor = Color.fromRGBO(212, 172, 13, 1);
}

ThemeData primaryTheme = ThemeData(
  // seed color
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),

  // scaffold background color
  scaffoldBackgroundColor: AppColors.secondaryAccent,

  // app bar theme
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.secondary,
    foregroundColor: AppColors.textColor,
    surfaceTintColor: Colors.transparent,
    centerTitle: true,
  ),

  // text theme
  textTheme: TextTheme(
    bodyMedium: TextStyle(
      color: AppColors.textColor,
      fontSize: 16,
      letterSpacing: 1,
    ),
    headlineMedium: TextStyle(
      color: AppColors.titleColor,
      fontSize: 16,
      letterSpacing: 1,
      fontWeight: FontWeight.bold,
    ),
    titleMedium: TextStyle(
      color: AppColors.titleColor,
      fontSize: 18,
      letterSpacing: 2,
    ),
  ),

  // card theme
  cardTheme: CardThemeData(
    color: AppColors.secondary.withValues(alpha: 0.5),
    surfaceTintColor: Colors.transparent,
    shape: const RoundedRectangleBorder(),
    shadowColor: Colors.transparent,
    margin: const EdgeInsets.only(bottom: 16),
  ),

  // input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.secondary.withValues(alpha: 0.5),
    border: InputBorder.none,
    prefixIconColor: AppColors.textColor,
    labelStyle: TextStyle(color: AppColors.textColor),
  ),

  // dialog theme
  dialogTheme: DialogThemeData(
    surfaceTintColor: Colors.transparent,
    backgroundColor: AppColors.secondary,
  ),
);
