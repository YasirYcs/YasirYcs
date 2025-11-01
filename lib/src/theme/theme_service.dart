import 'package:flutter/material.dart';

class ThemeService extends ChangeNotifier {
  bool _isDark = true;
  bool get isDark => _isDark;

  void toggle() {
    _isDark = !_isDark;
    notifyListeners();
  }

  void disposeService() {
    dispose();
  }

  // ------------------------------
  // DARK THEME
  // ------------------------------
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      brightness: Brightness.dark,
      primary: Colors.teal,
      secondary: Colors.tealAccent,
    ),
    scaffoldBackgroundColor: const Color(0xFF071013),
    cardColor: const Color(0xFF0B1820),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0B1820),
      elevation: 0,
    ),
  );

  // ------------------------------
  // LIGHT THEME
  // ------------------------------
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      brightness: Brightness.light,
      primary: Colors.blue,
      secondary: Colors.blueAccent,
    ),
    scaffoldBackgroundColor: Colors.white,
    cardColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
    ),
  );
}
