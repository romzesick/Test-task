import 'package:flutter/material.dart';

const primaryColor = Colors.blue;
final theme = ThemeData(
  primaryColor: primaryColor,
  colorScheme: .fromSeed(seedColor: primaryColor),
  appBarTheme: AppBarTheme(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),
  ),
  textTheme: TextTheme(
    bodyMedium: const TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w400,
      fontSize: 16,
    ),
    labelSmall: TextStyle(
      color: primaryColor,
      fontWeight: FontWeight.w400,
      fontSize: 14,
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(color: primaryColor),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
  ),
  dividerTheme: DividerThemeData(color: Colors.blue.withOpacity(0.5)),
);
