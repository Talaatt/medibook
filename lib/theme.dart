import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF00897B); // teal
const Color backgroundColor = Color(0xFFF5F5F5); // light grey
const Color secondaryTextColor = Color(0xFF757575); // grey

// Name text: 16sp bold. Secondary text: 14sp grey.
const TextStyle nameStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
const TextStyle secondaryStyle = TextStyle(fontSize: 14, color: secondaryTextColor);

final _rounded8 = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));

ThemeData buildTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor, primary: primaryColor),
    scaffoldBackgroundColor: backgroundColor,

    // Teal app bars with white title and icons
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
    ),

    // White cards, 8dp corners, 8dp space between cards
    cardTheme: CardThemeData(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: _rounded8,
      margin: const EdgeInsets.only(bottom: 8),
    ),

    // Main buttons: teal, full width, 48dp high, 8dp corners
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(48),
        shape: _rounded8,
      ),
    ),

    // Second button (Create account): same size, outlined
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        minimumSize: const Size.fromHeight(48),
        shape: _rounded8,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}