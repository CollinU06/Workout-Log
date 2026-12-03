import 'package:flutter/material.dart';

/// Colors for the roster: greys for the app, red and blue for the teams.
class RosterColors {
  static const grey = Color(0xFF424242); // top bar and buttons
  static const lightGrey = Color(0xFFEEEEEE); // background
  static const white = Colors.white; // cards and popups
  static const border = Color(0xFFBDBDBD); // thin card borders
  static const red = Color(0xFFD32F2F); // red team
  static const blue = Color(0xFF1976D2); // blue team
}

/// The look of the whole app in one place, so the screens don't have to
/// set colors one by one (issue #3).
ThemeData buildRosterTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: RosterColors.grey,
      primary: RosterColors.grey,
    ),
    scaffoldBackgroundColor: RosterColors.lightGrey,
    // Top bar: dark grey with a bold white title.
    appBarTheme: const AppBarTheme(
      backgroundColor: RosterColors.grey,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
    // Player cards: white with a thin border and rounded corners, no shadow.
    cardTheme: CardThemeData(
      color: RosterColors.white,
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: RosterColors.border),
      ),
    ),
    // Big dark grey buttons, like the Split teams button.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: RosterColors.grey,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 52),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
    // Popups are white instead of Material's default pink.
    dialogTheme: const DialogThemeData(
      backgroundColor: RosterColors.white,
      surfaceTintColor: Colors.transparent,
    ),
    // Add button matches the top bar.
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: RosterColors.grey,
      foregroundColor: Colors.white,
    ),
  );
}
