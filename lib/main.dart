import 'package:flutter/material.dart';
import 'theme_provider.dart';
import 'splash_screen.dart';

void main() {
  runApp(const MentalHealthApp());
}

class MentalHealthApp extends StatefulWidget {
  const MentalHealthApp({super.key});

  static MentalHealthAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<MentalHealthAppState>();

  @override
  State<MentalHealthApp> createState() => MentalHealthAppState();
}

class MentalHealthAppState extends State<MentalHealthApp> {
  final ThemeProvider _themeProvider = ThemeProvider();

  @override
  void initState() {
    super.initState();
    _themeProvider.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _themeProvider.dispose();
    super.dispose();
  }

  ThemeProvider get themeProvider => _themeProvider;
  void toggleTheme() => _themeProvider.toggleTheme();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindCare',
      debugShowCheckedModeBanner: false,
      themeMode: _themeProvider.themeMode,
      theme: ThemeProvider.lightTheme,
      darkTheme: ThemeProvider.darkTheme,
      home: const SplashScreen(),
    );
  }
}