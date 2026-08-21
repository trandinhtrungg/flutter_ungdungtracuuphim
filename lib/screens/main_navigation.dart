import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/app_localizations.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'watchlist_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  Set<String> _watchlistIds = {};

  @override
  void initState() {
    super.initState();
    _loadWatchlist();
  }

  Future<void> _loadWatchlist() async {
    final prefs = await SharedPreferences.getInstance();
    final savedList = prefs.getStringList('user_watchlist') ?? [];
    setState(() {
      _watchlistIds = savedList.toSet();
    });
  }

  Future<void> _toggleWatchlist(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_watchlistIds.contains(movieId)) {
        _watchlistIds.remove(movieId);
      } else {
        _watchlistIds.add(movieId);
      }
    });
    await prefs.setStringList('user_watchlist', _watchlistIds.toList());
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        watchlistIds: _watchlistIds,
        onToggleWatchlist: _toggleWatchlist,
      ),
      SearchScreen(
        watchlistIds: _watchlistIds,
        onToggleWatchlist: _toggleWatchlist,
      ),
      WatchlistScreen(
        watchlistIds: _watchlistIds,
        onToggleWatchlist: _toggleWatchlist,
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: const Color(0xFF131313),
          indicatorColor: const Color(0xFFE50914).withValues(alpha: 0.2),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: Color(0xFFE50914),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              );
            }
            return const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(
                color: Color(0xFFE50914),
                size: 24,
              );
            }
            return const IconThemeData(
              color: Colors.white60,
              size: 24,
            );
          }),
        ),
        child: Consumer<AppLanguage>(
          builder: (context, language, _) => NavigationBar(
          height: 65,
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: language.translate('home'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.explore_outlined),
              selectedIcon: const Icon(Icons.explore),
              label: language.translate('explore'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.bookmark_outline),
              selectedIcon: const Icon(Icons.bookmark),
              label: language.translate('watchlist'),
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Hồ sơ',
            ),
          ],
          ),
        ),
      ),
    );
  }
}