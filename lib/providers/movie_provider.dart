import 'package:flutter/material.dart';

class MovieProvider extends ChangeNotifier {
  final List<String> _watchlistIds = ['m10', 'm17', 'm18', 'm19'];
  String _selectedGenre = 'All';
  String _searchQuery = '';

  List<String> get watchlistIds => _watchlistIds;
  String get selectedGenre => _selectedGenre;
  String get searchQuery => _searchQuery;

  bool isInWatchlist(String movieId) {
    return _watchlistIds.contains(movieId);
  }

  void toggleWatchlist(String movieId) {
    if (_watchlistIds.contains(movieId)) {
      _watchlistIds.remove(movieId);
    } else {
      _watchlistIds.add(movieId);
    }
    notifyListeners();
  }

  void setGenre(String genre) {
    _selectedGenre = genre;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}