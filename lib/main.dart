import 'package:flutter/material.dart';
import 'screens/welcome_home_screen.dart';

void main() {
  runApp(const CinemaPulseApp());
}

class CinemaPulseApp extends StatelessWidget {
  const CinemaPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinema Pulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF141414),
        primaryColor: const Color(0xFFE50914),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          secondary: Color(0xFFE50914),
          surface: Color(0xFF1F1F1F),
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const WelcomeHomeScreen(),
    );
  }
}