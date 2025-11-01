// lib/utils/matrix_theme.dart
import 'package:flutter/material.dart';

// --- Matrix Color Palette ---
// The signature "Matrix Green" color
const Color matrixGreen = Color(0xFF00FF41);
// A deep, near-pure black
const Color deepBlack = Color(0xFF0A0A0A);

// --- The Matrix ThemeData ---
final ThemeData matrixTheme = ThemeData(
  // 1. Core Theme Settings
  brightness: Brightness.dark,
  // 💡 Recommendation: Use a monospace font like 'RobotoMono' or 'Space Mono'
  // Remember to add the font to your pubspec.yaml and assets folder.
  fontFamily: 'RobotoMono',

  // 2. Color Scheme
  scaffoldBackgroundColor: deepBlack,

  colorScheme: const ColorScheme.dark(
    primary: matrixGreen,
    secondary: matrixGreen, // Used for accents
    surface: Color(0xFF151515), // Deep dark surface for containers/panels
    background: deepBlack,
    onPrimary: deepBlack,
    onBackground: Colors.white, // Default text color
  ),

  // 3. Text Theme (High-contrast, glowing effect)
  textTheme: const TextTheme(
    // Large, eye-catching text (like App Bar titles or page headers)
    headlineLarge: TextStyle(
        color: matrixGreen,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.5,
        shadows: [Shadow(blurRadius: 10.0, color: matrixGreen)]),
    // Body and standard text
    bodyLarge: TextStyle(color: Color(0xFFC0C0C0)),
    bodyMedium: TextStyle(color: Color(0xFFC0C0C0)),
  ),

  // 4. Component Styling
  appBarTheme: const AppBarTheme(
    backgroundColor: deepBlack,
    foregroundColor: matrixGreen,
    elevation: 0,
  ),

  // Give Cards a digital-style border and a darker surface
  cardTheme: CardThemeData(
    color: const Color(0xFF1A1A1A),
    elevation: 8,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
      side: const BorderSide(color: matrixGreen, width: 1.5),
    ),
  ),

  // High-contrast primary button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: matrixGreen,
      foregroundColor: deepBlack,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
  ),

  // Digital text link
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: matrixGreen,
    ),
  ),

  // Input fields with the digital glow/border
  inputDecorationTheme: const InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFF1A1A1A),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: matrixGreen, width: 1.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: matrixGreen, width: 2.0),
    ),
  ),
);