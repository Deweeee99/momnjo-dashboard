import 'package:flutter/material.dart';
import 'screens/main_dashboard_screen.dart';

void main() {
  runApp(const MomNJoApp());
}

class MomNJoApp extends StatelessWidget {
  const MomNJoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mom N Jo Executive Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Gotham',
        scaffoldBackgroundColor: const Color(0xFFFBF9F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B8B),
          primary: const Color(0xFFFF6B8B),
          secondary: const Color(0xFF8D7A6F),
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFF0E8E1), width: 1),
          ),
        ),
      ),
      home: const MainDashboardScreen(),
    );
  }
}
