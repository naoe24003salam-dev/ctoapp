import 'package:flutter/material.dart';

enum AppThemeType {
  light,
  dark,
  ocean,
  forest,
  sunset,
  cosmic,
}

class AppTheme {
  static ThemeData getTheme(AppThemeType themeType) {
    switch (themeType) {
      case AppThemeType.light:
        return _lightTheme();
      case AppThemeType.dark:
        return _darkTheme();
      case AppThemeType.ocean:
        return _oceanTheme();
      case AppThemeType.forest:
        return _forestTheme();
      case AppThemeType.sunset:
        return _sunsetTheme();
      case AppThemeType.cosmic:
        return _cosmicTheme();
    }
  }

  static ThemeData _lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF6200EE),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF6200EE),
        secondary: Color(0xFF03DAC6),
        surface: Color(0xFFFFFFFF),
        error: Color(0xFFB00020),
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: Colors.black,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      cardColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF6200EE),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF03DAC6),
        foregroundColor: Colors.black,
      ),
    );
  }

  static ThemeData _darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFFBB86FC),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFBB86FC),
        secondary: Color(0xFF03DAC6),
        surface: Color(0xFF121212),
        error: Color(0xFFCF6679),
        onPrimary: Colors.black,
        onSecondary: Colors.black,
        onSurface: Colors.white,
        onError: Colors.black,
      ),
      scaffoldBackgroundColor: const Color(0xFF000000),
      cardColor: const Color(0xFF1E1E1E),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1E1E1E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF03DAC6),
        foregroundColor: Colors.black,
      ),
    );
  }

  static ThemeData _oceanTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF006994),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF006994),
        secondary: Color(0xFF00BCD4),
        surface: Color(0xFFE0F7FA),
        error: Color(0xFFD32F2F),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Color(0xFF004D40),
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFB2EBF2),
      cardColor: const Color(0xFFE0F7FA),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF006994),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF00BCD4),
        foregroundColor: Colors.white,
      ),
    );
  }

  static ThemeData _forestTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF2E7D32),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF2E7D32),
        secondary: Color(0xFF66BB6A),
        surface: Color(0xFFE8F5E9),
        error: Color(0xFFD32F2F),
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: Color(0xFF1B5E20),
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFC8E6C9),
      cardColor: const Color(0xFFE8F5E9),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF66BB6A),
        foregroundColor: Colors.black,
      ),
    );
  }

  static ThemeData _sunsetTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFFFF6F00),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFFFF6F00),
        secondary: Color(0xFFFF5252),
        surface: Color(0xFFFFF3E0),
        error: Color(0xFFD32F2F),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Color(0xFFBF360C),
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFFFE0B2),
      cardColor: const Color(0xFFFFF3E0),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFFF6F00),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFFFF5252),
        foregroundColor: Colors.white,
      ),
    );
  }

  static ThemeData _cosmicTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF7C4DFF),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF7C4DFF),
        secondary: Color(0xFFE040FB),
        surface: Color(0xFF1A1A2E),
        error: Color(0xFFCF6679),
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: Colors.white,
        onError: Colors.black,
      ),
      scaffoldBackgroundColor: const Color(0xFF0F0F1E),
      cardColor: const Color(0xFF1A1A2E),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFFE040FB),
        foregroundColor: Colors.white,
      ),
    );
  }

  static String getThemeName(AppThemeType themeType) {
    switch (themeType) {
      case AppThemeType.light:
        return 'Light';
      case AppThemeType.dark:
        return 'Dark';
      case AppThemeType.ocean:
        return 'Ocean';
      case AppThemeType.forest:
        return 'Forest';
      case AppThemeType.sunset:
        return 'Sunset';
      case AppThemeType.cosmic:
        return 'Cosmic';
    }
  }

  static IconData getThemeIcon(AppThemeType themeType) {
    switch (themeType) {
      case AppThemeType.light:
        return Icons.wb_sunny;
      case AppThemeType.dark:
        return Icons.nightlight_round;
      case AppThemeType.ocean:
        return Icons.water;
      case AppThemeType.forest:
        return Icons.forest;
      case AppThemeType.sunset:
        return Icons.wb_twilight;
      case AppThemeType.cosmic:
        return Icons.auto_awesome;
    }
  }
}
