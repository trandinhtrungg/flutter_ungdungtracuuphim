import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../db/database_helper.dart';
import '../services/api_service.dart';
import '../data/mock_movies.dart';

enum ApiStatus { initial, loading, success, error }

class MovieProvider extends ChangeNotifier {
  List<Movie> _movies = [];
  List<Movie> _watchlist = [];
  ApiStatus _apiStatus = ApiStatus.initial;
  String _errorMessage = '';

  List<Movie> get movies => _movies;
  List<Movie> get watchlist => _watchlist;
  ApiStatus get apiStatus => _apiStatus;
  String get errorMessage => _errorMessage;

  MovieProvider() {
    _initData();
  }

  Future<void> _initData() async {
    _movies = List.from(MOCK_MOVIES);
    await loadWatchlistFromDb();
    await fetchApiMovies();
  }

  // Load Watchlist từ SQLite
  Future<void> loadWatchlistFromDb() async {
    _watchlist = await DatabaseHelper.instance.getWatchlist();
    notifyListeners();
  }

  // Fetch REST API
  Future<void> fetchApiMovies() async {
    _apiStatus = ApiStatus.loading;
    notifyListeners();

    try {
      final apiMovies = await ApiService.fetchTrendingMoviesFromAPI();
      for (var movie in apiMovies) {
        if (!_movies.any((m) => m.id == movie.id)) {
          _movies.add(movie);
        }
      }
      _apiStatus = ApiStatus.success;
    } catch (e) {
      _apiStatus = ApiStatus.error;
      _errorMessage = 'Failed to load remote movies: $e';
    }
    notifyListeners();
  }

  // Toggle Watchlist CRUD SQLite
  Future<void> toggleWatchlist(Movie movie) async {
    final isExist = _watchlist.any((m) => m.id == movie.id);
    if (isExist) {
      await DatabaseHelper.instance.deleteWatchlist(movie.id);
      _watchlist.removeWhere((m) => m.id == movie.id);
    } else {
      await DatabaseHelper.instance.insertWatchlist(movie);
      _watchlist.add(movie);
    }
    notifyListeners();
  }

  bool isWatchlisted(String movieId) {
    return _watchlist.any((m) => m.id == movieId);
  }

  // Thêm Review cho phim (Update State)
  void addReview(String movieId, Review review) {
    final index = _movies.indexWhere((m) => m.id == movieId);
    if (index != -1) {
      _movies[index].reviews.insert(0, review);
      notifyListeners();
    }
  }
}