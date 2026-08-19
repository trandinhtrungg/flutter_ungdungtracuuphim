import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../data/mock_movies.dart';
import '../services/api_service.dart';
import '../services/database_helper.dart';

class MovieProvider with ChangeNotifier {
  List<Movie> _movies = [];
  List<Movie> _apiMovies = [];
  List<Movie> _watchlist = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Movie> get movies => _movies;
  List<Movie> get apiMovies => _apiMovies;
  List<Movie> get watchlist => _watchlist;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  MovieProvider() {
    _init();
  }

  Future<void> _init() async {
    // 1. Tải mock movies có sẵn
    _movies = List.from(mockMovies);
    // 2. Tải Watchlist từ SQLite
    _watchlist = await DatabaseHelper.instance.getWatchlist();
    notifyListeners();
    // 3. Tải thêm phim mới từ REST API online
    await fetchMoviesFromApi();
  }

  // HÀM GỌI API LẤY THÔNG TIN PHIM
  Future<void> fetchMoviesFromApi() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final onlineList = await ApiService.getPopularMovies();
      _apiMovies = onlineList;
      _movies = [...mockMovies, ...onlineList];
      _errorMessage = '';
    } catch (e) {
      _apiMovies = [];
      _movies = List.from(mockMovies);
      _errorMessage = 'Không thể tải từ TMDB. Đang dùng dữ liệu offline.';
      debugPrint('TMDB fetch failed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // TÌM KIẾM PHIM QUA API
  Future<List<Movie>> searchFromApi(String keyword) async {
    return await ApiService.searchMovies(keyword);
  }

  // THÊM / XÓA WATCHLIST VÀO SQLITE
  Future<void> toggleWatchlist(Movie movie) async {
    final exists = _watchlist.any((m) => m.id == movie.id);
    if (exists) {
      await DatabaseHelper.instance.removeWatchlist(movie.id);
      _watchlist.removeWhere((m) => m.id == movie.id);
    } else {
      await DatabaseHelper.instance.insertWatchlist(movie);
      _watchlist.insert(0, movie);
    }
    notifyListeners();
  }

  bool isWatchlisted(String movieId) {
    return _watchlist.any((m) => m.id == movieId);
  }
}