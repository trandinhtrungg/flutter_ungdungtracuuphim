import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const CinephileApp());
}

class CinephileApp extends StatefulWidget {
  const CinephileApp({super.key});

  @override
  State<CinephileApp> createState() => _CinephileAppState();
}

class _CinephileAppState extends State<CinephileApp> {
  final Set<String> _watchlistIds = {'m-hero', 'm10'};

  void _toggleWatchlist(String movieId) {
    setState(() {
      if (_watchlistIds.contains(movieId)) {
        _watchlistIds.remove(movieId);
      } else {
        _watchlistIds.add(movieId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CINEPHILE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF131313),
        primaryColor: const Color(0xFFE50914),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          surface: Color(0xFF1C1B1B),
        ),
      ),
      home: MainNavigationScreen(
        watchlistIds: _watchlistIds,
        onToggleWatchlist: _toggleWatchlist,
      ),
    );
  }
}