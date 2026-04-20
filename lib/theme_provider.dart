import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'is_dark_mode';
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode =
    _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
    notifyListeners();
  }

  // ---- Light Theme ----
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF5C6BC0),
      brightness: Brightness.light,
      primary: const Color(0xFF5C6BC0),
      secondary: const Color(0xFF9575CD),
      surface: Colors.white,
      background: const Color(0xFFF5F6FA),
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F6FA),
    cardColor: Colors.white,
    cardTheme: CardThemeData(
      elevation: 3,
      color: Colors.white,
      shadowColor: Colors.black12,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF5C6BC0),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF5C6BC0),
        foregroundColor: Colors.white,
        padding:
        const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFF5C6BC0),
      unselectedItemColor: Colors.grey,
      elevation: 12,
    ),
    dividerColor: const Color(0xFFE0E0E0),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF2D2D2D)),
      bodyMedium: TextStyle(color: Color(0xFF4A4A4A)),
      bodySmall: TextStyle(color: Color(0xFF757575)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor:
      MaterialStateProperty.resolveWith((s) => s.contains(MaterialState.selected) ? const Color(0xFF5C6BC0) : Colors.grey),
      trackColor: MaterialStateProperty.resolveWith((s) =>
      s.contains(MaterialState.selected)
          ? const Color(0xFF5C6BC0).withOpacity(0.4)
          : Colors.grey.withOpacity(0.3)),
    ),
  );

  // ---- Dark Theme ----
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF7986CB),
      brightness: Brightness.dark,
      primary: const Color(0xFF7986CB),
      secondary: const Color(0xFFB39DDB),
      surface: const Color(0xFF1E1E2E),
      background: const Color(0xFF12121C),
    ),
    scaffoldBackgroundColor: const Color(0xFF12121C),
    cardColor: const Color(0xFF1E1E2E),
    cardTheme: CardThemeData(
      elevation: 4,
      color: const Color(0xFF1E1E2E),
      shadowColor: Colors.black45,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A1A2E),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF7986CB),
        foregroundColor: Colors.white,
        padding:
        const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E2E),
      selectedItemColor: Color(0xFF7986CB),
      unselectedItemColor: Colors.grey,
      elevation: 12,
    ),
    dividerColor: const Color(0xFF2A2A3E),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFE0E0E0)),
      bodyMedium: TextStyle(color: Color(0xFFBDBDBD)),
      bodySmall: TextStyle(color: Color(0xFF9E9E9E)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((s) =>
      s.contains(MaterialState.selected)
          ? const Color(0xFF7986CB)
          : Colors.grey),
      trackColor: MaterialStateProperty.resolveWith((s) =>
      s.contains(MaterialState.selected)
          ? const Color(0xFF7986CB).withOpacity(0.4)
          : Colors.grey.withOpacity(0.3)),
    ),
  );
}