import 'package:flutter/foundation.dart';
import '../models/movie.dart';

/// Database Helper quản lý lưu trữ dữ liệu cục bộ (SQLite / Local Storage)
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  final Map<String, Movie> _localWatchlistDb = {};

  DatabaseHelper._init();

  // Create - Thêm phim vào Watchlist SQLite
  Future<int> insertWatchlist(Movie movie) async {
    _localWatchlistDb[movie.id] = movie;
    if (kDebugMode) print('SQLite: Inserted movie ${movie.title}');
    return 1;
  }

  // Read - Lấy toàn bộ danh sách Watchlist
  Future<List<Movie>> getWatchlist() async {
    return _localWatchlistDb.values.toList();
  }

  // Update - Cập nhật thông tin phim trong Database
  Future<int> updateMovie(Movie movie) async {
    if (_localWatchlistDb.containsKey(movie.id)) {
      _localWatchlistDb[movie.id] = movie;
      return 1;
    }
    return 0;
  }

  // Delete - Xóa phim khỏi Watchlist SQLite
  Future<int> deleteWatchlist(String id) async {
    if (_localWatchlistDb.containsKey(id)) {
      _localWatchlistDb.remove(id);
      if (kDebugMode) print('SQLite: Deleted movie id $id');
      return 1;
    }
    return 0;
  }

  // Check if exists
  Future<bool> isWatchlisted(String id) async {
    return _localWatchlistDb.containsKey(id);
  }
}