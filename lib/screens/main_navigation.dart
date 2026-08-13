import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'watchlist_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final Set<String> watchlistIds;
  final Function(String) onToggleWatchlist;

  const MainNavigationScreen({
    super.key,
    required this.watchlistIds,
    required this.onToggleWatchlist,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        watchlistIds: widget.watchlistIds,
        onToggleWatchlist: widget.onToggleWatchlist,
      ),
      SearchScreen(
        watchlistIds: widget.watchlistIds,
        onToggleWatchlist: widget.onToggleWatchlist,
      ),
      WatchlistScreen(
        watchlistIds: widget.watchlistIds,
        onToggleWatchlist: widget.onToggleWatchlist,
      ),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        backgroundColor: const Color(0xFF131313),
        selectedItemColor: const Color(0xFFE50914),
        unselectedItemColor: Colors.white38,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_rounded), label: 'Watchlist'),
        ],
      ),
    );
  }
}